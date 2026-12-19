import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/assignment_service.dart';
import '../services/audit_service.dart';
import '../services/auth_guard_service.dart';
import '../services/complaint_service.dart';
import '../services/duplicate_service.dart';
import '../services/priority_service.dart';
import '../services/sla_service.dart';
import '../services/validation_service.dart';

/// Department administration and operational workflow endpoints.
class DepartmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<List<Complaint>> listDepartmentComplaints(
    Session session, {
    int? cityId,
    int? departmentId,
    ComplaintStatus? status,
    int? wardId,
    bool unassignedOnly = false,
    bool manualReviewOnly = false,
    int limit = 50,
    int offset = 0,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? (cityId ?? actor.cityId)
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? (departmentId ?? actor.departmentId)
        : actor.departmentId;

    if (effectiveCityId == null || effectiveDeptId == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'cityId and departmentId are required.',
      );
    }
    AuthGuardService.ensureDepartmentAccess(
      actor,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );

    return Complaint.db.find(
      session,
      where: (t) {
        var expr =
            t.cityId.equals(effectiveCityId) &
            t.departmentId.equals(effectiveDeptId);
        if (status != null) expr = expr & t.status.equals(status);
        if (wardId != null) expr = expr & t.wardId.equals(wardId);
        if (unassignedOnly) expr = expr & t.assignedOfficerId.equals(null);
        if (manualReviewOnly) expr = expr & t.needsManualReview.equals(true);
        return expr;
      },
      orderBy: (t) => t.priorityScore.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
  }

  Future<List<Complaint>> getAssignedComplaints(
    Session session, {
    int? officerId,
    int? cityId,
    int? departmentId,
    int limit = 50,
    int offset = 0,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer, CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    if (actor.role == CivicRole.officer) {
      final officer = await AuthGuardService.requireActiveOfficerForProfile(
        session,
        actor,
      );
      return Complaint.db.find(
        session,
        where: (t) => t.assignedOfficerId.equals(officer.id!),
        orderBy: (t) => t.priorityScore.desc(),
        limit: ValidationService.clampPaginationLimit(limit),
        offset: ValidationService.clampPaginationOffset(offset),
      );
    }

    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? (cityId ?? actor.cityId)
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? (departmentId ?? actor.departmentId)
        : actor.departmentId;
    if (effectiveCityId == null || effectiveDeptId == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'cityId and departmentId are required.',
      );
    }
    AuthGuardService.ensureDepartmentAccess(
      actor,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );

    return Complaint.db.find(
      session,
      where: (t) {
        var expr =
            t.cityId.equals(effectiveCityId) &
            t.departmentId.equals(effectiveDeptId);
        if (officerId != null) {
          expr = expr & t.assignedOfficerId.equals(officerId);
        } else {
          expr = expr & t.assignedOfficerId.notEquals(null);
        }
        return expr;
      },
      orderBy: (t) => t.priorityScore.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
  }

  Future<DepartmentDashboardSummary> getDepartmentDashboard(
    Session session, {
    int? cityId,
    int? departmentId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? (cityId ?? actor.cityId)
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? (departmentId ?? actor.departmentId)
        : actor.departmentId;
    if (effectiveCityId == null || effectiveDeptId == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'cityId and departmentId are required.',
      );
    }
    AuthGuardService.ensureDepartmentAccess(
      actor,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );

    final complaints = await Complaint.db.find(
      session,
      where: (t) =>
          t.cityId.equals(effectiveCityId) &
          t.departmentId.equals(effectiveDeptId),
    );

    final now = DateTime.now().toUtc();
    var submitted = 0, accepted = 0, scheduled = 0, inProgress = 0;
    var resolved = 0, rejected = 0, unassigned = 0, overdue = 0;
    var manualReview = 0, criticalOpen = 0, highOpen = 0;

    for (final c in complaints) {
      switch (c.status) {
        case ComplaintStatus.submitted:
          submitted++;
        case ComplaintStatus.accepted:
          accepted++;
        case ComplaintStatus.scheduled:
          scheduled++;
        case ComplaintStatus.inProgress:
          inProgress++;
        case ComplaintStatus.resolved:
          resolved++;
        case ComplaintStatus.rejected:
          rejected++;
        case ComplaintStatus.reassigned:
          break;
      }
      final isActive = ValidationService.isStatusActive(c.status);
      if (isActive && c.assignedOfficerId == null) unassigned++;
      if (isActive &&
          c.slaResolutionDueAt != null &&
          !now.isBefore(c.slaResolutionDueAt!.toUtc())) {
        overdue++;
      }
      if (c.needsManualReview) manualReview++;
      if (isActive) {
        final eff = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: c.reportedSeverity,
          verifiedSeverity: c.verifiedSeverity,
          aiSuggestedSeverity: c.aiSuggestedSeverity,
          aiConfidence: c.aiConfidence,
        );
        if (eff == SeverityLevel.critical) criticalOpen++;
        if (eff == SeverityLevel.high) highOpen++;
      }
    }

    final workloads = await listDepartmentOfficers(
      session,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );

    return DepartmentDashboardSummary(
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
      totalComplaints: complaints.length,
      submittedCount: submitted,
      acceptedCount: accepted,
      scheduledCount: scheduled,
      inProgressCount: inProgress,
      resolvedCount: resolved,
      rejectedCount: rejected,
      unassignedCount: unassigned,
      overdueCount: overdue,
      manualReviewCount: manualReview,
      criticalOpenCount: criticalOpen,
      highOpenCount: highOpen,
      officerWorkloads: workloads,
    );
  }

  Future<List<OfficerWorkloadSummary>> listDepartmentOfficers(
    Session session, {
    int? cityId,
    int? departmentId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? (cityId ?? actor.cityId)
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? (departmentId ?? actor.departmentId)
        : actor.departmentId;
    if (effectiveCityId == null || effectiveDeptId == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'cityId and departmentId are required.',
      );
    }
    AuthGuardService.ensureDepartmentAccess(
      actor,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );

    final officers = await Officer.db.find(
      session,
      where: (t) =>
          t.cityId.equals(effectiveCityId) &
          t.departmentId.equals(effectiveDeptId),
    );

    final summaries = <OfficerWorkloadSummary>[];
    for (final o in officers) {
      final profile = await UserProfile.db.findById(session, o.userProfileId);
      final coverages = await OfficerWardCoverage.db.find(
        session,
        where: (t) => t.officerId.equals(o.id!),
      );
      final activeCount = await Complaint.db.count(
        session,
        where: (t) =>
            t.assignedOfficerId.equals(o.id!) &
            t.status.inSet(ValidationService.activeStatuses),
      );
      final resolvedCount = await Complaint.db.count(
        session,
        where: (t) =>
            t.assignedOfficerId.equals(o.id!) &
            t.status.equals(ComplaintStatus.resolved),
      );
      summaries.add(
        OfficerWorkloadSummary(
          officerId: o.id!,
          userProfileId: o.userProfileId,
          fullName: profile?.fullName ?? 'Unknown',
          designation: o.designation,
          cityId: o.cityId,
          departmentId: o.departmentId,
          maxActiveComplaints: o.maxActiveComplaints,
          activeComplaintCount: activeCount,
          resolvedComplaintCount: resolvedCount,
          workloadRatio: o.maxActiveComplaints <= 0
              ? 1.0
              : activeCount / o.maxActiveComplaints,
          isAvailable: o.isAvailable,
          isActive: o.isActive,
          coveredWardIds: coverages.map((c) => c.wardId).toList(),
          lastAssignedAt: o.lastAssignedAt,
        ),
      );
    }
    return summaries;
  }

  Future<Complaint> acceptComplaint(
    Session session, {
    required int complaintId,
    String? notes,
    bool autoAssignOfficer = true,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );

    return session.db.transaction((tx) async {
      var updated = await ComplaintService.transitionStatus(
        session,
        complaint: complaint,
        newStatus: ComplaintStatus.accepted,
        actor: actor,
        notes: notes,
        transaction: tx,
      );
      if (autoAssignOfficer &&
          updated.assignedOfficerId == null &&
          updated.departmentId != null) {
        updated = await AssignmentService.autoAssign(
          session,
          complaint: updated,
          assignedByUserIdentifier: actor.authUserIdentifier,
          transaction: tx,
        );
      }
      return updated;
    });
  }

  Future<Complaint> scheduleComplaint(
    Session session, {
    required int complaintId,
    required DateTime scheduledAt,
    int? officerId,
    String? notes,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );

    return session.db.transaction((tx) async {
      var updated = complaint;
      if (officerId != null) {
        updated = await AssignmentService.assignSpecificOfficer(
          session,
          complaint: updated,
          officerId: officerId,
          assignedByUserIdentifier: actor.authUserIdentifier,
          reason: notes?.trim().isNotEmpty == true
              ? notes!.trim()
              : 'Assigned during work scheduling.',
          isManualOverride: actor.role == CivicRole.superAdmin,
          allowOverrideJurisdiction: actor.role == CivicRole.superAdmin,
          transaction: tx,
        );
      }
      return ComplaintService.transitionStatus(
        session,
        complaint: updated,
        newStatus: ComplaintStatus.scheduled,
        actor: actor,
        scheduledAt: scheduledAt,
        notes: notes,
        transaction: tx,
      );
    });
  }

  Future<Complaint> startComplaintWork(
    Session session, {
    required int complaintId,
    String? notes,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer, CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );
    if (actor.role == CivicRole.officer) {
      final officer = await AuthGuardService.requireActiveOfficerForProfile(
        session,
        actor,
      );
      if (complaint.assignedOfficerId != officer.id) {
        throw CivicException(
          code: 'forbidden',
          message: 'Officers can only start work on assigned complaints.',
        );
      }
    }
    return ComplaintService.transitionStatus(
      session,
      complaint: complaint,
      newStatus: ComplaintStatus.inProgress,
      actor: actor,
      notes: notes,
    );
  }

  Future<Complaint> resolveComplaint(
    Session session, {
    required int complaintId,
    String? resolutionNotes,
    String? notes,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer, CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );
    if (actor.role == CivicRole.officer) {
      final officer = await AuthGuardService.requireActiveOfficerForProfile(
        session,
        actor,
      );
      if (complaint.assignedOfficerId != officer.id) {
        throw CivicException(
          code: 'forbidden',
          message: 'Officers can only resolve complaints assigned to them.',
        );
      }
    }
    return ComplaintService.transitionStatus(
      session,
      complaint: complaint,
      newStatus: ComplaintStatus.resolved,
      actor: actor,
      notes: notes,
      resolutionNotes: resolutionNotes,
    );
  }

  Future<Complaint> rejectComplaint(
    Session session, {
    required int complaintId,
    required String reason,
    String? notes,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );
    return ComplaintService.transitionStatus(
      session,
      complaint: complaint,
      newStatus: ComplaintStatus.rejected,
      actor: actor,
      reason: reason,
      notes: notes,
    );
  }

  Future<Complaint> reassignComplaint(
    Session session, {
    required int complaintId,
    required int newOfficerId,
    required String reason,
    bool manualOverride = false,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );

    final allowOverrideJurisdiction =
        manualOverride && actor.role == CivicRole.superAdmin;

    return session.db.transaction((tx) async {
      final updated = await AssignmentService.assignSpecificOfficer(
        session,
        complaint: complaint,
        officerId: newOfficerId,
        assignedByUserIdentifier: actor.authUserIdentifier,
        reason: reason,
        isManualOverride: manualOverride,
        allowOverrideJurisdiction: allowOverrideJurisdiction,
        transaction: tx,
      );
      return ComplaintService.transitionStatus(
        session,
        complaint: updated,
        newStatus: ComplaintStatus.reassigned,
        actor: actor,
        reason: reason,
        transaction: tx,
      );
    });
  }

  /// Human-verified severity override (preserves original reportedSeverity and records audit).
  Future<Complaint> overrideComplaintSeverity(
    Session session, {
    required int complaintId,
    required SeverityLevel verifiedSeverity,
    required String reason,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final cleanReason = ValidationService.requireNonEmpty(
      reason,
      field: 'reason',
      minLength: 5,
      maxLength: ValidationService.maxReasonLength,
    );
    final complaint = await _requireAuthorizedComplaint(
      session,
      actor,
      complaintId,
    );

    return session.db.transaction((tx) async {
      final now = DateTime.now().toUtc();
      var updated = complaint.copyWith(
        verifiedSeverity: verifiedSeverity,
        needsManualReview: false,
        manualReviewReason: null,
        updatedAt: now,
      );
      updated = await DuplicateService.recalculateGroupPriority(
        session,
        canonicalComplaint: updated,
        now: now,
        transaction: tx,
      );
      await AuditService.record(
        session,
        actorUserIdentifier: actor.authUserIdentifier,
        action: 'complaint.severity_override',
        entityType: 'complaint',
        entityId: updated.id.toString(),
        cityId: updated.cityId,
        departmentId: updated.departmentId,
        reason: cleanReason,
        details: <String, dynamic>{
          'reportedSeverity': complaint.reportedSeverity.name,
          'previousVerifiedSeverity': complaint.verifiedSeverity?.name,
          'newVerifiedSeverity': verifiedSeverity.name,
          'newPriorityScore': updated.priorityScore,
        },
        transaction: tx,
      );
      return updated;
    });
  }

  Future<Complaint> linkDuplicateComplaint(
    Session session, {
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    DuplicateRelationType relationType = DuplicateRelationType.sameIncident,
    String? notes,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final canonical = await _requireAuthorizedComplaint(
      session,
      actor,
      canonicalComplaintId,
    );
    final duplicate = await _requireAuthorizedComplaint(
      session,
      actor,
      duplicateComplaintId,
    );

    return session.db.transaction((tx) async {
      return DuplicateService.linkDuplicate(
        session,
        canonicalComplaint: canonical,
        duplicateComplaint: duplicate,
        linkedByUserIdentifier: actor.authUserIdentifier,
        relationType: relationType,
        notes: notes,
        transaction: tx,
      );
    });
  }

  Future<List<SlaAlertItem>> getSlaAlerts(
    Session session, {
    int? cityId,
    int? departmentId,
  }) async {
    final actor = await AuthGuardService.requireRoles(
      session,
      {CivicRole.departmentAdmin, CivicRole.superAdmin},
    );
    final effectiveCityId = actor.role == CivicRole.superAdmin
        ? (cityId ?? actor.cityId)
        : actor.cityId;
    final effectiveDeptId = actor.role == CivicRole.superAdmin
        ? (departmentId ?? actor.departmentId)
        : actor.departmentId;
    if (effectiveCityId == null) {
      throw CivicException(
        code: 'validation_error',
        message: 'cityId is required.',
      );
    }
    AuthGuardService.ensureCityAccess(actor, effectiveCityId);
    return SlaService.listAlerts(
      session,
      cityId: effectiveCityId,
      departmentId: effectiveDeptId,
    );
  }

  Future<Complaint> _requireAuthorizedComplaint(
    Session session,
    UserProfile actor,
    int complaintId,
  ) async {
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(code: 'not_found', message: 'Complaint not found.');
    }
    AuthGuardService.ensureDepartmentAccess(
      actor,
      cityId: complaint.cityId,
      departmentId: complaint.departmentId,
    );
    return complaint;
  }
}
