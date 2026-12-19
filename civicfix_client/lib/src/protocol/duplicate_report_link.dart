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
import 'duplicate_relation_type.dart' as _iwrf8p75;

abstract class DuplicateReportLink
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DuplicateReportLink._({
    this.id,
    required this.duplicateGroupId,
    required this.canonicalComplaintId,
    required this.duplicateComplaintId,
    required this.relationType,
    this.similarityScore,
    required this.linkedByUserIdentifier,
    this.notes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DuplicateReportLink({
    int? id,
    required int duplicateGroupId,
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    required _iwrf8p75.DuplicateRelationType relationType,
    double? similarityScore,
    required String linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  }) = _DuplicateReportLinkImpl;

  factory DuplicateReportLink.fromJson(Map<String, dynamic> jsonSerialization) {
    return DuplicateReportLink(
      id: jsonSerialization['id'] as int?,
      duplicateGroupId: jsonSerialization['duplicateGroupId'] as int,
      canonicalComplaintId: jsonSerialization['canonicalComplaintId'] as int,
      duplicateComplaintId: jsonSerialization['duplicateComplaintId'] as int,
      relationType: _iwrf8p75.DuplicateRelationType.fromJson(
        (jsonSerialization['relationType'] as String),
      ),
      similarityScore: (jsonSerialization['similarityScore'] as num?)
          ?.toDouble(),
      linkedByUserIdentifier:
          jsonSerialization['linkedByUserIdentifier'] as String,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int duplicateGroupId;

  int canonicalComplaintId;

  int duplicateComplaintId;

  _iwrf8p75.DuplicateRelationType relationType;

  double? similarityScore;

  String linkedByUserIdentifier;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [DuplicateReportLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DuplicateReportLink copyWith({
    int? id,
    int? duplicateGroupId,
    int? canonicalComplaintId,
    int? duplicateComplaintId,
    _iwrf8p75.DuplicateRelationType? relationType,
    double? similarityScore,
    String? linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DuplicateReportLink',
      if (id != null) 'id': id,
      'duplicateGroupId': duplicateGroupId,
      'canonicalComplaintId': canonicalComplaintId,
      'duplicateComplaintId': duplicateComplaintId,
      'relationType': relationType.toJson(),
      if (similarityScore != null) 'similarityScore': similarityScore,
      'linkedByUserIdentifier': linkedByUserIdentifier,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DuplicateReportLink',
      if (id != null) 'id': id,
      'duplicateGroupId': duplicateGroupId,
      'canonicalComplaintId': canonicalComplaintId,
      'duplicateComplaintId': duplicateComplaintId,
      'relationType': relationType.toJson(),
      if (similarityScore != null) 'similarityScore': similarityScore,
      'linkedByUserIdentifier': linkedByUserIdentifier,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DuplicateReportLinkImpl extends DuplicateReportLink {
  _DuplicateReportLinkImpl({
    int? id,
    required int duplicateGroupId,
    required int canonicalComplaintId,
    required int duplicateComplaintId,
    required _iwrf8p75.DuplicateRelationType relationType,
    double? similarityScore,
    required String linkedByUserIdentifier,
    String? notes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         duplicateGroupId: duplicateGroupId,
         canonicalComplaintId: canonicalComplaintId,
         duplicateComplaintId: duplicateComplaintId,
         relationType: relationType,
         similarityScore: similarityScore,
         linkedByUserIdentifier: linkedByUserIdentifier,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DuplicateReportLink]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DuplicateReportLink copyWith({
    Object? id = _Undefined,
    int? duplicateGroupId,
    int? canonicalComplaintId,
    int? duplicateComplaintId,
    _iwrf8p75.DuplicateRelationType? relationType,
    Object? similarityScore = _Undefined,
    String? linkedByUserIdentifier,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return DuplicateReportLink(
      id: id is int? ? id : this.id,
      duplicateGroupId: duplicateGroupId ?? this.duplicateGroupId,
      canonicalComplaintId: canonicalComplaintId ?? this.canonicalComplaintId,
      duplicateComplaintId: duplicateComplaintId ?? this.duplicateComplaintId,
      relationType: relationType ?? this.relationType,
      similarityScore: similarityScore is double?
          ? similarityScore
          : this.similarityScore,
      linkedByUserIdentifier:
          linkedByUserIdentifier ?? this.linkedByUserIdentifier,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
