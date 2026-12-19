import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';
import 'auth_guard_service.dart';
import 'notification_service.dart';
import 'outbox_service.dart';
import 'priority_service.dart';
import 'sla_service.dart';
import 'validation_service.dart';

/// Transactional complaint lifecycle orchestration.
class ComplaintService {
  ComplaintService._();

  static const String privateStorageId = 'private';

  static String generateTrackingCode({required String cityCode}) {
    final prefix = cityCode.trim().toUpperCase().replaceAll(
      RegExp(r'[^A-Z0-9]'),
      '',
    );
    final shortPrefix = prefix.isEmpty
        ? 'CIV'
        : prefix.substring(0, min(prefix.length, 4));
    final randomPart = const Uuid()
        .v4()
        .replaceAll('-', '')
        .substring(0, 8)
        .toUpperCase();
    final year = DateTime.now().toUtc().year;
    return 'CF-$shortPrefix-$year-$randomPart';
  }

  static Future<Complaint> createComplaint(
    Session session, {
    required UserProfile reporter,
    required CreateComplaintRequest request,
  }) async {
    ValidationService.validateCreateComplaintRequest(request);

    final clientReqId = request.clientRequestId?.trim();
    if (clientReqId != null && clientReqId.isNotEmpty) {
      final existing = await Complaint.db.findFirstRow(
        session,
        where: (t) =>
            t.reporterUserIdentifier.equals(reporter.authUserIdentifier) &
            t.clientRequestId.equals(clientReqId),
      );
      if (existing != null) {
        return existing;
      }
    }

    final city = await City.db.findById(session, request.cityId);
    if (city == null || !city.isActive) {
      throw CivicException(
        code: 'invalid_city',
        message: 'City does not exist or is inactive.',
        field: 'cityId',
      );
    }

    final ward = await Ward.db.findById(session, request.wardId);
    if (ward == null || !ward.isActive || ward.cityId != city.id) {
      throw CivicException(
        code: 'invalid_ward',
        message:
            'Ward does not exist, is inactive, or does not belong to the selected city.',
        field: 'wardId',
      );
    }

    if (request.departmentId != null) {
      final dept = await Department.db.findById(session, request.departmentId!);
      if (dept == null || !dept.isActive || dept.cityId != city.id) {
        throw CivicException(
          code: 'invalid_department',
          message:
              'Department does not exist, is inactive, or does not belong to the selected city.',
          field: 'departmentId',
        );
      }
    }

    final now = DateTime.now().toUtc();
    final breakdown = PriorityService.calculate(
      effectiveSeverity: request.reportedSeverity,
      distinctReporterCount: 1,
      publicImpactScore: request.publicImpactScore ?? 0,
      submittedAt: now,
      now: now,
    );

    final trackingCode = generateTrackingCode(cityCode: city.code);

    return session.db.transaction((tx) async {
      final deadlines = await SlaService.computeDeadlines(
        session,
        cityId: city.id!,
        departmentId: request.departmentId,
        severity: request.reportedSeverity,
        submittedAt: now,
        transaction: tx,
      );

      final complaint = await Complaint.db.insertRow(
        session,
        Complaint(
          trackingCode: trackingCode,
          clientRequestId: (clientReqId == null || clientReqId.isEmpty)
              ? null
              : clientReqId,
          reporterUserIdentifier: reporter.authUserIdentifier,
          cityId: city.id!,
          departmentId: request.departmentId,
          wardId: ward.id!,
          title: request.title.trim(),
          description: request.description.trim(),
          issueCategory: request.issueCategory.trim(),
          reportedSeverity: request.reportedSeverity,
          latitude: request.latitude,
          longitude: request.longitude,
          address: request.address?.trim(),
          status: ComplaintStatus.submitted,
          priorityScore: breakdown.totalScore,
          severityBaseScore: breakdown.severityBaseScore,
          independentReportCount: 1,
          publicImpactScore: breakdown.publicImpactPoints,
          waitingTimeScore: breakdown.waitingTimePoints,
          isCanonicalReport: true,
          escalationLevel: EscalationLevel.none,
          slaResponseDueAt: deadlines.responseDueAt,
          slaResolutionDueAt: deadlines.resolutionDueAt,
          submittedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await ComplaintStatusHistory.db.insertRow(
        session,
        ComplaintStatusHistory(
          complaintId: complaint.id!,
          previousStatus: null,
          newStatus: ComplaintStatus.submitted,
          changedByUserIdentifier: reporter.authUserIdentifier,
          reason: 'Initial citizen complaint submission',
          timestamp: now,
        ),
        transaction: tx,
      );

      await AuditService.record(
        session,
        actorUserIdentifier: reporter.authUserIdentifier,
        action: 'complaint.created',
        entityType: 'complaint',
        entityId: complaint.id.toString(),
        cityId: complaint.cityId,
        departmentId: complaint.departmentId,
        details: <String, dynamic>{
          'trackingCode': complaint.trackingCode,
          'reportedSeverity': complaint.reportedSeverity.name,
          'priorityScore': complaint.priorityScore,
        },
        transaction: tx,
      );

      await OutboxService.enqueue(
        session,
        eventType: OutboxService.complaintCreated,
        aggregateType: 'complaint',
        aggregateId: complaint.id.toString(),
        data: OutboxService.complaintEventData(complaint),
        transaction: tx,
      );

      await NotificationService.create(
        session,
        recipientUserIdentifier: reporter.authUserIdentifier,
        complaintId: complaint.id,
        notificationType: 'complaint_submitted',
        title: 'Complaint submitted',
        message:
            'Your complaint ${complaint.trackingCode} has been received and queued for review.',
        emitOutboxEvent: false,
        transaction: tx,
      );

      return complaint;
    });
  }

  static Future<Complaint> transitionStatus(
    Session session, {
    required Complaint complaint,
    required ComplaintStatus newStatus,
    required UserProfile actor,
    String? reason,
    String? notes,
    String? resolutionNotes,
    DateTime? scheduledAt,
    Transaction? transaction,
  }) async {
    Future<Complaint> run(Transaction tx) async {
      final verifiedResolutionEvidence = newStatus == ComplaintStatus.resolved
          ? await ComplaintAttachment.db.count(
                  session,
                  where: (t) =>
                      t.complaintId.equals(complaint.id!) &
                      t.purpose.equals('resolution') &
                      t.isVerified.equals(true),
                  transaction: tx,
                ) >
                0
          : false;

      ValidationService.validateTransition(
        from: complaint.status,
        to: newStatus,
        reason: reason,
        resolutionNotes: resolutionNotes,
        hasResolutionEvidence: verifiedResolutionEvidence,
      );

      final now = DateTime.now().toUtc();
      final updated = await Complaint.db.updateRow(
        session,
        complaint.copyWith(
          status: newStatus,
          acceptedAt: newStatus == ComplaintStatus.accepted
              ? (complaint.acceptedAt ?? now)
              : complaint.acceptedAt,
          scheduledAt: newStatus == ComplaintStatus.scheduled
              ? (scheduledAt?.toUtc() ?? now)
              : complaint.scheduledAt,
          inProgressAt: newStatus == ComplaintStatus.inProgress
              ? (complaint.inProgressAt ?? now)
              : complaint.inProgressAt,
          resolvedAt: newStatus == ComplaintStatus.resolved
              ? now
              : complaint.resolvedAt,
          resolutionNotes: newStatus == ComplaintStatus.resolved
              ? (resolutionNotes?.trim() ?? complaint.resolutionNotes)
              : complaint.resolutionNotes,
          rejectionReason: newStatus == ComplaintStatus.rejected
              ? reason?.trim()
              : complaint.rejectionReason,
          reassignmentReason: newStatus == ComplaintStatus.reassigned
              ? reason?.trim()
              : complaint.reassignmentReason,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await ComplaintStatusHistory.db.insertRow(
        session,
        ComplaintStatusHistory(
          complaintId: updated.id!,
          previousStatus: complaint.status,
          newStatus: newStatus,
          changedByUserIdentifier: actor.authUserIdentifier,
          reason: reason?.trim(),
          notes: (notes ?? resolutionNotes)?.trim(),
          timestamp: now,
        ),
        transaction: tx,
      );

      await AuditService.record(
        session,
        actorUserIdentifier: actor.authUserIdentifier,
        action: 'complaint.status.${newStatus.name}',
        entityType: 'complaint',
        entityId: updated.id.toString(),
        cityId: updated.cityId,
        departmentId: updated.departmentId,
        reason: reason?.trim(),
        details: <String, dynamic>{
          'previousStatus': complaint.status.name,
          'newStatus': newStatus.name,
          if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
        },
        transaction: tx,
      );

      await OutboxService.enqueue(
        session,
        eventType: OutboxService.complaintStatusChanged,
        aggregateType: 'complaint',
        aggregateId: updated.id.toString(),
        data: OutboxService.complaintEventData(
          updated,
          extra: <String, dynamic>{
            'previousStatus': complaint.status.name,
            'newStatus': newStatus.name,
            'reason': reason?.trim(),
          },
        ),
        transaction: tx,
      );

      await NotificationService.create(
        session,
        recipientUserIdentifier: updated.reporterUserIdentifier,
        complaintId: updated.id,
        notificationType: 'status_changed',
        title: 'Status update: ${updated.trackingCode}',
        message:
            'Your complaint status changed from ${complaint.status.name} to ${newStatus.name}.',
        emitOutboxEvent: true,
        transaction: tx,
      );

      return updated;
    }

    if (transaction != null) {
      return run(transaction);
    }
    return session.db.transaction(run);
  }

  static Future<ComplaintDetailResponse> buildAuthorizedDetail(
    Session session, {
    required UserProfile actor,
    required Complaint complaint,
  }) async {
    final isOwner =
        complaint.reporterUserIdentifier == actor.authUserIdentifier;
    final isStaff = await AuthGuardService.isStaffAuthorizedForComplaint(
      session,
      profile: actor,
      complaint: complaint,
    );

    if (!isOwner && !isStaff) {
      throw CivicException(
        code: 'forbidden',
        message: 'You are not authorized to view this complaint.',
      );
    }

    final statusHistory = await ComplaintStatusHistory.db.find(
      session,
      where: (t) => t.complaintId.equals(complaint.id!),
      orderBy: (t) => t.timestamp,
    );

    final attachments = await ComplaintAttachment.db.find(
      session,
      where: (t) => t.complaintId.equals(complaint.id!),
      orderBy: (t) => t.createdAt,
    );

    final assignmentHistory = isStaff
        ? await AssignmentHistory.db.find(
            session,
            where: (t) => t.complaintId.equals(complaint.id!),
            orderBy: (t) => t.timestamp,
          )
        : const <AssignmentHistory>[];

    final feedback = await CitizenFeedback.db.findFirstRow(
      session,
      where: (t) => t.complaintId.equals(complaint.id!),
    );

    final duplicateCount = complaint.duplicateGroupId == null
        ? 0
        : await DuplicateReportLink.db.count(
            session,
            where: (t) =>
                t.duplicateGroupId.equals(complaint.duplicateGroupId!),
          );

    // Strip internal officer ID & private fields from citizen view!
    final safeComplaint = isStaff
        ? complaint
        : complaint.copyWith(
            assignedOfficerId: null,
            aiModelMetadata: null,
            manualReviewReason: null,
          );

    return ComplaintDetailResponse(
      complaint: safeComplaint,
      statusHistory: statusHistory,
      attachments: attachments,
      assignmentHistory: assignmentHistory,
      feedback: feedback,
      linkedDuplicateCount: duplicateCount,
      effectiveSeverity: PriorityService.resolveEffectiveSeverity(
        reportedSeverity: complaint.reportedSeverity,
        verifiedSeverity: complaint.verifiedSeverity,
        aiSuggestedSeverity: complaint.aiSuggestedSeverity,
        aiConfidence: complaint.aiConfidence,
      ),
      isStaffView: isStaff,
    );
  }

  static PublicComplaintSummary toPublicSummary(Complaint c) {
    return PublicComplaintSummary(
      id: c.id!,
      trackingCode: c.trackingCode,
      cityId: c.cityId,
      departmentId: c.departmentId,
      wardId: c.wardId,
      title: c.title,
      issueCategory: c.issueCategory,
      effectiveSeverity: PriorityService.resolveEffectiveSeverity(
        reportedSeverity: c.reportedSeverity,
        verifiedSeverity: c.verifiedSeverity,
        aiSuggestedSeverity: c.aiSuggestedSeverity,
        aiConfidence: c.aiConfidence,
      ),
      status: c.status,
      priorityScore: c.priorityScore,
      independentReportCount: c.independentReportCount,
      latitude: c.latitude,
      longitude: c.longitude,
      address: c.address,
      submittedAt: c.submittedAt,
      updatedAt: c.updatedAt,
      resolvedAt: c.resolvedAt,
    );
  }

  static double haversineDistanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) *
            cos(_degToRad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadiusKm * c;
  }

  static double _degToRad(double deg) => deg * pi / 180.0;
}
