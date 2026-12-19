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

abstract class CitizenFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CitizenFeedback._({
    this.id,
    required this.complaintId,
    required this.citizenUserIdentifier,
    required this.rating,
    this.comments,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CitizenFeedback({
    int? id,
    required int complaintId,
    required String citizenUserIdentifier,
    required int rating,
    String? comments,
    DateTime? createdAt,
  }) = _CitizenFeedbackImpl;

  factory CitizenFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return CitizenFeedback(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as int,
      citizenUserIdentifier:
          jsonSerialization['citizenUserIdentifier'] as String,
      rating: jsonSerialization['rating'] as int,
      comments: jsonSerialization['comments'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int complaintId;

  String citizenUserIdentifier;

  int rating;

  String? comments;

  DateTime createdAt;

  /// Returns a shallow copy of this [CitizenFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CitizenFeedback copyWith({
    int? id,
    int? complaintId,
    String? citizenUserIdentifier,
    int? rating,
    String? comments,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CitizenFeedback',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'citizenUserIdentifier': citizenUserIdentifier,
      'rating': rating,
      if (comments != null) 'comments': comments,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CitizenFeedback',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'citizenUserIdentifier': citizenUserIdentifier,
      'rating': rating,
      if (comments != null) 'comments': comments,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CitizenFeedbackImpl extends CitizenFeedback {
  _CitizenFeedbackImpl({
    int? id,
    required int complaintId,
    required String citizenUserIdentifier,
    required int rating,
    String? comments,
    DateTime? createdAt,
  }) : super._(
         id: id,
         complaintId: complaintId,
         citizenUserIdentifier: citizenUserIdentifier,
         rating: rating,
         comments: comments,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CitizenFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CitizenFeedback copyWith({
    Object? id = _Undefined,
    int? complaintId,
    String? citizenUserIdentifier,
    int? rating,
    Object? comments = _Undefined,
    DateTime? createdAt,
  }) {
    return CitizenFeedback(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      citizenUserIdentifier:
          citizenUserIdentifier ?? this.citizenUserIdentifier,
      rating: rating ?? this.rating,
      comments: comments is String? ? comments : this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
