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
import 'severity_level.dart' as _ifqynyy2;

abstract class SlaPolicy
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SlaPolicy._({
    this.id,
    required this.cityId,
    this.departmentId,
    required this.severity,
    required this.responseTargetMinutes,
    required this.resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : warningThresholdPercent = warningThresholdPercent ?? 75,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory SlaPolicy({
    int? id,
    required int cityId,
    int? departmentId,
    required _ifqynyy2.SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SlaPolicyImpl;

  factory SlaPolicy.fromJson(Map<String, dynamic> jsonSerialization) {
    return SlaPolicy(
      id: jsonSerialization['id'] as int?,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int?,
      severity: _ifqynyy2.SeverityLevel.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      responseTargetMinutes: jsonSerialization['responseTargetMinutes'] as int,
      resolutionTargetMinutes:
          jsonSerialization['resolutionTargetMinutes'] as int,
      warningThresholdPercent:
          jsonSerialization['warningThresholdPercent'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int cityId;

  int? departmentId;

  _ifqynyy2.SeverityLevel severity;

  int responseTargetMinutes;

  int resolutionTargetMinutes;

  int warningThresholdPercent;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SlaPolicy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SlaPolicy copyWith({
    int? id,
    int? cityId,
    int? departmentId,
    _ifqynyy2.SeverityLevel? severity,
    int? responseTargetMinutes,
    int? resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SlaPolicy',
      if (id != null) 'id': id,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'severity': severity.toJson(),
      'responseTargetMinutes': responseTargetMinutes,
      'resolutionTargetMinutes': resolutionTargetMinutes,
      'warningThresholdPercent': warningThresholdPercent,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SlaPolicy',
      if (id != null) 'id': id,
      'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      'severity': severity.toJson(),
      'responseTargetMinutes': responseTargetMinutes,
      'resolutionTargetMinutes': resolutionTargetMinutes,
      'warningThresholdPercent': warningThresholdPercent,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SlaPolicyImpl extends SlaPolicy {
  _SlaPolicyImpl({
    int? id,
    required int cityId,
    int? departmentId,
    required _ifqynyy2.SeverityLevel severity,
    required int responseTargetMinutes,
    required int resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         cityId: cityId,
         departmentId: departmentId,
         severity: severity,
         responseTargetMinutes: responseTargetMinutes,
         resolutionTargetMinutes: resolutionTargetMinutes,
         warningThresholdPercent: warningThresholdPercent,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SlaPolicy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SlaPolicy copyWith({
    Object? id = _Undefined,
    int? cityId,
    Object? departmentId = _Undefined,
    _ifqynyy2.SeverityLevel? severity,
    int? responseTargetMinutes,
    int? resolutionTargetMinutes,
    int? warningThresholdPercent,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SlaPolicy(
      id: id is int? ? id : this.id,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      severity: severity ?? this.severity,
      responseTargetMinutes:
          responseTargetMinutes ?? this.responseTargetMinutes,
      resolutionTargetMinutes:
          resolutionTargetMinutes ?? this.resolutionTargetMinutes,
      warningThresholdPercent:
          warningThresholdPercent ?? this.warningThresholdPercent,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
