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

abstract class City
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  City._({
    this.id,
    required this.name,
    required this.code,
    required this.state,
    required this.countryCode,
    required this.timezone,
    required this.isActive,
    required this.createdAt,
  });

  factory City({
    int? id,
    required String name,
    required String code,
    required String state,
    required String countryCode,
    required String timezone,
    required bool isActive,
    required DateTime createdAt,
  }) = _CityImpl;

  factory City.fromJson(Map<String, dynamic> jsonSerialization) {
    return City(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      state: jsonSerialization['state'] as String,
      countryCode: jsonSerialization['countryCode'] as String,
      timezone: jsonSerialization['timezone'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String code;

  String state;

  String countryCode;

  String timezone;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [City]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  City copyWith({
    int? id,
    String? name,
    String? code,
    String? state,
    String? countryCode,
    String? timezone,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'City',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'state': state,
      'countryCode': countryCode,
      'timezone': timezone,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'City',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'state': state,
      'countryCode': countryCode,
      'timezone': timezone,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CityImpl extends City {
  _CityImpl({
    int? id,
    required String name,
    required String code,
    required String state,
    required String countryCode,
    required String timezone,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         code: code,
         state: state,
         countryCode: countryCode,
         timezone: timezone,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [City]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  City copyWith({
    Object? id = _Undefined,
    String? name,
    String? code,
    String? state,
    String? countryCode,
    String? timezone,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return City(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      state: state ?? this.state,
      countryCode: countryCode ?? this.countryCode,
      timezone: timezone ?? this.timezone,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
