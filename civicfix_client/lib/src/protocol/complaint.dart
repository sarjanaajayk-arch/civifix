/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'complaint_status.dart' as _is7l8yh9;
import 'escalation_level.dart' as _ifa2f6cd;
import 'severity_level.dart' as _ifqynyy2;

abstract class Complaint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Complaint._({
    this.id,
    required this.trackingCode,
    this.clientRequestId,
    required this.reporterUserIdentifier,
    required this.cityId,
    this.departmentId,
    required this.wardId,
    required this.title,
    required this.description,
    required this.issueCategory,
    required this.reportedSeverity,
    this.verifiedSeverity,
    this.aiSuggestedSeverity,
    this.aiSuggestedDepartmentCode,
    this.aiSuggestedCategory,
    this.aiConfidence,
    this.aiSummary,
    this.aiTagsJson,
    this.aiSuggestedAction,
    this.aiModelMetadata,
    this.aiAnalyzedAt,
    bool? needsManualReview,
    this.manualReviewReason,
    required this.latitude,
    required this.longitude,
    this.address,
    _is7l8yh9.ComplaintStatus? status,
    int? priorityScore,
    int? severityBaseScore,
    int? independentReportCount,
    int? publicImpactScore,
    int? waitingTimeScore,
    this.assignedOfficerId,
    this.duplicateGroupId,
    bool? isCanonicalReport,
    _ifa2f6cd.EscalationLevel? escalationLevel,
    this.lastEscalatedAt,
    this.slaResponseDueAt,
    this.slaResolutionDueAt,
    DateTime? submittedAt,
    DateTime? updatedAt,
    this.acceptedAt,
    this.scheduledAt,
    this.inProgressAt,
    this.resolvedAt,
    this.resolutionNotes,
    this.rejectionReason,
    this.reassignmentReason,
  }) : needsManualReview = needsManualReview ?? false,
       status = status ?? _is7l8yh9.ComplaintStatus.submitted,
       priorityScore = priorityScore ?? 0,
       severityBaseScore = severityBaseScore ?? 0,
       independentReportCount = independentReportCount ?? 1,
       publicImpactScore = publicImpactScore ?? 0,
       waitingTimeScore = waitingTimeScore ?? 0,
       isCanonicalReport = isCanonicalReport ?? true,
       escalationLevel = escalationLevel ?? _ifa2f6cd.EscalationLevel.none,
       submittedAt = submittedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Complaint({
    int? id,
    required String trackingCode,
    String? clientRequestId,
    required String reporterUserIdentifier,
    required int cityId,
    int? departmentId,
    required int wardId,
    required String title,
    required String description,
    required String issueCategory,
    required _ifqynyy2.SeverityLevel reportedSeverity,
    _ifqynyy2.SeverityLevel? verifiedSeverity,
    _ifqynyy2.SeverityLevel? aiSuggestedSeverity,
    String? aiSuggestedDepartmentCode,
    String? aiSuggestedCategory,
    double? aiConfidence,
    String? aiSummary,
    String? aiTagsJson,
    String? aiSuggestedAction,
    String? aiModelMetadata,
    DateTime? aiAnalyzedAt,
    bool? needsManualReview,
    String? manualReviewReason,
    required double latitude,
    required double longitude,
    String? address,
    _is7l8yh9.ComplaintStatus? status,
    int? priorityScore,
    int? severityBaseScore,
    int? independentReportCount,
    int? publicImpactScore,
    int? waitingTimeScore,
    int? assignedOfficerId,
    int? duplicateGroupId,
    bool? isCanonicalReport,
    _ifa2f6cd.EscalationLevel? escalationLevel,
    DateTime? lastEscalatedAt,
    DateTime? slaResponseDueAt,
    DateTime? slaResolutionDueAt,
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt,
    DateTime? scheduledAt,
    DateTime? inProgressAt,
    DateTime? resolvedAt,
    String? resolutionNotes,
    String? rejectionReason,
    String? reassignmentReason,
  }) = _ComplaintImpl;

  factory Complaint.fromJson(Map<String, dynamic> jsonSerialization) {
    return Complaint(
      id: jsonSerialization['id'] as int?,
      trackingCode: jsonSerialization['trackingCode'] as String,
      clientRequestId: jsonSerialization['clientRequestId'] as String?,
      reporterUserIdentifier:
          jsonSerialization['reporterUserIdentifier'] as String,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      wardId: jsonSerialization['wardId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      issueCategory: jsonSerialization['issueCategory'] as String,
      reportedSeverity: _ifqynyy2.SeverityLevel.fromJson(
        (jsonSerialization['reportedSeverity'] as String),
      ),
      verifiedSeverity: jsonSerialization['verifiedSeverity'] == null
          ? null
          : _ifqynyy2.SeverityLevel.fromJson(
              (jsonSerialization['verifiedSeverity'] as String),
            ),
      aiSuggestedSeverity: jsonSerialization['aiSuggestedSeverity'] == null
          ? null
          : _ifqynyy2.SeverityLevel.fromJson(
              (jsonSerialization['aiSuggestedSeverity'] as String),
            ),
      aiSuggestedDepartmentCode:
          jsonSerialization['aiSuggestedDepartmentCode'] as String?,
      aiSuggestedCategory: jsonSerialization['aiSuggestedCategory'] as String?,
      aiConfidence: (jsonSerialization['aiConfidence'] as num?)?.toDouble(),
      aiSummary: jsonSerialization['aiSummary'] as String?,
      aiTagsJson: jsonSerialization['aiTagsJson'] as String?,
      aiSuggestedAction: jsonSerialization['aiSuggestedAction'] as String?,
      aiModelMetadata: jsonSerialization['aiModelMetadata'] as String?,
      aiAnalyzedAt: jsonSerialization['aiAnalyzedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['aiAnalyzedAt'],
            ),
      needsManualReview: jsonSerialization['needsManualReview'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['needsManualReview'],
            ),
      manualReviewReason: jsonSerialization['manualReviewReason'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      address: jsonSerialization['address'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _is7l8yh9.ComplaintStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      priorityScore: jsonSerialization['priorityScore'] as int?,
      severityBaseScore: jsonSerialization['severityBaseScore'] as int?,
      independentReportCount:
          jsonSerialization['independentReportCount'] as int?,
      publicImpactScore: jsonSerialization['publicImpactScore'] as int?,
      waitingTimeScore: jsonSerialization['waitingTimeScore'] as int?,
      assignedOfficerId: jsonSerialization['assignedOfficerId'] as int?,
      duplicateGroupId: jsonSerialization['duplicateGroupId'] as int?,
      isCanonicalReport: jsonSerialization['isCanonicalReport'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCanonicalReport'],
            ),
      escalationLevel: jsonSerialization['escalationLevel'] == null
          ? null
          : _ifa2f6cd.EscalationLevel.fromJson(
              (jsonSerialization['escalationLevel'] as String),
            ),
      lastEscalatedAt: jsonSerialization['lastEscalatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastEscalatedAt'],
            ),
      slaResponseDueAt: jsonSerialization['slaResponseDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResponseDueAt'],
            ),
      slaResolutionDueAt: jsonSerialization['slaResolutionDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResolutionDueAt'],
            ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acceptedAt'],
            ),
      scheduledAt: jsonSerialization['scheduledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledAt'],
            ),
      inProgressAt: jsonSerialization['inProgressAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['inProgressAt'],
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      resolutionNotes: jsonSerialization['resolutionNotes'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
      reassignmentReason: jsonSerialization['reassignmentReason'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String trackingCode;

  String? clientRequestId;

  String reporterUserIdentifier;

  int cityId;

  int? departmentId;

  int wardId;

  String title;

  String description;

  String issueCategory;

  _ifqynyy2.SeverityLevel reportedSeverity;

  _ifqynyy2.SeverityLevel? verifiedSeverity;

  _ifqynyy2.SeverityLevel? aiSuggestedSeverity;

  String? aiSuggestedDepartmentCode;

  String? aiSuggestedCategory;

  double? aiConfidence;

  String? aiSummary;

  String? aiTagsJson;

  String? aiSuggestedAction;

  String? aiModelMetadata;

  DateTime? aiAnalyzedAt;

  bool needsManualReview;

  String? manualReviewReason;

  double latitude;

  double longitude;

  String? address;

  _is7l8yh9.ComplaintStatus status;

  int priorityScore;

  int severityBaseScore;

  int independentReportCount;

  int publicImpactScore;

  int waitingTimeScore;

  int? assignedOfficerId;

  int? duplicateGroupId;

  bool isCanonicalReport;

  _ifa2f6cd.EscalationLevel escalationLevel;

  DateTime? lastEscalatedAt;

  DateTime? slaResponseDueAt;

  DateTime? slaResolutionDueAt;

  DateTime submittedAt;

  DateTime updatedAt;

  DateTime? acceptedAt;

  DateTime? scheduledAt;

  DateTime? inProgressAt;

  DateTime? resolvedAt;

  String? resolutionNotes;

  String? rejectionReason;

  String? reassignmentReason;

  /// Returns a shallow copy of this [Complaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Complaint copyWith({
    int? id,
    String? trackingCode,
    String? clientRequestId,
    String? reporterUserIdentifier,
    int? cityId,
    int? departmentId,
    int? wardId,
    String? title,
    String? description,
    String? issueCategory,
    _ifqynyy2.SeverityLevel? reportedSeverity,
    _ifqynyy2.SeverityLevel? verifiedSeverity,
    _ifqynyy2.SeverityLevel? aiSuggestedSeverity,
    String? aiSuggestedDepartmentCode,
    String? aiSuggestedCategory,
    double? aiConfidence,
    String? aiSummary,
    String? aiTagsJson,
    String? aiSuggestedAction,
    String? aiModelMetadata,
    DateTime? aiAnalyzedAt = const _isc.$UndefinedDateTime(),
    bool? needsManualReview,
    String? manualReviewReason,
    double? latitude,
    double? longitude,
    String? address,
    _is7l8yh9.ComplaintStatus? status,
    int? priorityScore,
    int? severityBaseScore,
    int? independentReportCount,
    int? publicImpactScore,
    int? waitingTimeScore,
    int? assignedOfficerId,
    int? duplicateGroupId,
    bool? isCanonicalReport,
    _ifa2f6cd.EscalationLevel? escalationLevel,
    DateTime? lastEscalatedAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResponseDueAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _isc.$UndefinedDateTime(),
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? scheduledAt = const _isc.$UndefinedDateTime(),
    DateTime? inProgressAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    String? resolutionNotes,
    String? rejectionReason,
    String? reassignmentReason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Complaint',
      if (id != null) 'id': id,
      'trackingCode': trackingCode,
      if (clientRequestId != null) 'clientRequestId': clientRequestId,
      'reporterUserIdentifier': reporterUserIdentifier,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'title': title,
      'description': description,
      'issueCategory': issueCategory,
      'reportedSeverity': reportedSeverity.toJson(),
      if (verifiedSeverity != null)
        'verifiedSeverity': verifiedSeverity?.toJson(),
      if (aiSuggestedSeverity != null)
        'aiSuggestedSeverity': aiSuggestedSeverity?.toJson(),
      if (aiSuggestedDepartmentCode != null)
        'aiSuggestedDepartmentCode': aiSuggestedDepartmentCode,
      if (aiSuggestedCategory != null)
        'aiSuggestedCategory': aiSuggestedCategory,
      if (aiConfidence != null) 'aiConfidence': aiConfidence,
      if (aiSummary != null) 'aiSummary': aiSummary,
      if (aiTagsJson != null) 'aiTagsJson': aiTagsJson,
      if (aiSuggestedAction != null) 'aiSuggestedAction': aiSuggestedAction,
      if (aiModelMetadata != null) 'aiModelMetadata': aiModelMetadata,
      if (aiAnalyzedAt != null) 'aiAnalyzedAt': aiAnalyzedAt?.toJson(),
      'needsManualReview': needsManualReview,
      if (manualReviewReason != null) 'manualReviewReason': manualReviewReason,
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      'status': status.toJson(),
      'priorityScore': priorityScore,
      'severityBaseScore': severityBaseScore,
      'independentReportCount': independentReportCount,
      'publicImpactScore': publicImpactScore,
      'waitingTimeScore': waitingTimeScore,
      if (assignedOfficerId != null) 'assignedOfficerId': assignedOfficerId,
      if (duplicateGroupId != null) 'duplicateGroupId': duplicateGroupId,
      'isCanonicalReport': isCanonicalReport,
      'escalationLevel': escalationLevel.toJson(),
      if (lastEscalatedAt != null) 'lastEscalatedAt': lastEscalatedAt?.toJson(),
      if (slaResponseDueAt != null)
        'slaResponseDueAt': slaResponseDueAt?.toJson(),
      if (slaResolutionDueAt != null)
        'slaResolutionDueAt': slaResolutionDueAt?.toJson(),
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      if (inProgressAt != null) 'inProgressAt': inProgressAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (reassignmentReason != null) 'reassignmentReason': reassignmentReason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Complaint',
      if (id != null) 'id': id,
      'trackingCode': trackingCode,
      if (clientRequestId != null) 'clientRequestId': clientRequestId,
      'reporterUserIdentifier': reporterUserIdentifier,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'title': title,
      'description': description,
      'issueCategory': issueCategory,
      'reportedSeverity': reportedSeverity.toJson(),
      if (verifiedSeverity != null)
        'verifiedSeverity': verifiedSeverity?.toJson(),
      if (aiSuggestedSeverity != null)
        'aiSuggestedSeverity': aiSuggestedSeverity?.toJson(),
      if (aiSuggestedDepartmentCode != null)
        'aiSuggestedDepartmentCode': aiSuggestedDepartmentCode,
      if (aiSuggestedCategory != null)
        'aiSuggestedCategory': aiSuggestedCategory,
      if (aiConfidence != null) 'aiConfidence': aiConfidence,
      if (aiSummary != null) 'aiSummary': aiSummary,
      if (aiTagsJson != null) 'aiTagsJson': aiTagsJson,
      if (aiSuggestedAction != null) 'aiSuggestedAction': aiSuggestedAction,
      if (aiModelMetadata != null) 'aiModelMetadata': aiModelMetadata,
      if (aiAnalyzedAt != null) 'aiAnalyzedAt': aiAnalyzedAt?.toJson(),
      'needsManualReview': needsManualReview,
      if (manualReviewReason != null) 'manualReviewReason': manualReviewReason,
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      'status': status.toJson(),
      'priorityScore': priorityScore,
      'severityBaseScore': severityBaseScore,
      'independentReportCount': independentReportCount,
      'publicImpactScore': publicImpactScore,
      'waitingTimeScore': waitingTimeScore,
      if (assignedOfficerId != null) 'assignedOfficerId': assignedOfficerId,
      if (duplicateGroupId != null) 'duplicateGroupId': duplicateGroupId,
      'isCanonicalReport': isCanonicalReport,
      'escalationLevel': escalationLevel.toJson(),
      if (lastEscalatedAt != null) 'lastEscalatedAt': lastEscalatedAt?.toJson(),
      if (slaResponseDueAt != null)
        'slaResponseDueAt': slaResponseDueAt?.toJson(),
      if (slaResolutionDueAt != null)
        'slaResolutionDueAt': slaResolutionDueAt?.toJson(),
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      if (inProgressAt != null) 'inProgressAt': inProgressAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (resolutionNotes != null) 'resolutionNotes': resolutionNotes,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (reassignmentReason != null) 'reassignmentReason': reassignmentReason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComplaintImpl extends Complaint {
  _ComplaintImpl({
    int? id,
    required String trackingCode,
    String? clientRequestId,
    required String reporterUserIdentifier,
    required int cityId,
    int? departmentId,
    required int wardId,
    required String title,
    required String description,
    required String issueCategory,
    required _ifqynyy2.SeverityLevel reportedSeverity,
    _ifqynyy2.SeverityLevel? verifiedSeverity,
    _ifqynyy2.SeverityLevel? aiSuggestedSeverity,
    String? aiSuggestedDepartmentCode,
    String? aiSuggestedCategory,
    double? aiConfidence,
    String? aiSummary,
    String? aiTagsJson,
    String? aiSuggestedAction,
    String? aiModelMetadata,
    DateTime? aiAnalyzedAt,
    bool? needsManualReview,
    String? manualReviewReason,
    required double latitude,
    required double longitude,
    String? address,
    _is7l8yh9.ComplaintStatus? status,
    int? priorityScore,
    int? severityBaseScore,
    int? independentReportCount,
    int? publicImpactScore,
    int? waitingTimeScore,
    int? assignedOfficerId,
    int? duplicateGroupId,
    bool? isCanonicalReport,
    _ifa2f6cd.EscalationLevel? escalationLevel,
    DateTime? lastEscalatedAt,
    DateTime? slaResponseDueAt,
    DateTime? slaResolutionDueAt,
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt,
    DateTime? scheduledAt,
    DateTime? inProgressAt,
    DateTime? resolvedAt,
    String? resolutionNotes,
    String? rejectionReason,
    String? reassignmentReason,
  }) : super._(
         id: id,
         trackingCode: trackingCode,
         clientRequestId: clientRequestId,
         reporterUserIdentifier: reporterUserIdentifier,
         cityId: cityId,
         departmentId: departmentId,
         wardId: wardId,
         title: title,
         description: description,
         issueCategory: issueCategory,
         reportedSeverity: reportedSeverity,
         verifiedSeverity: verifiedSeverity,
         aiSuggestedSeverity: aiSuggestedSeverity,
         aiSuggestedDepartmentCode: aiSuggestedDepartmentCode,
         aiSuggestedCategory: aiSuggestedCategory,
         aiConfidence: aiConfidence,
         aiSummary: aiSummary,
         aiTagsJson: aiTagsJson,
         aiSuggestedAction: aiSuggestedAction,
         aiModelMetadata: aiModelMetadata,
         aiAnalyzedAt: aiAnalyzedAt,
         needsManualReview: needsManualReview,
         manualReviewReason: manualReviewReason,
         latitude: latitude,
         longitude: longitude,
         address: address,
         status: status,
         priorityScore: priorityScore,
         severityBaseScore: severityBaseScore,
         independentReportCount: independentReportCount,
         publicImpactScore: publicImpactScore,
         waitingTimeScore: waitingTimeScore,
         assignedOfficerId: assignedOfficerId,
         duplicateGroupId: duplicateGroupId,
         isCanonicalReport: isCanonicalReport,
         escalationLevel: escalationLevel,
         lastEscalatedAt: lastEscalatedAt,
         slaResponseDueAt: slaResponseDueAt,
         slaResolutionDueAt: slaResolutionDueAt,
         submittedAt: submittedAt,
         updatedAt: updatedAt,
         acceptedAt: acceptedAt,
         scheduledAt: scheduledAt,
         inProgressAt: inProgressAt,
         resolvedAt: resolvedAt,
         resolutionNotes: resolutionNotes,
         rejectionReason: rejectionReason,
         reassignmentReason: reassignmentReason,
       );

  /// Returns a shallow copy of this [Complaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Complaint copyWith({
    Object? id = _Undefined,
    String? trackingCode,
    Object? clientRequestId = _Undefined,
    String? reporterUserIdentifier,
    int? cityId,
    Object? departmentId = _Undefined,
    int? wardId,
    String? title,
    String? description,
    String? issueCategory,
    _ifqynyy2.SeverityLevel? reportedSeverity,
    Object? verifiedSeverity = _Undefined,
    Object? aiSuggestedSeverity = _Undefined,
    Object? aiSuggestedDepartmentCode = _Undefined,
    Object? aiSuggestedCategory = _Undefined,
    Object? aiConfidence = _Undefined,
    Object? aiSummary = _Undefined,
    Object? aiTagsJson = _Undefined,
    Object? aiSuggestedAction = _Undefined,
    Object? aiModelMetadata = _Undefined,
    DateTime? aiAnalyzedAt = const _isc.$UndefinedDateTime(),
    bool? needsManualReview,
    Object? manualReviewReason = _Undefined,
    double? latitude,
    double? longitude,
    Object? address = _Undefined,
    _is7l8yh9.ComplaintStatus? status,
    int? priorityScore,
    int? severityBaseScore,
    int? independentReportCount,
    int? publicImpactScore,
    int? waitingTimeScore,
    Object? assignedOfficerId = _Undefined,
    Object? duplicateGroupId = _Undefined,
    bool? isCanonicalReport,
    _ifa2f6cd.EscalationLevel? escalationLevel,
    DateTime? lastEscalatedAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResponseDueAt = const _isc.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _isc.$UndefinedDateTime(),
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? scheduledAt = const _isc.$UndefinedDateTime(),
    DateTime? inProgressAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    Object? resolutionNotes = _Undefined,
    Object? rejectionReason = _Undefined,
    Object? reassignmentReason = _Undefined,
  }) {
    return Complaint(
      id: id is int? ? id : this.id,
      trackingCode: trackingCode ?? this.trackingCode,
      clientRequestId: clientRequestId is String?
          ? clientRequestId
          : this.clientRequestId,
      reporterUserIdentifier:
          reporterUserIdentifier ?? this.reporterUserIdentifier,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      wardId: wardId ?? this.wardId,
      title: title ?? this.title,
      description: description ?? this.description,
      issueCategory: issueCategory ?? this.issueCategory,
      reportedSeverity: reportedSeverity ?? this.reportedSeverity,
      verifiedSeverity: verifiedSeverity is _ifqynyy2.SeverityLevel?
          ? verifiedSeverity
          : this.verifiedSeverity,
      aiSuggestedSeverity: aiSuggestedSeverity is _ifqynyy2.SeverityLevel?
          ? aiSuggestedSeverity
          : this.aiSuggestedSeverity,
      aiSuggestedDepartmentCode: aiSuggestedDepartmentCode is String?
          ? aiSuggestedDepartmentCode
          : this.aiSuggestedDepartmentCode,
      aiSuggestedCategory: aiSuggestedCategory is String?
          ? aiSuggestedCategory
          : this.aiSuggestedCategory,
      aiConfidence: aiConfidence is double? ? aiConfidence : this.aiConfidence,
      aiSummary: aiSummary is String? ? aiSummary : this.aiSummary,
      aiTagsJson: aiTagsJson is String? ? aiTagsJson : this.aiTagsJson,
      aiSuggestedAction: aiSuggestedAction is String?
          ? aiSuggestedAction
          : this.aiSuggestedAction,
      aiModelMetadata: aiModelMetadata is String?
          ? aiModelMetadata
          : this.aiModelMetadata,
      aiAnalyzedAt: aiAnalyzedAt is _isc.UndefinedSentinel
          ? this.aiAnalyzedAt
          : aiAnalyzedAt,
      needsManualReview: needsManualReview ?? this.needsManualReview,
      manualReviewReason: manualReviewReason is String?
          ? manualReviewReason
          : this.manualReviewReason,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address is String? ? address : this.address,
      status: status ?? this.status,
      priorityScore: priorityScore ?? this.priorityScore,
      severityBaseScore: severityBaseScore ?? this.severityBaseScore,
      independentReportCount:
          independentReportCount ?? this.independentReportCount,
      publicImpactScore: publicImpactScore ?? this.publicImpactScore,
      waitingTimeScore: waitingTimeScore ?? this.waitingTimeScore,
      assignedOfficerId: assignedOfficerId is int?
          ? assignedOfficerId
          : this.assignedOfficerId,
      duplicateGroupId: duplicateGroupId is int?
          ? duplicateGroupId
          : this.duplicateGroupId,
      isCanonicalReport: isCanonicalReport ?? this.isCanonicalReport,
      escalationLevel: escalationLevel ?? this.escalationLevel,
      lastEscalatedAt: lastEscalatedAt is _isc.UndefinedSentinel
          ? this.lastEscalatedAt
          : lastEscalatedAt,
      slaResponseDueAt: slaResponseDueAt is _isc.UndefinedSentinel
          ? this.slaResponseDueAt
          : slaResponseDueAt,
      slaResolutionDueAt: slaResolutionDueAt is _isc.UndefinedSentinel
          ? this.slaResolutionDueAt
          : slaResolutionDueAt,
      submittedAt: submittedAt ?? this.submittedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      acceptedAt: acceptedAt is _isc.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      scheduledAt: scheduledAt is _isc.UndefinedSentinel
          ? this.scheduledAt
          : scheduledAt,
      inProgressAt: inProgressAt is _isc.UndefinedSentinel
          ? this.inProgressAt
          : inProgressAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      resolutionNotes: resolutionNotes is String?
          ? resolutionNotes
          : this.resolutionNotes,
      rejectionReason: rejectionReason is String?
          ? rejectionReason
          : this.rejectionReason,
      reassignmentReason: reassignmentReason is String?
          ? reassignmentReason
          : this.reassignmentReason,
    );
  }
}
