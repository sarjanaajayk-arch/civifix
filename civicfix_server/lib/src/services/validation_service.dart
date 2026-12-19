import '../generated/protocol.dart';

/// Pure validation helpers and strict complaint lifecycle transition rules.
class ValidationService {
  ValidationService._();

  static const int maxTitleLength = 160;
  static const int maxDescriptionLength = 4000;
  static const int maxAddressLength = 400;
  static const int maxReasonLength = 1000;
  static const int maxAttachmentBytes = 10 * 1024 * 1024; // 10 MB

  static const Set<String> allowedAttachmentMimeTypes = <String>{
    'image/jpeg',
    'image/jpg',
    'image/png',
    'image/webp',
    'image/heic',
    'application/pdf',
  };

  static const Set<ComplaintStatus> activeStatuses = <ComplaintStatus>{
    ComplaintStatus.submitted,
    ComplaintStatus.accepted,
    ComplaintStatus.scheduled,
    ComplaintStatus.inProgress,
    ComplaintStatus.reassigned,
  };

  static const Map<ComplaintStatus, Set<ComplaintStatus>> allowedTransitions =
      <ComplaintStatus, Set<ComplaintStatus>>{
        ComplaintStatus.submitted: <ComplaintStatus>{
          ComplaintStatus.accepted,
          ComplaintStatus.reassigned,
          ComplaintStatus.rejected,
        },
        ComplaintStatus.accepted: <ComplaintStatus>{
          ComplaintStatus.scheduled,
          ComplaintStatus.inProgress,
          ComplaintStatus.reassigned,
          ComplaintStatus.rejected,
        },
        ComplaintStatus.scheduled: <ComplaintStatus>{
          ComplaintStatus.inProgress,
          ComplaintStatus.reassigned,
          ComplaintStatus.rejected,
        },
        ComplaintStatus.reassigned: <ComplaintStatus>{
          ComplaintStatus.accepted,
          ComplaintStatus.scheduled,
          ComplaintStatus.inProgress,
          ComplaintStatus.reassigned,
          ComplaintStatus.rejected,
        },
        ComplaintStatus.inProgress: <ComplaintStatus>{
          ComplaintStatus.resolved,
          ComplaintStatus.reassigned,
          ComplaintStatus.rejected,
        },
        ComplaintStatus.resolved: <ComplaintStatus>{},
        ComplaintStatus.rejected: <ComplaintStatus>{},
      };

  static bool isStatusActive(ComplaintStatus status) =>
      activeStatuses.contains(status);

  static String requireNonEmpty(
    String? value, {
    required String field,
    int minLength = 1,
    int maxLength = 4000,
    String? message,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length < minLength) {
      throw CivicException(
        code: 'validation_error',
        message: message ?? '$field must be at least $minLength characters.',
        field: field,
      );
    }
    if (trimmed.length > maxLength) {
      throw CivicException(
        code: 'validation_error',
        message: '$field must be at most $maxLength characters.',
        field: field,
      );
    }
    return trimmed;
  }

  static void validateCoordinates(double latitude, double longitude) {
    if (latitude.isNaN ||
        latitude.isInfinite ||
        latitude < -90 ||
        latitude > 90) {
      throw CivicException(
        code: 'invalid_coordinates',
        message: 'Latitude must be between -90 and 90.',
        field: 'latitude',
      );
    }
    if (longitude.isNaN ||
        longitude.isInfinite ||
        longitude < -180 ||
        longitude > 180) {
      throw CivicException(
        code: 'invalid_coordinates',
        message: 'Longitude must be between -180 and 180.',
        field: 'longitude',
      );
    }
  }

  static void validateCreateComplaintRequest(CreateComplaintRequest request) {
    requireNonEmpty(
      request.title,
      field: 'title',
      minLength: 3,
      maxLength: maxTitleLength,
    );
    requireNonEmpty(
      request.description,
      field: 'description',
      minLength: 10,
      maxLength: maxDescriptionLength,
    );
    requireNonEmpty(
      request.issueCategory,
      field: 'issueCategory',
      minLength: 2,
      maxLength: 80,
    );
    if (request.cityId <= 0) {
      throw CivicException(
        code: 'validation_error',
        message: 'A valid cityId is required.',
        field: 'cityId',
      );
    }
    if (request.wardId <= 0) {
      throw CivicException(
        code: 'validation_error',
        message: 'A valid wardId is required.',
        field: 'wardId',
      );
    }
    if (request.address != null &&
        request.address!.trim().length > maxAddressLength) {
      throw CivicException(
        code: 'validation_error',
        message: 'Address must be at most $maxAddressLength characters.',
        field: 'address',
      );
    }
    if (request.clientRequestId != null &&
        request.clientRequestId!.trim().length > 128) {
      throw CivicException(
        code: 'validation_error',
        message: 'clientRequestId must be at most 128 characters.',
        field: 'clientRequestId',
      );
    }
    if (request.publicImpactScore != null &&
        (request.publicImpactScore! < 0 || request.publicImpactScore! > 100)) {
      throw CivicException(
        code: 'validation_error',
        message: 'publicImpactScore must be between 0 and 100.',
        field: 'publicImpactScore',
      );
    }
    validateCoordinates(request.latitude, request.longitude);
  }

  static void validateFeedbackRating(int rating) {
    if (rating < 1 || rating > 5) {
      throw CivicException(
        code: 'validation_error',
        message: 'Rating must be between 1 and 5.',
        field: 'rating',
      );
    }
  }

  static String validateAttachmentMetadata({
    required String fileName,
    required String contentType,
  }) {
    final cleanName = requireNonEmpty(
      fileName,
      field: 'fileName',
      minLength: 1,
      maxLength: 180,
    );
    if (cleanName.contains('..') ||
        cleanName.contains('/') ||
        cleanName.contains(r'\')) {
      throw CivicException(
        code: 'validation_error',
        message: 'File name must not contain path traversal characters.',
        field: 'fileName',
      );
    }
    final normalizedMime = contentType.trim().toLowerCase();
    if (!allowedAttachmentMimeTypes.contains(normalizedMime)) {
      throw CivicException(
        code: 'unsupported_media_type',
        message: 'Content type "$contentType" is not permitted.',
        field: 'contentType',
      );
    }
    return normalizedMime;
  }

  static String sanitizeFileName(String fileName) {
    final trimmed = fileName.trim();
    final safe = trimmed.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    return safe.isEmpty ? 'attachment' : safe;
  }

  static void validateTransition({
    required ComplaintStatus from,
    required ComplaintStatus to,
    String? reason,
    String? resolutionNotes,
    bool hasResolutionEvidence = false,
  }) {
    final allowed = allowedTransitions[from] ?? const <ComplaintStatus>{};
    if (!allowed.contains(to)) {
      throw CivicException(
        code: 'invalid_transition',
        message:
            'Transition from "${from.name}" to "${to.name}" is not allowed.',
        field: 'status',
      );
    }
    if (to == ComplaintStatus.rejected) {
      requireNonEmpty(
        reason,
        field: 'reason',
        minLength: 5,
        maxLength: maxReasonLength,
        message:
            'A meaningful rejection reason (at least 5 characters) is required.',
      );
    }
    if (to == ComplaintStatus.reassigned) {
      requireNonEmpty(
        reason,
        field: 'reason',
        minLength: 5,
        maxLength: maxReasonLength,
        message:
            'A meaningful reassignment reason (at least 5 characters) is required.',
      );
    }
    if (to == ComplaintStatus.resolved) {
      final hasNotes =
          resolutionNotes != null && resolutionNotes.trim().length >= 5;
      if (!hasNotes && !hasResolutionEvidence) {
        throw CivicException(
          code: 'validation_error',
          message:
              'Resolving a complaint requires resolution notes (at least 5 characters) or verified resolution evidence.',
          field: 'resolutionNotes',
        );
      }
    }
  }

  static int clampPaginationLimit(
    int? limit, {
    int fallback = 50,
    int max = 200,
  }) {
    if (limit == null || limit <= 0) return fallback;
    return limit > max ? max : limit;
  }

  static int clampPaginationOffset(int? offset) {
    if (offset == null || offset < 0) return 0;
    return offset;
  }
}
