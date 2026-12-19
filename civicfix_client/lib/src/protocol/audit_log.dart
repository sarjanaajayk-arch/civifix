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

abstract class AuditLog
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditLog._({
    this.id,
    required this.actorUserIdentifier,
    required this.action,
    required this.entityType,
    required this.entityId,
    this.cityId,
    this.departmentId,
    this.detailsJson,
    this.reason,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AuditLog({
    int? id,
    required String actorUserIdentifier,
    required String action,
    required String entityType,
    required String entityId,
    int? cityId,
    int? departmentId,
    String? detailsJson,
    String? reason,
    DateTime? createdAt,
  }) = _AuditLogImpl;

  factory AuditLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLog(
      id: jsonSerialization['id'] as int?,
      actorUserIdentifier: jsonSerialization['actorUserIdentifier'] as String,
      action: jsonSerialization['action'] as String,
      entityType: jsonSerialization['entityType'] as String,
      entityId: jsonSerialization['entityId'] as String,
      cityId: jsonSerialization['cityId'] as int?,
      departmentId: jsonSerialization['departmentId'] as int?,
      detailsJson: jsonSerialization['detailsJson'] as String?,
      reason: jsonSerialization['reason'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String actorUserIdentifier;

  String action;

  String entityType;

  String entityId;

  int? cityId;

  int? departmentId;

  String? detailsJson;

  String? reason;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditLog copyWith({
    int? id,
    String? actorUserIdentifier,
    String? action,
    String? entityType,
    String? entityId,
    int? cityId,
    int? departmentId,
    String? detailsJson,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      'actorUserIdentifier': actorUserIdentifier,
      'action': action,
      'entityType': entityType,
      'entityId': entityId,
      if (cityId != null) 'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      if (detailsJson != null) 'detailsJson': detailsJson,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLog',
      if (id != null) 'id': id,
      'actorUserIdentifier': actorUserIdentifier,
      'action': action,
      'entityType': entityType,
      'entityId': entityId,
      if (cityId != null) 'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      if (detailsJson != null) 'detailsJson': detailsJson,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditLogImpl extends AuditLog {
  _AuditLogImpl({
    int? id,
    required String actorUserIdentifier,
    required String action,
    required String entityType,
    required String entityId,
    int? cityId,
    int? departmentId,
    String? detailsJson,
    String? reason,
    DateTime? createdAt,
  }) : super._(
         id: id,
         actorUserIdentifier: actorUserIdentifier,
         action: action,
         entityType: entityType,
         entityId: entityId,
         cityId: cityId,
         departmentId: departmentId,
         detailsJson: detailsJson,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLog]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditLog copyWith({
    Object? id = _Undefined,
    String? actorUserIdentifier,
    String? action,
    String? entityType,
    String? entityId,
    Object? cityId = _Undefined,
    Object? departmentId = _Undefined,
    Object? detailsJson = _Undefined,
    Object? reason = _Undefined,
    DateTime? createdAt,
  }) {
    return AuditLog(
      id: id is int? ? id : this.id,
      actorUserIdentifier: actorUserIdentifier ?? this.actorUserIdentifier,
      action: action ?? this.action,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      cityId: cityId is int? ? cityId : this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      detailsJson: detailsJson is String? ? detailsJson : this.detailsJson,
      reason: reason is String? ? reason : this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
