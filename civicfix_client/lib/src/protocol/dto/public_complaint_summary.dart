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
import '../complaint_status.dart' as _ide3523z;
import '../severity_level.dart' as _i32jr0v4;

abstract class PublicComplaintSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicComplaintSummary._({
    required this.id,
    required this.trackingCode,
    required this.cityId,
    this.departmentId,
    required this.wardId,
    required this.title,
    required this.issueCategory,
    required this.effectiveSeverity,
    required this.status,
    required this.priorityScore,
    required this.independentReportCount,
    required this.latitude,
    required this.longitude,
    this.address,
    required this.submittedAt,
    required this.updatedAt,
    this.resolvedAt,
  });

  factory PublicComplaintSummary({
    required int id,
    required String trackingCode,
    required int cityId,
    int? departmentId,
    required int wardId,
    required String title,
    required String issueCategory,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required _ide3523z.ComplaintStatus status,
    required int priorityScore,
    required int independentReportCount,
    required double latitude,
    required double longitude,
    String? address,
    required DateTime submittedAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) = _PublicComplaintSummaryImpl;

  factory PublicComplaintSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PublicComplaintSummary(
      id: jsonSerialization['id'] as int,
      trackingCode: jsonSerialization['trackingCode'] as String,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      wardId: jsonSerialization['wardId'] as int,
      title: jsonSerialization['title'] as String,
      issueCategory: jsonSerialization['issueCategory'] as String,
      effectiveSeverity: _i32jr0v4.SeverityLevel.fromJson(
        (jsonSerialization['effectiveSeverity'] as String),
      ),
      status: _ide3523z.ComplaintStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      priorityScore: jsonSerialization['priorityScore'] as int,
      independentReportCount:
          jsonSerialization['independentReportCount'] as int,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      address: jsonSerialization['address'] as String?,
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  int id;

  String trackingCode;

  int cityId;

  int? departmentId;

  int wardId;

  String title;

  String issueCategory;

  _i32jr0v4.SeverityLevel effectiveSeverity;

  _ide3523z.ComplaintStatus status;

  int priorityScore;

  int independentReportCount;

  double latitude;

  double longitude;

  String? address;

  DateTime submittedAt;

  DateTime updatedAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [PublicComplaintSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicComplaintSummary copyWith({
    int? id,
    String? trackingCode,
    int? cityId,
    int? departmentId,
    int? wardId,
    String? title,
    String? issueCategory,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    _ide3523z.ComplaintStatus? status,
    int? priorityScore,
    int? independentReportCount,
    double? latitude,
    double? longitude,
    String? address,
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicComplaintSummary',
      'id': id,
      'trackingCode': trackingCode,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'title': title,
      'issueCategory': issueCategory,
      'effectiveSeverity': effectiveSeverity.toJson(),
      'status': status.toJson(),
      'priorityScore': priorityScore,
      'independentReportCount': independentReportCount,
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicComplaintSummary',
      'id': id,
      'trackingCode': trackingCode,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'wardId': wardId,
      'title': title,
      'issueCategory': issueCategory,
      'effectiveSeverity': effectiveSeverity.toJson(),
      'status': status.toJson(),
      'priorityScore': priorityScore,
      'independentReportCount': independentReportCount,
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      'submittedAt': submittedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PublicComplaintSummaryImpl extends PublicComplaintSummary {
  _PublicComplaintSummaryImpl({
    required int id,
    required String trackingCode,
    required int cityId,
    int? departmentId,
    required int wardId,
    required String title,
    required String issueCategory,
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required _ide3523z.ComplaintStatus status,
    required int priorityScore,
    required int independentReportCount,
    required double latitude,
    required double longitude,
    String? address,
    required DateTime submittedAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         trackingCode: trackingCode,
         cityId: cityId,
         departmentId: departmentId,
         wardId: wardId,
         title: title,
         issueCategory: issueCategory,
         effectiveSeverity: effectiveSeverity,
         status: status,
         priorityScore: priorityScore,
         independentReportCount: independentReportCount,
         latitude: latitude,
         longitude: longitude,
         address: address,
         submittedAt: submittedAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [PublicComplaintSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicComplaintSummary copyWith({
    int? id,
    String? trackingCode,
    int? cityId,
    Object? departmentId = _Undefined,
    int? wardId,
    String? title,
    String? issueCategory,
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    _ide3523z.ComplaintStatus? status,
    int? priorityScore,
    int? independentReportCount,
    double? latitude,
    double? longitude,
    Object? address = _Undefined,
    DateTime? submittedAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return PublicComplaintSummary(
      id: id ?? this.id,
      trackingCode: trackingCode ?? this.trackingCode,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      wardId: wardId ?? this.wardId,
      title: title ?? this.title,
      issueCategory: issueCategory ?? this.issueCategory,
      effectiveSeverity: effectiveSeverity ?? this.effectiveSeverity,
      status: status ?? this.status,
      priorityScore: priorityScore ?? this.priorityScore,
      independentReportCount:
          independentReportCount ?? this.independentReportCount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address is String? ? address : this.address,
      submittedAt: submittedAt ?? this.submittedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
