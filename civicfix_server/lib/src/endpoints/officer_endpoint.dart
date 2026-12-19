import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_guard_service.dart';
import '../services/complaint_service.dart';
import '../services/validation_service.dart';

/// Field officer workload, assigned complaints, progress updates, and
/// resolution evidence uploads.
class OfficerEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<OfficerWorkloadSummary> getMyWorkload(Session session) async {
    final profile = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer},
    );
    final officer = await AuthGuardService.requireActiveOfficerForProfile(
      session,
      profile,
    );
    final coverages = await OfficerWardCoverage.db.find(
      session,
      where: (t) => t.officerId.equals(officer.id!),
    );
    final activeCount = await Complaint.db.count(
      session,
      where: (t) =>
          t.assignedOfficerId.equals(officer.id!) &
          t.status.inSet(ValidationService.activeStatuses),
    );
    final resolvedCount = await Complaint.db.count(
      session,
      where: (t) =>
          t.assignedOfficerId.equals(officer.id!) &
          t.status.equals(ComplaintStatus.resolved),
    );

    final ratio = officer.maxActiveComplaints <= 0
        ? 1.0
        : activeCount / officer.maxActiveComplaints;

    return OfficerWorkloadSummary(
      officerId: officer.id!,
      userProfileId: profile.id!,
      fullName: profile.fullName,
      designation: officer.designation,
      cityId: officer.cityId,
      departmentId: officer.departmentId,
      maxActiveComplaints: officer.maxActiveComplaints,
      activeComplaintCount: activeCount,
      resolvedComplaintCount: resolvedCount,
      workloadRatio: ratio,
      isAvailable: officer.isAvailable,
      isActive: officer.isActive,
      coveredWardIds: coverages.map((c) => c.wardId).toList(),
      lastAssignedAt: officer.lastAssignedAt,
    );
  }

  Future<List<Complaint>> getMyAssignedComplaints(
    Session session, {
    ComplaintStatus? status,
    int limit = 50,
    int offset = 0,
  }) async {
    final profile = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer},
    );
    final officer = await AuthGuardService.requireActiveOfficerForProfile(
      session,
      profile,
    );
    return Complaint.db.find(
      session,
      where: (t) {
        final mine = t.assignedOfficerId.equals(officer.id!);
        return status == null ? mine : (mine & t.status.equals(status));
      },
      orderBy: (t) => t.priorityScore.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
  }

  /// Updates status/progress on a complaint assigned to this officer.
  Future<Complaint> updateWorkProgress(
    Session session, {
    required int complaintId,
    required ComplaintStatus newStatus,
    String? notes,
    String? resolutionNotes,
  }) async {
    const allowedOfficerStatuses = <ComplaintStatus>{
      ComplaintStatus.accepted,
      ComplaintStatus.inProgress,
      ComplaintStatus.resolved,
    };
    if (!allowedOfficerStatuses.contains(newStatus)) {
      throw CivicException(
        code: 'forbidden_transition',
        message:
            'Officers can only move assigned complaints to accepted, inProgress, or resolved.',
      );
    }

    final profile = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer},
    );
    final officer = await AuthGuardService.requireActiveOfficerForProfile(
      session,
      profile,
    );
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(code: 'not_found', message: 'Complaint not found.');
    }
    AuthGuardService.ensureDepartmentAccess(
      profile,
      cityId: complaint.cityId,
      departmentId: complaint.departmentId,
    );
    if (complaint.assignedOfficerId != officer.id) {
      throw CivicException(
        code: 'forbidden',
        message: 'You can only update complaints assigned to you.',
      );
    }

    return ComplaintService.transitionStatus(
      session,
      complaint: complaint,
      newStatus: newStatus,
      actor: profile,
      notes: notes,
      resolutionNotes: resolutionNotes,
    );
  }

  /// Issues a private upload description for resolution evidence.
  Future<AttachmentUploadRequestResult> createResolutionUploadDescription(
    Session session, {
    required int complaintId,
    required String fileName,
    required String contentType,
  }) async {
    final profile = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer},
    );
    final officer = await AuthGuardService.requireActiveOfficerForProfile(
      session,
      profile,
    );
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(code: 'not_found', message: 'Complaint not found.');
    }
    if (complaint.assignedOfficerId != officer.id) {
      throw CivicException(
        code: 'forbidden',
        message:
            'You can only upload resolution evidence for complaints assigned to you.',
      );
    }

    final normalizedMime = ValidationService.validateAttachmentMetadata(
      fileName: fileName,
      contentType: contentType,
    );
    final safeName = ValidationService.sanitizeFileName(fileName);
    final storagePath =
        'resolutions/${complaint.cityId}/${complaint.id}/${const Uuid().v4()}_$safeName';

    final uploadDescription = await session.storage.createUploadDescription(
      storageId: ComplaintService.privateStorageId,
      path: storagePath,
    );

    final attachment = await ComplaintAttachment.db.insertRow(
      session,
      ComplaintAttachment(
        complaintId: complaint.id!,
        uploadedByUserIdentifier: profile.authUserIdentifier,
        storageId: ComplaintService.privateStorageId,
        storagePath: storagePath,
        fileName: safeName,
        contentType: normalizedMime,
        purpose: 'resolution',
        isVerified: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return AttachmentUploadRequestResult(
      attachmentId: attachment.id!,
      storageId: ComplaintService.privateStorageId,
      storagePath: storagePath,
      uploadDescription: uploadDescription,
    );
  }

  Future<ComplaintAttachment> verifyResolutionUpload(
    Session session,
    int attachmentId,
  ) async {
    final profile = await AuthGuardService.requireRoles(
      session,
      {CivicRole.officer},
    );
    final attachment = await ComplaintAttachment.db.findById(
      session,
      attachmentId,
    );
    if (attachment == null) {
      throw CivicException(code: 'not_found', message: 'Attachment not found.');
    }
    if (attachment.uploadedByUserIdentifier != profile.authUserIdentifier) {
      throw CivicException(
        code: 'forbidden',
        message: 'You cannot verify another user\'s upload.',
      );
    }

    final verified = await session.storage.verifyUpload(
      storageId: attachment.storageId,
      path: attachment.storagePath,
    );
    if (!verified) {
      throw CivicException(
        code: 'upload_not_found',
        message: 'Uploaded resolution file could not be verified.',
      );
    }

    return ComplaintAttachment.db.updateRow(
      session,
      attachment.copyWith(isVerified: true),
    );
  }
}
