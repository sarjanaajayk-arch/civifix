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

abstract class Ward
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Ward._({
    this.id,
    required this.cityId,
    required this.name,
    required this.code,
    this.circleName,
    this.centerLatitude,
    this.centerLongitude,
    this.boundaryGeoJson,
    required this.isActive,
    required this.createdAt,
  });

  factory Ward({
    int? id,
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    required bool isActive,
    required DateTime createdAt,
  }) = _WardImpl;

  factory Ward.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ward(
      id: jsonSerialization['id'] as int?,
      cityId: jsonSerialization['cityId'] as int,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      circleName: jsonSerialization['circleName'] as String?,
      centerLatitude: (jsonSerialization['centerLatitude'] as num?)?.toDouble(),
      centerLongitude: (jsonSerialization['centerLongitude'] as num?)
          ?.toDouble(),
      boundaryGeoJson: jsonSerialization['boundaryGeoJson'] as String?,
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

  int cityId;

  String name;

  String code;

  String? circleName;

  double? centerLatitude;

  double? centerLongitude;

  String? boundaryGeoJson;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [Ward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Ward copyWith({
    int? id,
    int? cityId,
    String? name,
    String? code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ward',
      if (id != null) 'id': id,
      'cityId': cityId,
      'name': name,
      'code': code,
      if (circleName != null) 'circleName': circleName,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (boundaryGeoJson != null) 'boundaryGeoJson': boundaryGeoJson,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ward',
      if (id != null) 'id': id,
      'cityId': cityId,
      'name': name,
      'code': code,
      if (circleName != null) 'circleName': circleName,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (boundaryGeoJson != null) 'boundaryGeoJson': boundaryGeoJson,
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

class _WardImpl extends Ward {
  _WardImpl({
    int? id,
    required int cityId,
    required String name,
    required String code,
    String? circleName,
    double? centerLatitude,
    double? centerLongitude,
    String? boundaryGeoJson,
    required bool isActive,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cityId: cityId,
         name: name,
         code: code,
         circleName: circleName,
         centerLatitude: centerLatitude,
         centerLongitude: centerLongitude,
         boundaryGeoJson: boundaryGeoJson,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Ward]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Ward copyWith({
    Object? id = _Undefined,
    int? cityId,
    String? name,
    String? code,
    Object? circleName = _Undefined,
    Object? centerLatitude = _Undefined,
    Object? centerLongitude = _Undefined,
    Object? boundaryGeoJson = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return Ward(
      id: id is int? ? id : this.id,
      cityId: cityId ?? this.cityId,
      name: name ?? this.name,
      code: code ?? this.code,
      circleName: circleName is String? ? circleName : this.circleName,
      centerLatitude: centerLatitude is double?
          ? centerLatitude
          : this.centerLatitude,
      centerLongitude: centerLongitude is double?
          ? centerLongitude
          : this.centerLongitude,
      boundaryGeoJson: boundaryGeoJson is String?
          ? boundaryGeoJson
          : this.boundaryGeoJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
