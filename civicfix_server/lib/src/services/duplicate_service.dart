import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'audit_service.dart';
import 'priority_service.dart';

/// Duplicate grouping service.
///
/// Never deletes a citizen's original complaint or drops its tracking code.
/// Repeated submissions by the same authenticated citizen never inflate the
/// independent supporting report count.
class DuplicateService {
  DuplicateService._();

  static Future<Complaint> linkDuplicate(
    Session session, {
    required Complaint canonicalComplaint,
    required Complaint duplicateComplaint,
    required String linkedByUserIdentifier,
    DuplicateRelationType relationType = DuplicateRelationType.sameIncident,
    double? similarityScore,
    String? notes,
    Transaction? transaction,
  }) async {
    if (canonicalComplaint.id == duplicateComplaint.id) {
      throw CivicException(
        code: 'validation_error',
        message: 'A complaint cannot be linked as a duplicate of itself.',
      );
    }
    if (canonicalComplaint.cityId != duplicateComplaint.cityId) {
      throw CivicException(
        code: 'forbidden_city',
        message: 'Cannot link complaints across different cities.',
      );
    }

    final existingLink = await DuplicateReportLink.db.findFirstRow(
      session,
      where: (t) => t.duplicateComplaintId.equals(duplicateComplaint.id!),
      transaction: transaction,
    );
    if (existingLink != null) {
      return canonicalComplaint;
    }

    final now = DateTime.now().toUtc();
    DuplicateGroup? group;
    if (canonicalComplaint.duplicateGroupId != null) {
      group = await DuplicateGroup.db.findById(
        session,
        canonicalComplaint.duplicateGroupId!,
        transaction: transaction,
      );
    }
    group ??= await DuplicateGroup.db.insertRow(
      session,
      DuplicateGroup(
        groupCode: 'DUP-${const Uuid().v4().substring(0, 8).toUpperCase()}',
        cityId: canonicalComplaint.cityId,
        wardId: canonicalComplaint.wardId,
        canonicalComplaintId: canonicalComplaint.id,
        issueCategory: canonicalComplaint.issueCategory,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );

    await DuplicateReportLink.db.insertRow(
      session,
      DuplicateReportLink(
        duplicateGroupId: group.id!,
        canonicalComplaintId: canonicalComplaint.id!,
        duplicateComplaintId: duplicateComplaint.id!,
        relationType: relationType,
        similarityScore: similarityScore,
        linkedByUserIdentifier: linkedByUserIdentifier,
        notes: notes?.trim(),
        createdAt: now,
      ),
      transaction: transaction,
    );

    await Complaint.db.updateRow(
      session,
      duplicateComplaint.copyWith(
        duplicateGroupId: group.id,
        isCanonicalReport: false,
        updatedAt: now,
      ),
      transaction: transaction,
    );

    final updatedCanonical = await recalculateGroupPriority(
      session,
      canonicalComplaint: canonicalComplaint.copyWith(
        duplicateGroupId: group.id,
        isCanonicalReport: true,
      ),
      now: now,
      transaction: transaction,
    );

    await AuditService.record(
      session,
      actorUserIdentifier: linkedByUserIdentifier,
      action: 'complaint.duplicate_linked',
      entityType: 'complaint',
      entityId: duplicateComplaint.id.toString(),
      cityId: canonicalComplaint.cityId,
      departmentId: canonicalComplaint.departmentId,
      details: <String, dynamic>{
        'groupId': group.id,
        'canonicalComplaintId': canonicalComplaint.id,
        'duplicateComplaintId': duplicateComplaint.id,
        'relationType': relationType.name,
        'similarityScore': similarityScore,
        'distinctReporterCount': updatedCanonical.independentReportCount,
      },
      transaction: transaction,
    );

    return updatedCanonical;
  }

  /// Counts distinct authenticated reporters in the complaint's duplicate group
  /// and persists the recalculated authoritative priority score.
  static Future<Complaint> recalculateGroupPriority(
    Session session, {
    required Complaint canonicalComplaint,
    DateTime? now,
    Transaction? transaction,
  }) async {
    final reporterIds = <String>{canonicalComplaint.reporterUserIdentifier};
    if (canonicalComplaint.duplicateGroupId != null) {
      final groupComplaints = await Complaint.db.find(
        session,
        where: (t) =>
            t.duplicateGroupId.equals(canonicalComplaint.duplicateGroupId!),
        transaction: transaction,
      );
      for (final item in groupComplaints) {
        reporterIds.add(item.reporterUserIdentifier);
      }
    }

    final distinctCount = PriorityService.countDistinctReporters(reporterIds);
    final updated = PriorityService.applyToComplaint(
      canonicalComplaint,
      distinctReporterCount: distinctCount,
      now: now,
    ).copyWith(updatedAt: (now ?? DateTime.now().toUtc()).toUtc());

    return Complaint.db.updateRow(session, updated, transaction: transaction);
  }
}
