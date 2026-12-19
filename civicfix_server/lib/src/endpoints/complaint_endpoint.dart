import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/audit_service.dart';
import '../services/auth_guard_service.dart';
import '../services/complaint_service.dart';
import '../services/validation_service.dart';

/// Public map queries and authenticated citizen complaint workflows.
class ComplaintEndpoint extends Endpoint {
  /// Public OpenStreetMap-compatible nearby complaint search.
  ///
  /// Returns [PublicComplaintSummary] only — never exposes reporter identity,
  /// private attachments, or internal officer details.
  Future<List<PublicComplaintSummary>> listNearbyPublicComplaints(
    Session session,
    NearbyComplaintFilter filter,
  ) async {
    final limit = ValidationService.clampPaginationLimit(filter.limit);
    final offset = ValidationService.clampPaginationOffset(filter.offset);

    if (filter.centerLatitude != null && filter.centerLongitude != null) {
      ValidationService.validateCoordinates(
        filter.centerLatitude!,
        filter.centerLongitude!,
      );
    }
    if (filter.minLatitude != null && filter.minLongitude != null) {
      ValidationService.validateCoordinates(
        filter.minLatitude!,
        filter.minLongitude!,
      );
    }
    if (filter.maxLatitude != null && filter.maxLongitude != null) {
      ValidationService.validateCoordinates(
        filter.maxLatitude!,
        filter.maxLongitude!,
      );
    }

    // Derive bounding box if center + radiusKm was given.
    double? minLat = filter.minLatitude;
    double? maxLat = filter.maxLatitude;
    double? minLng = filter.minLongitude;
    double? maxLng = filter.maxLongitude;

    final radiusKm = filter.radiusKm;
    if (filter.centerLatitude != null &&
        filter.centerLongitude != null &&
        radiusKm != null &&
        radiusKm > 0) {
      final latDelta = radiusKm / 111.0;
      final lngDelta = radiusKm / 111.0;
      minLat ??= filter.centerLatitude! - latDelta;
      maxLat ??= filter.centerLatitude! + latDelta;
      minLng ??= filter.centerLongitude! - lngDelta;
      maxLng ??= filter.centerLongitude! + lngDelta;
    }

    final rows = await Complaint.db.find(
      session,
      where: (t) {
        Expression expr = Constant.bool(true);
        if (filter.cityId != null) {
          expr = expr & t.cityId.equals(filter.cityId!);
        }
        if (filter.wardId != null) {
          expr = expr & t.wardId.equals(filter.wardId!);
        }
        if (filter.status != null) {
          expr = expr & t.status.equals(filter.status!);
        }
        if (filter.category != null && filter.category!.trim().isNotEmpty) {
          expr = expr & t.issueCategory.ilike('%${filter.category!.trim()}%');
        }
        if (filter.fromDate != null) {
          expr = expr & (t.submittedAt >= filter.fromDate!.toUtc());
        }
        if (filter.toDate != null) {
          expr = expr & (t.submittedAt <= filter.toDate!.toUtc());
        }
        if (minLat != null) {
          expr = expr & (t.latitude >= minLat);
        }
        if (maxLat != null) {
          expr = expr & (t.latitude <= maxLat);
        }
        if (minLng != null) {
          expr = expr & (t.longitude >= minLng);
        }
        if (maxLng != null) {
          expr = expr & (t.longitude <= maxLng);
        }
        return expr;
      },
      orderBy: (t) => t.priorityScore.desc(),
      limit: limit,
      offset: offset,
    );

    final summaries = <PublicComplaintSummary>[];
    for (final c in rows) {
      if (filter.centerLatitude != null &&
          filter.centerLongitude != null &&
          radiusKm != null &&
          radiusKm > 0) {
        final dist = ComplaintService.haversineDistanceKm(
          filter.centerLatitude!,
          filter.centerLongitude!,
          c.latitude,
          c.longitude,
        );
        if (dist > radiusKm) continue;
      }

      final summary = ComplaintService.toPublicSummary(c);
      if (filter.severity != null &&
          summary.effectiveSeverity != filter.severity) {
        continue;
      }
      summaries.add(summary);
    }

    return summaries;
  }

  /// Active cities for Flutter dropdowns/map initialization.
  Future<List<City>> listReferenceCities(Session session) async {
    return City.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.name,
    );
  }

  /// Active departments for a city.
  Future<List<Department>> listReferenceDepartments(
    Session session,
    int cityId,
  ) async {
    return Department.db.find(
      session,
      where: (t) => t.cityId.equals(cityId) & t.isActive.equals(true),
      orderBy: (t) => t.name,
    );
  }

  /// Active wards for a city.
  Future<List<Ward>> listReferenceWards(
    Session session,
    int cityId,
  ) async {
    return Ward.db.find(
      session,
      where: (t) => t.cityId.equals(cityId) & t.isActive.equals(true),
      orderBy: (t) => t.name,
    );
  }

  /// Creates a new civic complaint for the authenticated citizen.
  Future<Complaint> createComplaint(
    Session session,
    CreateComplaintRequest request,
  ) async {
    final reporter = await AuthGuardService.requireProfile(session);
    final complaint = await ComplaintService.createComplaint(
      session,
      reporter: reporter,
      request: request,
    );
    // Strip internal fields before returning to citizen callers.
    if (reporter.role == CivicRole.citizen) {
      return complaint.copyWith(
        assignedOfficerId: null,
        aiModelMetadata: null,
        manualReviewReason: null,
      );
    }
    return complaint;
  }

  /// Returns complaints submitted by the authenticated user.
  Future<List<Complaint>> getMyComplaints(
    Session session, {
    ComplaintStatus? status,
    int limit = 50,
    int offset = 0,
  }) async {
    final profile = await AuthGuardService.requireProfile(session);
    final rows = await Complaint.db.find(
      session,
      where: (t) {
        final mine = t.reporterUserIdentifier.equals(
          profile.authUserIdentifier,
        );
        return status == null ? mine : (mine & t.status.equals(status));
      },
      orderBy: (t) => t.submittedAt.desc(),
      limit: ValidationService.clampPaginationLimit(limit),
      offset: ValidationService.clampPaginationOffset(offset),
    );
    return rows
        .map(
          (c) => c.copyWith(
            assignedOfficerId: null,
            aiModelMetadata: null,
            manualReviewReason: null,
          ),
        )
        .toList();
  }

  /// Returns full authorized complaint detail (owner or authorized staff only).
  Future<ComplaintDetailResponse> getComplaintDetails(
    Session session,
    int complaintId,
  ) async {
    final profile = await AuthGuardService.requireProfile(session);
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(
        code: 'not_found',
        message: 'Complaint not found.',
      );
    }
    return ComplaintService.buildAuthorizedDetail(
      session,
      actor: profile,
      complaint: complaint,
    );
  }

  /// Retrieves complaint detail by tracking code (owner or authorized staff only).
  Future<ComplaintDetailResponse> getComplaintByTrackingCode(
    Session session,
    String trackingCode,
  ) async {
    final profile = await AuthGuardService.requireProfile(session);
    final cleanCode = ValidationService.requireNonEmpty(
      trackingCode,
      field: 'trackingCode',
      minLength: 3,
      maxLength: 64,
    );
    final complaint = await Complaint.db.findFirstRow(
      session,
      where: (t) => t.trackingCode.equals(cleanCode.toUpperCase()),
    );
    if (complaint == null) {
      throw CivicException(
        code: 'not_found',
        message: 'Complaint with tracking code "$cleanCode" was not found.',
      );
    }
    return ComplaintService.buildAuthorizedDetail(
      session,
      actor: profile,
      complaint: complaint,
    );
  }

  /// Returns status history for an authorized complaint.
  Future<List<ComplaintStatusHistory>> getComplaintStatusHistory(
    Session session,
    int complaintId,
  ) async {
    final profile = await AuthGuardService.requireProfile(session);
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(
        code: 'not_found',
        message: 'Complaint not found.',
      );
    }
    final isOwner =
        complaint.reporterUserIdentifier == profile.authUserIdentifier;
    final isStaff = await AuthGuardService.isStaffAuthorizedForComplaint(
      session,
      profile: profile,
      complaint: complaint,
    );
    if (!isOwner && !isStaff) {
      throw CivicException(
        code: 'forbidden',
        message: 'You are not authorized to view this complaint history.',
      );
    }
    return ComplaintStatusHistory.db.find(
      session,
      where: (t) => t.complaintId.equals(complaintId),
      orderBy: (t) => t.timestamp,
    );
  }

  /// Allows the reporting citizen to submit feedback ONLY after resolution.
  Future<CitizenFeedback> submitFeedback(
    Session session, {
    required int complaintId,
    required int rating,
    String? comments,
  }) async {
    final profile = await AuthGuardService.requireProfile(session);
    ValidationService.validateFeedbackRating(rating);

    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(
        code: 'not_found',
        message: 'Complaint not found.',
      );
    }
    if (complaint.reporterUserIdentifier != profile.authUserIdentifier) {
      throw CivicException(
        code: 'forbidden',
        message:
            'Only the reporting citizen can submit feedback for this complaint.',
      );
    }
    if (complaint.status != ComplaintStatus.resolved) {
      throw CivicException(
        code: 'feedback_not_allowed',
        message:
            'Feedback can only be submitted after a complaint is resolved.',
      );
    }

    final existing = await CitizenFeedback.db.findFirstRow(
      session,
      where: (t) =>
          t.complaintId.equals(complaintId) &
          t.citizenUserIdentifier.equals(profile.authUserIdentifier),
    );
    if (existing != null) {
      throw CivicException(
        code: 'already_exists',
        message: 'Feedback has already been submitted for this complaint.',
      );
    }

    final feedback = await CitizenFeedback.db.insertRow(
      session,
      CitizenFeedback(
        complaintId: complaintId,
        citizenUserIdentifier: profile.authUserIdentifier,
        rating: rating,
        comments: comments?.trim(),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await AuditService.record(
      session,
      actorUserIdentifier: profile.authUserIdentifier,
      action: 'complaint.feedback_submitted',
      entityType: 'complaint',
      entityId: complaintId.toString(),
      cityId: complaint.cityId,
      departmentId: complaint.departmentId,
      details: <String, dynamic>{'rating': rating},
    );

    return feedback;
  }

  /// Issues a Serverpod private storage upload description for complaint evidence.
  ///
  /// The storage path is always server-derived — client URLs are never trusted.
  Future<AttachmentUploadRequestResult> createAttachmentUploadDescription(
    Session session, {
    required int complaintId,
    required String fileName,
    required String contentType,
  }) async {
    final profile = await AuthGuardService.requireProfile(session);
    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw CivicException(code: 'not_found', message: 'Complaint not found.');
    }

    final isOwner =
        complaint.reporterUserIdentifier == profile.authUserIdentifier;
    final isStaff = await AuthGuardService.isStaffAuthorizedForComplaint(
      session,
      profile: profile,
      complaint: complaint,
    );
    if (!isOwner && !isStaff) {
      throw CivicException(
        code: 'forbidden',
        message: 'You are not authorized to upload evidence to this complaint.',
      );
    }

    final normalizedMime = ValidationService.validateAttachmentMetadata(
      fileName: fileName,
      contentType: contentType,
    );
    final safeName = ValidationService.sanitizeFileName(fileName);
    final storagePath =
        'complaints/${complaint.cityId}/${complaint.id}/${const Uuid().v4()}_$safeName';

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
        purpose: 'evidence',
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

  /// Verifies that the client finished uploading a previously issued attachment.
  Future<ComplaintAttachment> verifyAttachmentUpload(
    Session session,
    int attachmentId,
  ) async {
    final profile = await AuthGuardService.requireProfile(session);
    final attachment = await ComplaintAttachment.db.findById(
      session,
      attachmentId,
    );
    if (attachment == null) {
      throw CivicException(code: 'not_found', message: 'Attachment not found.');
    }
    if (attachment.uploadedByUserIdentifier != profile.authUserIdentifier &&
        profile.role == CivicRole.citizen) {
      throw CivicException(
        code: 'forbidden',
        message: 'You cannot verify another user\'s attachment.',
      );
    }

    final verified = await session.storage.verifyUpload(
      storageId: attachment.storageId,
      path: attachment.storagePath,
    );
    if (!verified) {
      throw CivicException(
        code: 'upload_not_found',
        message: 'Uploaded file could not be verified in storage.',
      );
    }

    return ComplaintAttachment.db.updateRow(
      session,
      attachment.copyWith(isVerified: true),
    );
  }

  /// Returns a temporary signed download URL for an authorized private attachment.
  Future<String> getAttachmentDownloadUrl(
    Session session,
    int attachmentId,
  ) async {
    final profile = await AuthGuardService.requireProfile(session);
    final attachment = await ComplaintAttachment.db.findById(
      session,
      attachmentId,
    );
    if (attachment == null || !attachment.isVerified) {
      throw CivicException(
        code: 'not_found',
        message: 'Verified attachment not found.',
      );
    }
    final complaint = await Complaint.db.findById(
      session,
      attachment.complaintId,
    );
    if (complaint == null) {
      throw CivicException(code: 'not_found', message: 'Complaint not found.');
    }
    final isOwner =
        complaint.reporterUserIdentifier == profile.authUserIdentifier;
    final isStaff = await AuthGuardService.isStaffAuthorizedForComplaint(
      session,
      profile: profile,
      complaint: complaint,
    );
    if (!isOwner && !isStaff) {
      throw CivicException(
        code: 'forbidden',
        message: 'You are not authorized to access this attachment.',
      );
    }

    final url = await session.storage.temporaryDownloadUrl(
      storageId: attachment.storageId,
      path: attachment.storagePath,
    );
    return url.toString();
  }
}
