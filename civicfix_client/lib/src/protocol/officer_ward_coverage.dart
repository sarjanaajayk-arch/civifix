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

abstract class OfficerWardCoverage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OfficerWardCoverage._({
    this.id,
    required this.officerId,
    required this.wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) : isPrimary = isPrimary ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory OfficerWardCoverage({
    int? id,
    required int officerId,
    required int wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) = _OfficerWardCoverageImpl;

  factory OfficerWardCoverage.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfficerWardCoverage(
      id: jsonSerialization['id'] as int?,
      officerId: jsonSerialization['officerId'] as int,
      wardId: jsonSerialization['wardId'] as int,
      isPrimary: jsonSerialization['isPrimary'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPrimary']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int officerId;

  int wardId;

  bool isPrimary;

  DateTime createdAt;

  /// Returns a shallow copy of this [OfficerWardCoverage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OfficerWardCoverage copyWith({
    int? id,
    int? officerId,
    int? wardId,
    bool? isPrimary,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfficerWardCoverage',
      if (id != null) 'id': id,
      'officerId': officerId,
      'wardId': wardId,
      'isPrimary': isPrimary,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfficerWardCoverage',
      if (id != null) 'id': id,
      'officerId': officerId,
      'wardId': wardId,
      'isPrimary': isPrimary,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfficerWardCoverageImpl extends OfficerWardCoverage {
  _OfficerWardCoverageImpl({
    int? id,
    required int officerId,
    required int wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) : super._(
         id: id,
         officerId: officerId,
         wardId: wardId,
         isPrimary: isPrimary,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [OfficerWardCoverage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OfficerWardCoverage copyWith({
    Object? id = _Undefined,
    int? officerId,
    int? wardId,
    bool? isPrimary,
    DateTime? createdAt,
  }) {
    return OfficerWardCoverage(
      id: id is int? ? id : this.id,
      officerId: officerId ?? this.officerId,
      wardId: wardId ?? this.wardId,
      isPrimary: isPrimary ?? this.isPrimary,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
