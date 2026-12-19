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

abstract class Officer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Officer._({
    this.id,
    required this.userProfileId,
    required this.cityId,
    required this.departmentId,
    required this.designation,
    int? maxActiveComplaints,
    bool? isAvailable,
    bool? isActive,
    this.lastAssignedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : maxActiveComplaints = maxActiveComplaints ?? 10,
       isAvailable = isAvailable ?? true,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Officer({
    int? id,
    required int userProfileId,
    required int cityId,
    required int departmentId,
    required String designation,
    int? maxActiveComplaints,
    bool? isAvailable,
    bool? isActive,
    DateTime? lastAssignedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OfficerImpl;

  factory Officer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Officer(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      designation: jsonSerialization['designation'] as String,
      maxActiveComplaints: jsonSerialization['maxActiveComplaints'] as int?,
      isAvailable: jsonSerialization['isAvailable'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAvailable']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      lastAssignedAt: jsonSerialization['lastAssignedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAssignedAt'],
            ),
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

  int userProfileId;

  int cityId;

  int departmentId;

  String designation;

  int maxActiveComplaints;

  bool isAvailable;

  bool isActive;

  DateTime? lastAssignedAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Officer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Officer copyWith({
    int? id,
    int? userProfileId,
    int? cityId,
    int? departmentId,
    String? designation,
    int? maxActiveComplaints,
    bool? isAvailable,
    bool? isActive,
    DateTime? lastAssignedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Officer',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'cityId': cityId,
      'departmentId': departmentId,
      'designation': designation,
      'maxActiveComplaints': maxActiveComplaints,
      'isAvailable': isAvailable,
      'isActive': isActive,
      if (lastAssignedAt != null) 'lastAssignedAt': lastAssignedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Officer',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'cityId': cityId,
      'departmentId': departmentId,
      'designation': designation,
      'maxActiveComplaints': maxActiveComplaints,
      'isAvailable': isAvailable,
      'isActive': isActive,
      if (lastAssignedAt != null) 'lastAssignedAt': lastAssignedAt?.toJson(),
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

class _OfficerImpl extends Officer {
  _OfficerImpl({
    int? id,
    required int userProfileId,
    required int cityId,
    required int departmentId,
    required String designation,
    int? maxActiveComplaints,
    bool? isAvailable,
    bool? isActive,
    DateTime? lastAssignedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         cityId: cityId,
         departmentId: departmentId,
         designation: designation,
         maxActiveComplaints: maxActiveComplaints,
         isAvailable: isAvailable,
         isActive: isActive,
         lastAssignedAt: lastAssignedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Officer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Officer copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    int? cityId,
    int? departmentId,
    String? designation,
    int? maxActiveComplaints,
    bool? isAvailable,
    bool? isActive,
    DateTime? lastAssignedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Officer(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId ?? this.departmentId,
      designation: designation ?? this.designation,
      maxActiveComplaints: maxActiveComplaints ?? this.maxActiveComplaints,
      isAvailable: isAvailable ?? this.isAvailable,
      isActive: isActive ?? this.isActive,
      lastAssignedAt: lastAssignedAt is _isc.UndefinedSentinel
          ? this.lastAssignedAt
          : lastAssignedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
