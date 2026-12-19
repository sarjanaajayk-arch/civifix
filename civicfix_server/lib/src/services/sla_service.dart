import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';
import 'notification_service.dart';
import 'outbox_service.dart';
import 'priority_service.dart';
import 'validation_service.dart';

/// Configurable SLA policy lookup, deadline calculation, warning/breach
/// detection, and duplicate-safe escalation.
///
/// No official municipal SLA is hardcoded. Deadlines come strictly from
/// `sla_policy` rows configured for the city/department/severity.
class SlaService {
  SlaService._();

  static Future<SlaPolicy?> findApplicablePolicy(
    Session session, {
    required int cityId,
    required int? departmentId,
    required SeverityLevel severity,
    Transaction? transaction,
  }) async {
    if (departmentId != null) {
      final deptPolicy = await SlaPolicy.db.findFirstRow(
        session,
        where: (t) =>
            t.cityId.equals(cityId) &
            t.departmentId.equals(departmentId) &
            t.severity.equals(severity) &
            t.isActive.equals(true),
        transaction: transaction,
      );
      if (deptPolicy != null) return deptPolicy;
    }

    return SlaPolicy.db.findFirstRow(
      session,
      where: (t) =>
          t.cityId.equals(cityId) &
          t.departmentId.equals(null) &
          t.severity.equals(severity) &
          t.isActive.equals(true),
      transaction: transaction,
    );
  }

  static Future<({DateTime? responseDueAt, DateTime? resolutionDueAt})>
  computeDeadlines(
    Session session, {
    required int cityId,
    required int? departmentId,
    required SeverityLevel severity,
    required DateTime submittedAt,
    Transaction? transaction,
  }) async {
    final policy = await findApplicablePolicy(
      session,
      cityId: cityId,
      departmentId: departmentId,
      severity: severity,
      transaction: transaction,
    );
    if (policy == null) {
      return (responseDueAt: null, resolutionDueAt: null);
    }
    final baseTime = submittedAt.toUtc();
    return (
      responseDueAt: baseTime.add(
        Duration(minutes: policy.responseTargetMinutes),
      ),
      resolutionDueAt: baseTime.add(
        Duration(minutes: policy.resolutionTargetMinutes),
      ),
    );
  }

  static Future<List<SlaAlertItem>> listAlerts(
    Session session, {
    int? cityId,
    int? departmentId,
    DateTime? now,
    int limit = 100,
  }) async {
    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();
    final complaints = await Complaint.db.find(
      session,
      where: (t) {
        var expr = t.status.inSet(ValidationService.activeStatuses);
        if (cityId != null) {
          expr = expr & t.cityId.equals(cityId);
        }
        if (departmentId != null) {
          expr = expr & t.departmentId.equals(departmentId);
        }
        return expr;
      },
      orderBy: (t) => t.priorityScore.desc(),
      limit: limit,
    );

    final items = <SlaAlertItem>[];
    for (final c in complaints) {
      final dueAt = c.slaResolutionDueAt;
      final remaining = dueAt?.toUtc().difference(referenceNow).inMinutes;
      final isBreached = dueAt != null && remaining != null && remaining <= 0;
      final isApproaching =
          dueAt != null &&
          !isBreached &&
          remaining != null &&
          _isApproaching(
            submittedAt: c.submittedAt.toUtc(),
            dueAt: dueAt.toUtc(),
            now: referenceNow,
            warningThresholdPercent: 75,
          );
      final isUnassigned = c.assignedOfficerId == null;

      if (!isBreached && !isApproaching && !isUnassigned) continue;

      final effectiveSeverity = PriorityService.resolveEffectiveSeverity(
        reportedSeverity: c.reportedSeverity,
        verifiedSeverity: c.verifiedSeverity,
        aiSuggestedSeverity: c.aiSuggestedSeverity,
        aiConfidence: c.aiConfidence,
      );

      items.add(
        SlaAlertItem(
          complaintId: c.id!,
          trackingCode: c.trackingCode,
          cityId: c.cityId,
          departmentId: c.departmentId,
          wardId: c.wardId,
          status: c.status,
          effectiveSeverity: effectiveSeverity,
          escalationLevel: c.escalationLevel,
          slaResponseDueAt: c.slaResponseDueAt,
          slaResolutionDueAt: c.slaResolutionDueAt,
          isBreached: isBreached,
          isApproaching: isApproaching,
          isUnassigned: isUnassigned,
          minutesRemaining: remaining,
        ),
      );
    }
    return items;
  }

  /// Scans active complaints and emits warning/breach/escalation events without
  /// repeatedly escalating the same complaint at the same level.
  static Future<SlaMonitorSummary> runMonitor(
    Session session, {
    required String actorUserIdentifier,
    int? cityId,
    DateTime? now,
  }) async {
    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();
    final activeComplaints = await Complaint.db.find(
      session,
      where: (t) {
        var expr = t.status.inSet(ValidationService.activeStatuses);
        if (cityId != null) {
          expr = expr & t.cityId.equals(cityId);
        }
        return expr;
      },
      limit: 500,
    );

    var warningCount = 0;
    var breachCount = 0;
    var escalationCount = 0;

    for (final c in activeComplaints) {
      final effectiveSeverity = PriorityService.resolveEffectiveSeverity(
        reportedSeverity: c.reportedSeverity,
        verifiedSeverity: c.verifiedSeverity,
        aiSuggestedSeverity: c.aiSuggestedSeverity,
        aiConfidence: c.aiConfidence,
      );

      final policy = await findApplicablePolicy(
        session,
        cityId: c.cityId,
        departmentId: c.departmentId,
        severity: effectiveSeverity,
      );
      final warningPercent = policy?.warningThresholdPercent ?? 75;
      final dueAt = c.slaResolutionDueAt?.toUtc();

      EscalationLevel? nextLevel;
      String? eventType;
      String? reason;

      if (dueAt != null && !referenceNow.isBefore(dueAt)) {
        final targetLevel = effectiveSeverity == SeverityLevel.critical
            ? EscalationLevel.critical
            : EscalationLevel.level2;
        if (_escalationRank(c.escalationLevel) < _escalationRank(targetLevel)) {
          nextLevel = targetLevel;
          eventType = OutboxService.complaintSlaBreached;
          reason = 'Resolution SLA deadline breached.';
        }
      } else if (dueAt != null &&
          _isApproaching(
            submittedAt: c.submittedAt.toUtc(),
            dueAt: dueAt,
            now: referenceNow,
            warningThresholdPercent: warningPercent,
          )) {
        if (_escalationRank(c.escalationLevel) <
            _escalationRank(EscalationLevel.warning)) {
          nextLevel = EscalationLevel.warning;
          eventType = OutboxService.complaintSlaWarning;
          reason = 'Complaint is approaching its SLA resolution deadline.';
        }
      } else if (c.assignedOfficerId == null &&
          referenceNow.difference(c.submittedAt.toUtc()).inMinutes >= 30 &&
          _escalationRank(c.escalationLevel) <
              _escalationRank(EscalationLevel.level1)) {
        nextLevel = EscalationLevel.level1;
        eventType = OutboxService.complaintEscalated;
        reason = 'Complaint has remained unassigned for more than 30 minutes.';
      }

      if (nextLevel == null || eventType == null) continue;
      final targetEscalationLevel = nextLevel;
      final targetEventType = eventType;

      await session.db.transaction((tx) async {
        await Complaint.db.updateRow(
          session,
          c.copyWith(
            escalationLevel: targetEscalationLevel,
            lastEscalatedAt: referenceNow,
            updatedAt: referenceNow,
          ),
          transaction: tx,
        );

        await OutboxService.enqueue(
          session,
          eventType: targetEventType,
          aggregateType: 'complaint',
          aggregateId: c.id.toString(),
          data: OutboxService.complaintEventData(
            c,
            extra: <String, dynamic>{
              'escalationLevel': targetEscalationLevel.name,
              'reason': reason,
              'slaResolutionDueAt': dueAt?.toIso8601String(),
            },
          ),
          transaction: tx,
        );

        await NotificationService.notifyDepartmentAdmins(
          session,
          cityId: c.cityId,
          departmentId: c.departmentId,
          complaintId: c.id,
          notificationType: targetEventType,
          title: 'SLA Alert: ${c.trackingCode}',
          message: reason ?? 'SLA threshold reached for ${c.trackingCode}.',
          transaction: tx,
        );

        await AuditService.record(
          session,
          actorUserIdentifier: actorUserIdentifier,
          action: targetEventType,
          entityType: 'complaint',
          entityId: c.id.toString(),
          cityId: c.cityId,
          departmentId: c.departmentId,
          reason: reason,
          details: <String, dynamic>{
            'previousEscalationLevel': c.escalationLevel.name,
            'newEscalationLevel': targetEscalationLevel.name,
          },
          transaction: tx,
        );
      });

      if (eventType == OutboxService.complaintSlaWarning) {
        warningCount++;
      } else if (eventType == OutboxService.complaintSlaBreached) {
        breachCount++;
      } else {
        escalationCount++;
      }
    }

    return SlaMonitorSummary(
      scannedCount: activeComplaints.length,
      warningEventsCreated: warningCount,
      breachEventsCreated: breachCount,
      escalationEventsCreated: escalationCount,
    );
  }

  static bool _isApproaching({
    required DateTime submittedAt,
    required DateTime dueAt,
    required DateTime now,
    required int warningThresholdPercent,
  }) {
    final totalSeconds = dueAt.difference(submittedAt).inSeconds;
    if (totalSeconds <= 0) return false;
    final elapsedSeconds = now.difference(submittedAt).inSeconds;
    return elapsedSeconds * 100 >= totalSeconds * warningThresholdPercent;
  }

  static int _escalationRank(EscalationLevel level) {
    switch (level) {
      case EscalationLevel.none:
        return 0;
      case EscalationLevel.warning:
        return 1;
      case EscalationLevel.level1:
        return 2;
      case EscalationLevel.level2:
        return 3;
      case EscalationLevel.critical:
        return 4;
    }
  }
}
