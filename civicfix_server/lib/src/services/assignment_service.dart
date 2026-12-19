import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';
import 'notification_service.dart';
import 'outbox_service.dart';
import 'validation_service.dart';

class OfficerCandidate {
  const OfficerCandidate({
    required this.officer,
    required this.coveredWardIds,
    required this.activeComplaintCount,
  });

  final Officer officer;
  final Set<int> coveredWardIds;
  final int activeComplaintCount;

  double get workloadRatio => officer.maxActiveComplaints <= 0
      ? double.infinity
      : activeComplaintCount / officer.maxActiveComplaints;
}

/// Jurisdiction-aware and workload-aware officer assignment service.
class AssignmentService {
  AssignmentService._();

  /// Pure deterministic officer selection algorithm (unit-testable without DB).
  ///
  /// Enforces:
  /// 1. Same city
  /// 2. Same department
  /// 3. Covers the complaint's ward
  /// 4. Active and available
  /// 5. Strictly below `maxActiveComplaints` capacity
  /// 6. Picks lowest workload ratio, tie-broken by oldest `lastAssignedAt`
  ///    (never-assigned first), then lowest officer `id`.
  static OfficerCandidate? selectBestCandidate({
    required List<OfficerCandidate> candidates,
    required int cityId,
    required int departmentId,
    required int wardId,
  }) {
    final eligible = candidates.where((c) {
      final o = c.officer;
      if (!o.isActive || !o.isAvailable) return false;
      if (o.cityId != cityId) return false;
      if (o.departmentId != departmentId) return false;
      if (!c.coveredWardIds.contains(wardId)) return false;
      if (o.maxActiveComplaints <= 0) return false;
      if (c.activeComplaintCount >= o.maxActiveComplaints) return false;
      return true;
    }).toList();

    if (eligible.isEmpty) return null;

    eligible.sort((a, b) {
      final ratioCmp = a.workloadRatio.compareTo(b.workloadRatio);
      if (ratioCmp != 0) return ratioCmp;

      final aTime = a.officer.lastAssignedAt;
      final bTime = b.officer.lastAssignedAt;
      if (aTime == null && bTime != null) return -1;
      if (aTime != null && bTime == null) return 1;
      if (aTime != null && bTime != null) {
        final timeCmp = aTime.compareTo(bTime);
        if (timeCmp != 0) return timeCmp;
      }

      return (a.officer.id ?? 0).compareTo(b.officer.id ?? 0);
    });

    return eligible.first;
  }

  /// Automatically assigns an eligible officer to [complaint] if possible.
  ///
  /// If no eligible officer exists, leaves the complaint unassigned, notifies
  /// department administrators, and emits `complaint.escalated`.
  static Future<Complaint> autoAssign(
    Session session, {
    required Complaint complaint,
    required String assignedByUserIdentifier,
    String reason = 'Automatic jurisdiction and workload-based assignment',
    Transaction? transaction,
  }) async {
    final departmentId = complaint.departmentId;
    if (departmentId == null) {
      return complaint;
    }

    final officers = await Officer.db.find(
      session,
      where: (t) =>
          t.cityId.equals(complaint.cityId) &
          t.departmentId.equals(departmentId) &
          t.isActive.equals(true) &
          t.isAvailable.equals(true),
      transaction: transaction,
    );

    final candidates = <OfficerCandidate>[];
    for (final officer in officers) {
      final coverages = await OfficerWardCoverage.db.find(
        session,
        where: (t) => t.officerId.equals(officer.id!),
        transaction: transaction,
      );
      final wardIds = coverages.map((c) => c.wardId).toSet();
      if (!wardIds.contains(complaint.wardId)) continue;

      final activeCount = await Complaint.db.count(
        session,
        where: (t) =>
            t.assignedOfficerId.equals(officer.id!) &
            t.status.inSet(ValidationService.activeStatuses),
        transaction: transaction,
      );

      candidates.add(
        OfficerCandidate(
          officer: officer,
          coveredWardIds: wardIds,
          activeComplaintCount: activeCount,
        ),
      );
    }

    final selected = selectBestCandidate(
      candidates: candidates,
      cityId: complaint.cityId,
      departmentId: departmentId,
      wardId: complaint.wardId,
    );

    final now = DateTime.now().toUtc();

    if (selected == null) {
      await NotificationService.notifyDepartmentAdmins(
        session,
        cityId: complaint.cityId,
        departmentId: departmentId,
        complaintId: complaint.id,
        notificationType: 'unassigned_escalation',
        title: 'Complaint requires manual assignment',
        message:
            'Complaint ${complaint.trackingCode} has no eligible officer available for ward #${complaint.wardId}.',
        transaction: transaction,
      );

      await OutboxService.enqueue(
        session,
        eventType: OutboxService.complaintEscalated,
        aggregateType: 'complaint',
        aggregateId: complaint.id.toString(),
        data: OutboxService.complaintEventData(
          complaint,
          extra: <String, dynamic>{
            'escalationReason': 'no_eligible_officer',
            'wardId': complaint.wardId,
          },
        ),
        transaction: transaction,
      );

      await AuditService.record(
        session,
        actorUserIdentifier: assignedByUserIdentifier,
        action: 'assignment.no_eligible_officer',
        entityType: 'complaint',
        entityId: complaint.id.toString(),
        cityId: complaint.cityId,
        departmentId: departmentId,
        reason: 'No active available officer with ward coverage and capacity.',
        transaction: transaction,
      );

      return complaint;
    }

    return _applyAssignment(
      session,
      complaint: complaint,
      newOfficer: selected.officer,
      assignedByUserIdentifier: assignedByUserIdentifier,
      isManualOverride: false,
      reason: reason,
      now: now,
      transaction: transaction,
    );
  }

  /// Assigns or reassigns a complaint to a specific officer with strict
  /// city/department/ward validation (unless [allowOverrideJurisdiction] is
  /// explicitly granted to a superAdmin with justification).
  static Future<Complaint> assignSpecificOfficer(
    Session session, {
    required Complaint complaint,
    required int officerId,
    required String assignedByUserIdentifier,
    required String reason,
    required bool isManualOverride,
    bool allowOverrideJurisdiction = false,
    Transaction? transaction,
  }) async {
    final cleanReason = ValidationService.requireNonEmpty(
      reason,
      field: 'reason',
      minLength: 5,
      maxLength: ValidationService.maxReasonLength,
    );

    final officer = await Officer.db.findById(
      session,
      officerId,
      transaction: transaction,
    );
    if (officer == null || !officer.isActive) {
      throw CivicException(
        code: 'officer_not_found',
        message: 'Target officer does not exist or is inactive.',
        field: 'officerId',
      );
    }

    if (officer.cityId != complaint.cityId) {
      throw CivicException(
        code: 'invalid_officer_city',
        message: 'Cannot assign an officer from a different city.',
        field: 'officerId',
      );
    }

    if (complaint.departmentId != null &&
        officer.departmentId != complaint.departmentId &&
        !allowOverrideJurisdiction) {
      throw CivicException(
        code: 'invalid_officer_department',
        message: 'Cannot assign an officer from a different department.',
        field: 'officerId',
      );
    }

    if (!allowOverrideJurisdiction) {
      final coverage = await OfficerWardCoverage.db.findFirstRow(
        session,
        where: (t) =>
            t.officerId.equals(officer.id!) & t.wardId.equals(complaint.wardId),
        transaction: transaction,
      );
      if (coverage == null) {
        throw CivicException(
          code: 'invalid_officer_ward',
          message:
              'Officer is not authorized to cover ward #${complaint.wardId}.',
          field: 'officerId',
        );
      }
      if (!officer.isAvailable) {
        throw CivicException(
          code: 'officer_unavailable',
          message: 'Target officer is currently marked unavailable.',
          field: 'officerId',
        );
      }
    }

    final now = DateTime.now().toUtc();
    return _applyAssignment(
      session,
      complaint: complaint,
      newOfficer: officer,
      assignedByUserIdentifier: assignedByUserIdentifier,
      isManualOverride: isManualOverride,
      reason: cleanReason,
      now: now,
      transaction: transaction,
    );
  }

  static Future<Complaint> _applyAssignment(
    Session session, {
    required Complaint complaint,
    required Officer newOfficer,
    required String assignedByUserIdentifier,
    required bool isManualOverride,
    required String reason,
    required DateTime now,
    Transaction? transaction,
  }) async {
    final previousOfficerId = complaint.assignedOfficerId;
    final updatedComplaint = await Complaint.db.updateRow(
      session,
      complaint.copyWith(
        departmentId: complaint.departmentId ?? newOfficer.departmentId,
        assignedOfficerId: newOfficer.id,
        reassignmentReason: previousOfficerId != null
            ? reason
            : complaint.reassignmentReason,
        updatedAt: now,
      ),
      transaction: transaction,
    );

    await Officer.db.updateRow(
      session,
      newOfficer.copyWith(lastAssignedAt: now, updatedAt: now),
      transaction: transaction,
    );

    await AssignmentHistory.db.insertRow(
      session,
      AssignmentHistory(
        complaintId: updatedComplaint.id!,
        previousOfficerId: previousOfficerId,
        newOfficerId: newOfficer.id,
        assignedByUserIdentifier: assignedByUserIdentifier,
        isManualOverride: isManualOverride,
        reason: reason,
        timestamp: now,
      ),
      transaction: transaction,
    );

    final officerProfile = await UserProfile.db.findById(
      session,
      newOfficer.userProfileId,
      transaction: transaction,
    );
    if (officerProfile != null) {
      await NotificationService.create(
        session,
        recipientUserIdentifier: officerProfile.authUserIdentifier,
        complaintId: updatedComplaint.id,
        notificationType: 'complaint_assigned',
        title: 'New complaint assigned',
        message:
            'Complaint ${updatedComplaint.trackingCode} has been assigned to you.',
        emitOutboxEvent: false,
        transaction: transaction,
      );
    }

    await AuditService.record(
      session,
      actorUserIdentifier: assignedByUserIdentifier,
      action: isManualOverride
          ? 'assignment.manual_override'
          : 'assignment.completed',
      entityType: 'complaint',
      entityId: updatedComplaint.id.toString(),
      cityId: updatedComplaint.cityId,
      departmentId: updatedComplaint.departmentId,
      reason: reason,
      details: <String, dynamic>{
        'previousOfficerId': previousOfficerId,
        'newOfficerId': newOfficer.id,
        'isManualOverride': isManualOverride,
      },
      transaction: transaction,
    );

    await OutboxService.enqueue(
      session,
      eventType: OutboxService.complaintAssignmentCompleted,
      aggregateType: 'complaint',
      aggregateId: updatedComplaint.id.toString(),
      data: OutboxService.complaintEventData(
        updatedComplaint,
        extra: <String, dynamic>{
          'previousOfficerId': previousOfficerId,
          'newOfficerId': newOfficer.id,
          'isManualOverride': isManualOverride,
        },
      ),
      transaction: transaction,
    );

    return updatedComplaint;
  }
}
