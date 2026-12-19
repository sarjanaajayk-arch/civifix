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
import '../severity_level.dart' as _i32jr0v4;

abstract class CreateComplaintRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreateComplaintRequest._({
    this.clientRequestId,
    required this.cityId,
    required this.wardId,
    this.departmentId,
    required this.title,
    required this.description,
    required this.issueCategory,
    required this.reportedSeverity,
    required this.latitude,
    required this.longitude,
    this.address,
    this.publicImpactScore,
  });

  factory CreateComplaintRequest({
    String? clientRequestId,
    required int cityId,
    required int wardId,
    int? departmentId,
    required String title,
    required String description,
    required String issueCategory,
    required _i32jr0v4.SeverityLevel reportedSeverity,
    required double latitude,
    required double longitude,
    String? address,
    int? publicImpactScore,
  }) = _CreateComplaintRequestImpl;

  factory CreateComplaintRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CreateComplaintRequest(
      clientRequestId: jsonSerialization['clientRequestId'] as String?,
      cityId: jsonSerialization['cityId'] as int,
      wardId: jsonSerialization['wardId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      issueCategory: jsonSerialization['issueCategory'] as String,
      reportedSeverity: _i32jr0v4.SeverityLevel.fromJson(
        (jsonSerialization['reportedSeverity'] as String),
      ),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      address: jsonSerialization['address'] as String?,
      publicImpactScore: jsonSerialization['publicImpactScore'] as int?,
    );
  }

  String? clientRequestId;

  int cityId;

  int wardId;

  int? departmentId;

  String title;

  String description;

  String issueCategory;

  _i32jr0v4.SeverityLevel reportedSeverity;

  double latitude;

  double longitude;

  String? address;

  int? publicImpactScore;

  /// Returns a shallow copy of this [CreateComplaintRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreateComplaintRequest copyWith({
    String? clientRequestId,
    int? cityId,
    int? wardId,
    int? departmentId,
    String? title,
    String? description,
    String? issueCategory,
    _i32jr0v4.SeverityLevel? reportedSeverity,
    double? latitude,
    double? longitude,
    String? address,
    int? publicImpactScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateComplaintRequest',
      if (clientRequestId != null) 'clientRequestId': clientRequestId,
      'cityId': cityId,
      'wardId': wardId,
      if (departmentId != null) 'departmentId': departmentId,
      'title': title,
      'description': description,
      'issueCategory': issueCategory,
      'reportedSeverity': reportedSeverity.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      if (publicImpactScore != null) 'publicImpactScore': publicImpactScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateComplaintRequest',
      if (clientRequestId != null) 'clientRequestId': clientRequestId,
      'cityId': cityId,
      'wardId': wardId,
      if (departmentId != null) 'departmentId': departmentId,
      'title': title,
      'description': description,
      'issueCategory': issueCategory,
      'reportedSeverity': reportedSeverity.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      if (address != null) 'address': address,
      if (publicImpactScore != null) 'publicImpactScore': publicImpactScore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreateComplaintRequestImpl extends CreateComplaintRequest {
  _CreateComplaintRequestImpl({
    String? clientRequestId,
    required int cityId,
    required int wardId,
    int? departmentId,
    required String title,
    required String description,
    required String issueCategory,
    required _i32jr0v4.SeverityLevel reportedSeverity,
    required double latitude,
    required double longitude,
    String? address,
    int? publicImpactScore,
  }) : super._(
         clientRequestId: clientRequestId,
         cityId: cityId,
         wardId: wardId,
         departmentId: departmentId,
         title: title,
         description: description,
         issueCategory: issueCategory,
         reportedSeverity: reportedSeverity,
         latitude: latitude,
         longitude: longitude,
         address: address,
         publicImpactScore: publicImpactScore,
       );

  /// Returns a shallow copy of this [CreateComplaintRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreateComplaintRequest copyWith({
    Object? clientRequestId = _Undefined,
    int? cityId,
    int? wardId,
    Object? departmentId = _Undefined,
    String? title,
    String? description,
    String? issueCategory,
    _i32jr0v4.SeverityLevel? reportedSeverity,
    double? latitude,
    double? longitude,
    Object? address = _Undefined,
    Object? publicImpactScore = _Undefined,
  }) {
    return CreateComplaintRequest(
      clientRequestId: clientRequestId is String?
          ? clientRequestId
          : this.clientRequestId,
      cityId: cityId ?? this.cityId,
      wardId: wardId ?? this.wardId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      title: title ?? this.title,
      description: description ?? this.description,
      issueCategory: issueCategory ?? this.issueCategory,
      reportedSeverity: reportedSeverity ?? this.reportedSeverity,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address is String? ? address : this.address,
      publicImpactScore: publicImpactScore is int?
          ? publicImpactScore
          : this.publicImpactScore,
    );
  }
}
