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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'complaint_status.dart' as _is7l8yh9;
import 'escalation_level.dart' as _ifa2f6cd;
import 'severity_level.dart' as _ifqynyy2;

abstract class Complaint
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['aiAnalyzedAt'],
            ),
      needsManualReview: jsonSerialization['needsManualReview'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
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
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isCanonicalReport'],
            ),
      escalationLevel: jsonSerialization['escalationLevel'] == null
          ? null
          : _ifa2f6cd.EscalationLevel.fromJson(
              (jsonSerialization['escalationLevel'] as String),
            ),
      lastEscalatedAt: jsonSerialization['lastEscalatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastEscalatedAt'],
            ),
      slaResponseDueAt: jsonSerialization['slaResponseDueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResponseDueAt'],
            ),
      slaResolutionDueAt: jsonSerialization['slaResolutionDueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['slaResolutionDueAt'],
            ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      scheduledAt: jsonSerialization['scheduledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledAt'],
            ),
      inProgressAt: jsonSerialization['inProgressAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['inProgressAt'],
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      resolutionNotes: jsonSerialization['resolutionNotes'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
      reassignmentReason: jsonSerialization['reassignmentReason'] as String?,
    );
  }

  static final t = ComplaintTable();

  static const db = ComplaintRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Complaint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? aiAnalyzedAt = const _is.$UndefinedDateTime(),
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
    DateTime? lastEscalatedAt = const _is.$UndefinedDateTime(),
    DateTime? slaResponseDueAt = const _is.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _is.$UndefinedDateTime(),
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? scheduledAt = const _is.$UndefinedDateTime(),
    DateTime? inProgressAt = const _is.$UndefinedDateTime(),
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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

  static ComplaintInclude include() {
    return ComplaintInclude._();
  }

  static ComplaintIncludeList includeList({
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    ComplaintInclude? include,
  }) {
    return ComplaintIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? aiAnalyzedAt = const _is.$UndefinedDateTime(),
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
    DateTime? lastEscalatedAt = const _is.$UndefinedDateTime(),
    DateTime? slaResponseDueAt = const _is.$UndefinedDateTime(),
    DateTime? slaResolutionDueAt = const _is.$UndefinedDateTime(),
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    DateTime? scheduledAt = const _is.$UndefinedDateTime(),
    DateTime? inProgressAt = const _is.$UndefinedDateTime(),
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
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
      aiAnalyzedAt: aiAnalyzedAt is _is.UndefinedSentinel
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
      lastEscalatedAt: lastEscalatedAt is _is.UndefinedSentinel
          ? this.lastEscalatedAt
          : lastEscalatedAt,
      slaResponseDueAt: slaResponseDueAt is _is.UndefinedSentinel
          ? this.slaResponseDueAt
          : slaResponseDueAt,
      slaResolutionDueAt: slaResolutionDueAt is _is.UndefinedSentinel
          ? this.slaResolutionDueAt
          : slaResolutionDueAt,
      submittedAt: submittedAt ?? this.submittedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      scheduledAt: scheduledAt is _is.UndefinedSentinel
          ? this.scheduledAt
          : scheduledAt,
      inProgressAt: inProgressAt is _is.UndefinedSentinel
          ? this.inProgressAt
          : inProgressAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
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

class ComplaintUpdateTable extends _is.UpdateTable<ComplaintTable> {
  ComplaintUpdateTable(super.table);

  _is.ColumnValue<String, String> trackingCode(String value) => _is.ColumnValue(
    table.trackingCode,
    value,
  );

  _is.ColumnValue<String, String> clientRequestId(String? value) =>
      _is.ColumnValue(
        table.clientRequestId,
        value,
      );

  _is.ColumnValue<String, String> reporterUserIdentifier(String value) =>
      _is.ColumnValue(
        table.reporterUserIdentifier,
        value,
      );

  _is.ColumnValue<int, int> cityId(int value) => _is.ColumnValue(
    table.cityId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int? value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<int, int> wardId(int value) => _is.ColumnValue(
    table.wardId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> issueCategory(String value) =>
      _is.ColumnValue(
        table.issueCategory,
        value,
      );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel>
  reportedSeverity(_ifqynyy2.SeverityLevel value) => _is.ColumnValue(
    table.reportedSeverity,
    value,
  );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel>
  verifiedSeverity(_ifqynyy2.SeverityLevel? value) => _is.ColumnValue(
    table.verifiedSeverity,
    value,
  );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel>
  aiSuggestedSeverity(_ifqynyy2.SeverityLevel? value) => _is.ColumnValue(
    table.aiSuggestedSeverity,
    value,
  );

  _is.ColumnValue<String, String> aiSuggestedDepartmentCode(String? value) =>
      _is.ColumnValue(
        table.aiSuggestedDepartmentCode,
        value,
      );

  _is.ColumnValue<String, String> aiSuggestedCategory(String? value) =>
      _is.ColumnValue(
        table.aiSuggestedCategory,
        value,
      );

  _is.ColumnValue<double, double> aiConfidence(double? value) =>
      _is.ColumnValue(
        table.aiConfidence,
        value,
      );

  _is.ColumnValue<String, String> aiSummary(String? value) => _is.ColumnValue(
    table.aiSummary,
    value,
  );

  _is.ColumnValue<String, String> aiTagsJson(String? value) => _is.ColumnValue(
    table.aiTagsJson,
    value,
  );

  _is.ColumnValue<String, String> aiSuggestedAction(String? value) =>
      _is.ColumnValue(
        table.aiSuggestedAction,
        value,
      );

  _is.ColumnValue<String, String> aiModelMetadata(String? value) =>
      _is.ColumnValue(
        table.aiModelMetadata,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> aiAnalyzedAt(DateTime? value) =>
      _is.ColumnValue(
        table.aiAnalyzedAt,
        value,
      );

  _is.ColumnValue<bool, bool> needsManualReview(bool value) => _is.ColumnValue(
    table.needsManualReview,
    value,
  );

  _is.ColumnValue<String, String> manualReviewReason(String? value) =>
      _is.ColumnValue(
        table.manualReviewReason,
        value,
      );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<String, String> address(String? value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<_is7l8yh9.ComplaintStatus, _is7l8yh9.ComplaintStatus> status(
    _is7l8yh9.ComplaintStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> priorityScore(int value) => _is.ColumnValue(
    table.priorityScore,
    value,
  );

  _is.ColumnValue<int, int> severityBaseScore(int value) => _is.ColumnValue(
    table.severityBaseScore,
    value,
  );

  _is.ColumnValue<int, int> independentReportCount(int value) =>
      _is.ColumnValue(
        table.independentReportCount,
        value,
      );

  _is.ColumnValue<int, int> publicImpactScore(int value) => _is.ColumnValue(
    table.publicImpactScore,
    value,
  );

  _is.ColumnValue<int, int> waitingTimeScore(int value) => _is.ColumnValue(
    table.waitingTimeScore,
    value,
  );

  _is.ColumnValue<int, int> assignedOfficerId(int? value) => _is.ColumnValue(
    table.assignedOfficerId,
    value,
  );

  _is.ColumnValue<int, int> duplicateGroupId(int? value) => _is.ColumnValue(
    table.duplicateGroupId,
    value,
  );

  _is.ColumnValue<bool, bool> isCanonicalReport(bool value) => _is.ColumnValue(
    table.isCanonicalReport,
    value,
  );

  _is.ColumnValue<_ifa2f6cd.EscalationLevel, _ifa2f6cd.EscalationLevel>
  escalationLevel(_ifa2f6cd.EscalationLevel value) => _is.ColumnValue(
    table.escalationLevel,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lastEscalatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastEscalatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> slaResponseDueAt(DateTime? value) =>
      _is.ColumnValue(
        table.slaResponseDueAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> slaResolutionDueAt(DateTime? value) =>
      _is.ColumnValue(
        table.slaResolutionDueAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> scheduledAt(DateTime? value) =>
      _is.ColumnValue(
        table.scheduledAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> inProgressAt(DateTime? value) =>
      _is.ColumnValue(
        table.inProgressAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<String, String> resolutionNotes(String? value) =>
      _is.ColumnValue(
        table.resolutionNotes,
        value,
      );

  _is.ColumnValue<String, String> rejectionReason(String? value) =>
      _is.ColumnValue(
        table.rejectionReason,
        value,
      );

  _is.ColumnValue<String, String> reassignmentReason(String? value) =>
      _is.ColumnValue(
        table.reassignmentReason,
        value,
      );
}

class ComplaintTable extends _is.Table<int?> {
  ComplaintTable({super.tableRelation}) : super(tableName: 'complaint') {
    updateTable = ComplaintUpdateTable(this);
    trackingCode = _is.ColumnString(
      'trackingCode',
      this,
    );
    clientRequestId = _is.ColumnString(
      'clientRequestId',
      this,
    );
    reporterUserIdentifier = _is.ColumnString(
      'reporterUserIdentifier',
      this,
    );
    cityId = _is.ColumnInt(
      'cityId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    wardId = _is.ColumnInt(
      'wardId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    issueCategory = _is.ColumnString(
      'issueCategory',
      this,
    );
    reportedSeverity = _is.ColumnEnum(
      'reportedSeverity',
      this,
      _is.EnumSerialization.byName,
    );
    verifiedSeverity = _is.ColumnEnum(
      'verifiedSeverity',
      this,
      _is.EnumSerialization.byName,
    );
    aiSuggestedSeverity = _is.ColumnEnum(
      'aiSuggestedSeverity',
      this,
      _is.EnumSerialization.byName,
    );
    aiSuggestedDepartmentCode = _is.ColumnString(
      'aiSuggestedDepartmentCode',
      this,
    );
    aiSuggestedCategory = _is.ColumnString(
      'aiSuggestedCategory',
      this,
    );
    aiConfidence = _is.ColumnDouble(
      'aiConfidence',
      this,
    );
    aiSummary = _is.ColumnString(
      'aiSummary',
      this,
    );
    aiTagsJson = _is.ColumnString(
      'aiTagsJson',
      this,
    );
    aiSuggestedAction = _is.ColumnString(
      'aiSuggestedAction',
      this,
    );
    aiModelMetadata = _is.ColumnString(
      'aiModelMetadata',
      this,
    );
    aiAnalyzedAt = _is.ColumnDateTime(
      'aiAnalyzedAt',
      this,
    );
    needsManualReview = _is.ColumnBool(
      'needsManualReview',
      this,
      hasDefault: true,
    );
    manualReviewReason = _is.ColumnString(
      'manualReviewReason',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    priorityScore = _is.ColumnInt(
      'priorityScore',
      this,
      hasDefault: true,
    );
    severityBaseScore = _is.ColumnInt(
      'severityBaseScore',
      this,
      hasDefault: true,
    );
    independentReportCount = _is.ColumnInt(
      'independentReportCount',
      this,
      hasDefault: true,
    );
    publicImpactScore = _is.ColumnInt(
      'publicImpactScore',
      this,
      hasDefault: true,
    );
    waitingTimeScore = _is.ColumnInt(
      'waitingTimeScore',
      this,
      hasDefault: true,
    );
    assignedOfficerId = _is.ColumnInt(
      'assignedOfficerId',
      this,
    );
    duplicateGroupId = _is.ColumnInt(
      'duplicateGroupId',
      this,
    );
    isCanonicalReport = _is.ColumnBool(
      'isCanonicalReport',
      this,
      hasDefault: true,
    );
    escalationLevel = _is.ColumnEnum(
      'escalationLevel',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    lastEscalatedAt = _is.ColumnDateTime(
      'lastEscalatedAt',
      this,
    );
    slaResponseDueAt = _is.ColumnDateTime(
      'slaResponseDueAt',
      this,
    );
    slaResolutionDueAt = _is.ColumnDateTime(
      'slaResolutionDueAt',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
    scheduledAt = _is.ColumnDateTime(
      'scheduledAt',
      this,
    );
    inProgressAt = _is.ColumnDateTime(
      'inProgressAt',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    resolutionNotes = _is.ColumnString(
      'resolutionNotes',
      this,
    );
    rejectionReason = _is.ColumnString(
      'rejectionReason',
      this,
    );
    reassignmentReason = _is.ColumnString(
      'reassignmentReason',
      this,
    );
  }

  late final ComplaintUpdateTable updateTable;

  late final _is.ColumnString trackingCode;

  late final _is.ColumnString clientRequestId;

  late final _is.ColumnString reporterUserIdentifier;

  late final _is.ColumnInt cityId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnInt wardId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString issueCategory;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> reportedSeverity;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> verifiedSeverity;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> aiSuggestedSeverity;

  late final _is.ColumnString aiSuggestedDepartmentCode;

  late final _is.ColumnString aiSuggestedCategory;

  late final _is.ColumnDouble aiConfidence;

  late final _is.ColumnString aiSummary;

  late final _is.ColumnString aiTagsJson;

  late final _is.ColumnString aiSuggestedAction;

  late final _is.ColumnString aiModelMetadata;

  late final _is.ColumnDateTime aiAnalyzedAt;

  late final _is.ColumnBool needsManualReview;

  late final _is.ColumnString manualReviewReason;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString address;

  late final _is.ColumnEnum<_is7l8yh9.ComplaintStatus> status;

  late final _is.ColumnInt priorityScore;

  late final _is.ColumnInt severityBaseScore;

  late final _is.ColumnInt independentReportCount;

  late final _is.ColumnInt publicImpactScore;

  late final _is.ColumnInt waitingTimeScore;

  late final _is.ColumnInt assignedOfficerId;

  late final _is.ColumnInt duplicateGroupId;

  late final _is.ColumnBool isCanonicalReport;

  late final _is.ColumnEnum<_ifa2f6cd.EscalationLevel> escalationLevel;

  late final _is.ColumnDateTime lastEscalatedAt;

  late final _is.ColumnDateTime slaResponseDueAt;

  late final _is.ColumnDateTime slaResolutionDueAt;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime acceptedAt;

  late final _is.ColumnDateTime scheduledAt;

  late final _is.ColumnDateTime inProgressAt;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnString resolutionNotes;

  late final _is.ColumnString rejectionReason;

  late final _is.ColumnString reassignmentReason;

  @override
  List<_is.Column> get columns => [
    id,
    trackingCode,
    clientRequestId,
    reporterUserIdentifier,
    cityId,
    departmentId,
    wardId,
    title,
    description,
    issueCategory,
    reportedSeverity,
    verifiedSeverity,
    aiSuggestedSeverity,
    aiSuggestedDepartmentCode,
    aiSuggestedCategory,
    aiConfidence,
    aiSummary,
    aiTagsJson,
    aiSuggestedAction,
    aiModelMetadata,
    aiAnalyzedAt,
    needsManualReview,
    manualReviewReason,
    latitude,
    longitude,
    address,
    status,
    priorityScore,
    severityBaseScore,
    independentReportCount,
    publicImpactScore,
    waitingTimeScore,
    assignedOfficerId,
    duplicateGroupId,
    isCanonicalReport,
    escalationLevel,
    lastEscalatedAt,
    slaResponseDueAt,
    slaResolutionDueAt,
    submittedAt,
    updatedAt,
    acceptedAt,
    scheduledAt,
    inProgressAt,
    resolvedAt,
    resolutionNotes,
    rejectionReason,
    reassignmentReason,
  ];
}

class ComplaintInclude extends _is.IncludeObject {
  ComplaintInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Complaint.t;
}

class ComplaintIncludeList extends _is.IncludeList {
  ComplaintIncludeList._({
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Complaint.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Complaint.t;
}

class ComplaintRepository {
  const ComplaintRepository._();

  /// Returns a list of [Complaint]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Complaint>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Complaint>(
      where: where?.call(Complaint.t),
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Complaint]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Complaint.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Complaint>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Complaint>(
      where: where?.call(Complaint.t),
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Complaint] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Complaint?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    int? offset,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Complaint>(
      where: where?.call(Complaint.t),
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Complaint] by its [id] or null if no such row exists.
  Future<Complaint?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Complaint>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Complaint]s in the list and returns the inserted rows.
  ///
  /// The returned [Complaint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> insert(
    _is.DatabaseSession session,
    List<Complaint> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Complaint>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Complaint] and returns the inserted row.
  ///
  /// The returned [Complaint] will have its `id` field set.
  Future<Complaint> insertRow(
    _is.DatabaseSession session,
    Complaint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Complaint>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Complaint]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Complaint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> upsert(
    _is.DatabaseSession session,
    List<Complaint> rows, {
    required _is.ColumnSelections<ComplaintTable> conflictColumns,
    _is.ColumnSelections<ComplaintTable>? updateColumns,
    _is.WhereExpressionBuilder<ComplaintTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Complaint>(
      rows,
      conflictColumns: conflictColumns(Complaint.t),
      updateColumns: updateColumns?.call(Complaint.t),
      updateWhere: updateWhere?.call(Complaint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Complaint] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Complaint] will have its `id` field set.
  Future<Complaint?> upsertRow(
    _is.DatabaseSession session,
    Complaint row, {
    required _is.ColumnSelections<ComplaintTable> conflictColumns,
    _is.ColumnSelections<ComplaintTable>? updateColumns,
    _is.WhereExpressionBuilder<ComplaintTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Complaint>(
      row,
      conflictColumns: conflictColumns(Complaint.t),
      updateColumns: updateColumns?.call(Complaint.t),
      updateWhere: updateWhere?.call(Complaint.t),
      transaction: transaction,
    );
  }

  /// Updates all [Complaint]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> update(
    _is.DatabaseSession session,
    List<Complaint> rows, {
    _is.ColumnSelections<ComplaintTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Complaint>(
      rows,
      columns: columns?.call(Complaint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Complaint]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Complaint> updateRow(
    _is.DatabaseSession session,
    Complaint row, {
    _is.ColumnSelections<ComplaintTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Complaint>(
      row,
      columns: columns?.call(Complaint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Complaint] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Complaint?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ComplaintUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Complaint>(
      id,
      columnValues: columnValues(Complaint.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Complaint]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ComplaintUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ComplaintTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Complaint>(
      columnValues: columnValues(Complaint.t.updateTable),
      where: where(Complaint.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Complaint]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> delete(
    _is.DatabaseSession session,
    List<Complaint> rows, {
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Complaint>(
      rows,
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Complaint].
  Future<Complaint> deleteRow(
    _is.DatabaseSession session,
    Complaint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Complaint>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Complaint>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComplaintTable> where,
    _is.OrderByBuilder<ComplaintTable>? orderBy,
    _is.OrderByListBuilder<ComplaintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Complaint>(
      where: where(Complaint.t),
      orderBy: orderBy?.call(Complaint.t),
      orderByList: orderByList?.call(Complaint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ComplaintTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Complaint>(
      where: where?.call(Complaint.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Complaint] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ComplaintTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Complaint>(
      where: where(Complaint.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
