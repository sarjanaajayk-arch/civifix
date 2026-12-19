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
import 'civic_role.dart' as _i5sjqko8;

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserIdentifier,
    required this.fullName,
    this.phoneNumber,
    _i5sjqko8.CivicRole? role,
    this.cityId,
    this.departmentId,
    this.wardId,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : role = role ?? _i5sjqko8.CivicRole.citizen,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required String authUserIdentifier,
    required String fullName,
    String? phoneNumber,
    _i5sjqko8.CivicRole? role,
    int? cityId,
    int? departmentId,
    int? wardId,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserIdentifier: jsonSerialization['authUserIdentifier'] as String,
      fullName: jsonSerialization['fullName'] as String,
      phoneNumber: jsonSerialization['phoneNumber'] as String?,
      role: jsonSerialization['role'] == null
          ? null
          : _i5sjqko8.CivicRole.fromJson((jsonSerialization['role'] as String)),
      cityId: jsonSerialization['cityId'] as int?,
      departmentId: jsonSerialization['departmentId'] as int?,
      wardId: jsonSerialization['wardId'] as int?,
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

  String authUserIdentifier;

  String fullName;

  String? phoneNumber;

  _i5sjqko8.CivicRole role;

  int? cityId;

  int? departmentId;

  int? wardId;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    String? authUserIdentifier,
    String? fullName,
    String? phoneNumber,
    _i5sjqko8.CivicRole? role,
    int? cityId,
    int? departmentId,
    int? wardId,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserIdentifier': authUserIdentifier,
      'fullName': fullName,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      'role': role.toJson(),
      if (cityId != null) 'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      if (wardId != null) 'wardId': wardId,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserIdentifier': authUserIdentifier,
      'fullName': fullName,
      if (phoneNumber != null) 'phoneNumber': phoneNumber,
      'role': role.toJson(),
      if (cityId != null) 'cityId': cityId,
      if (departmentId != null) 'departmentId': departmentId,
      if (wardId != null) 'wardId': wardId,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required String authUserIdentifier,
    required String fullName,
    String? phoneNumber,
    _i5sjqko8.CivicRole? role,
    int? cityId,
    int? departmentId,
    int? wardId,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserIdentifier: authUserIdentifier,
         fullName: fullName,
         phoneNumber: phoneNumber,
         role: role,
         cityId: cityId,
         departmentId: departmentId,
         wardId: wardId,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    String? authUserIdentifier,
    String? fullName,
    Object? phoneNumber = _Undefined,
    _i5sjqko8.CivicRole? role,
    Object? cityId = _Undefined,
    Object? departmentId = _Undefined,
    Object? wardId = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserIdentifier: authUserIdentifier ?? this.authUserIdentifier,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber is String? ? phoneNumber : this.phoneNumber,
      role: role ?? this.role,
      cityId: cityId is int? ? cityId : this.cityId,
      departmentId: departmentId is int? ? departmentId : this.departmentId,
      wardId: wardId is int? ? wardId : this.wardId,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
