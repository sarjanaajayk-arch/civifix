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

abstract class DuplicateGroup
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DuplicateGroup._({
    this.id,
    required this.groupCode,
    required this.cityId,
    required this.wardId,
    this.canonicalComplaintId,
    this.issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DuplicateGroup({
    int? id,
    required String groupCode,
    required int cityId,
    required int wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DuplicateGroupImpl;

  factory DuplicateGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return DuplicateGroup(
      id: jsonSerialization['id'] as int?,
      groupCode: jsonSerialization['groupCode'] as String,
      cityId: jsonSerialization['cityId'] as int,
      wardId: jsonSerialization['wardId'] as int,
      canonicalComplaintId: jsonSerialization['canonicalComplaintId'] as int?,
      issueCategory: jsonSerialization['issueCategory'] as String?,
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

  String groupCode;

  int cityId;

  int wardId;

  int? canonicalComplaintId;

  String? issueCategory;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DuplicateGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DuplicateGroup copyWith({
    int? id,
    String? groupCode,
    int? cityId,
    int? wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DuplicateGroup',
      if (id != null) 'id': id,
      'groupCode': groupCode,
      'cityId': cityId,
      'wardId': wardId,
      if (canonicalComplaintId != null)
        'canonicalComplaintId': canonicalComplaintId,
      if (issueCategory != null) 'issueCategory': issueCategory,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DuplicateGroup',
      if (id != null) 'id': id,
      'groupCode': groupCode,
      'cityId': cityId,
      'wardId': wardId,
      if (canonicalComplaintId != null)
        'canonicalComplaintId': canonicalComplaintId,
      if (issueCategory != null) 'issueCategory': issueCategory,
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

class _DuplicateGroupImpl extends DuplicateGroup {
  _DuplicateGroupImpl({
    int? id,
    required String groupCode,
    required int cityId,
    required int wardId,
    int? canonicalComplaintId,
    String? issueCategory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         groupCode: groupCode,
         cityId: cityId,
         wardId: wardId,
         canonicalComplaintId: canonicalComplaintId,
         issueCategory: issueCategory,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DuplicateGroup]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DuplicateGroup copyWith({
    Object? id = _Undefined,
    String? groupCode,
    int? cityId,
    int? wardId,
    Object? canonicalComplaintId = _Undefined,
    Object? issueCategory = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DuplicateGroup(
      id: id is int? ? id : this.id,
      groupCode: groupCode ?? this.groupCode,
      cityId: cityId ?? this.cityId,
      wardId: wardId ?? this.wardId,
      canonicalComplaintId: canonicalComplaintId is int?
          ? canonicalComplaintId
          : this.canonicalComplaintId,
      issueCategory: issueCategory is String?
          ? issueCategory
          : this.issueCategory,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
