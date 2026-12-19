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
import '../complaint_status.dart' as _ide3523z;
import '../severity_level.dart' as _i32jr0v4;

abstract class NearbyComplaintFilter
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearbyComplaintFilter._({
    this.cityId,
    this.wardId,
    this.minLatitude,
    this.maxLatitude,
    this.minLongitude,
    this.maxLongitude,
    this.centerLatitude,
    this.centerLongitude,
    this.radiusKm,
    this.severity,
    this.category,
    this.status,
    this.fromDate,
    this.toDate,
    this.limit,
    this.offset,
  });

  factory NearbyComplaintFilter({
    int? cityId,
    int? wardId,
    double? minLatitude,
    double? maxLatitude,
    double? minLongitude,
    double? maxLongitude,
    double? centerLatitude,
    double? centerLongitude,
    double? radiusKm,
    _i32jr0v4.SeverityLevel? severity,
    String? category,
    _ide3523z.ComplaintStatus? status,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) = _NearbyComplaintFilterImpl;

  factory NearbyComplaintFilter.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NearbyComplaintFilter(
      cityId: jsonSerialization['cityId'] as int?,
      wardId: jsonSerialization['wardId'] as int?,
      minLatitude: (jsonSerialization['minLatitude'] as num?)?.toDouble(),
      maxLatitude: (jsonSerialization['maxLatitude'] as num?)?.toDouble(),
      minLongitude: (jsonSerialization['minLongitude'] as num?)?.toDouble(),
      maxLongitude: (jsonSerialization['maxLongitude'] as num?)?.toDouble(),
      centerLatitude: (jsonSerialization['centerLatitude'] as num?)?.toDouble(),
      centerLongitude: (jsonSerialization['centerLongitude'] as num?)
          ?.toDouble(),
      radiusKm: (jsonSerialization['radiusKm'] as num?)?.toDouble(),
      severity: jsonSerialization['severity'] == null
          ? null
          : _i32jr0v4.SeverityLevel.fromJson(
              (jsonSerialization['severity'] as String),
            ),
      category: jsonSerialization['category'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ide3523z.ComplaintStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      fromDate: jsonSerialization['fromDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['fromDate']),
      toDate: jsonSerialization['toDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['toDate']),
      limit: jsonSerialization['limit'] as int?,
      offset: jsonSerialization['offset'] as int?,
    );
  }

  int? cityId;

  int? wardId;

  double? minLatitude;

  double? maxLatitude;

  double? minLongitude;

  double? maxLongitude;

  double? centerLatitude;

  double? centerLongitude;

  double? radiusKm;

  _i32jr0v4.SeverityLevel? severity;

  String? category;

  _ide3523z.ComplaintStatus? status;

  DateTime? fromDate;

  DateTime? toDate;

  int? limit;

  int? offset;

  /// Returns a shallow copy of this [NearbyComplaintFilter]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearbyComplaintFilter copyWith({
    int? cityId,
    int? wardId,
    double? minLatitude,
    double? maxLatitude,
    double? minLongitude,
    double? maxLongitude,
    double? centerLatitude,
    double? centerLongitude,
    double? radiusKm,
    _i32jr0v4.SeverityLevel? severity,
    String? category,
    _ide3523z.ComplaintStatus? status,
    DateTime? fromDate = const _isc.$UndefinedDateTime(),
    DateTime? toDate = const _isc.$UndefinedDateTime(),
    int? limit,
    int? offset,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearbyComplaintFilter',
      if (cityId != null) 'cityId': cityId,
      if (wardId != null) 'wardId': wardId,
      if (minLatitude != null) 'minLatitude': minLatitude,
      if (maxLatitude != null) 'maxLatitude': maxLatitude,
      if (minLongitude != null) 'minLongitude': minLongitude,
      if (maxLongitude != null) 'maxLongitude': maxLongitude,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (radiusKm != null) 'radiusKm': radiusKm,
      if (severity != null) 'severity': severity?.toJson(),
      if (category != null) 'category': category,
      if (status != null) 'status': status?.toJson(),
      if (fromDate != null) 'fromDate': fromDate?.toJson(),
      if (toDate != null) 'toDate': toDate?.toJson(),
      if (limit != null) 'limit': limit,
      if (offset != null) 'offset': offset,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearbyComplaintFilter',
      if (cityId != null) 'cityId': cityId,
      if (wardId != null) 'wardId': wardId,
      if (minLatitude != null) 'minLatitude': minLatitude,
      if (maxLatitude != null) 'maxLatitude': maxLatitude,
      if (minLongitude != null) 'minLongitude': minLongitude,
      if (maxLongitude != null) 'maxLongitude': maxLongitude,
      if (centerLatitude != null) 'centerLatitude': centerLatitude,
      if (centerLongitude != null) 'centerLongitude': centerLongitude,
      if (radiusKm != null) 'radiusKm': radiusKm,
      if (severity != null) 'severity': severity?.toJson(),
      if (category != null) 'category': category,
      if (status != null) 'status': status?.toJson(),
      if (fromDate != null) 'fromDate': fromDate?.toJson(),
      if (toDate != null) 'toDate': toDate?.toJson(),
      if (limit != null) 'limit': limit,
      if (offset != null) 'offset': offset,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NearbyComplaintFilterImpl extends NearbyComplaintFilter {
  _NearbyComplaintFilterImpl({
    int? cityId,
    int? wardId,
    double? minLatitude,
    double? maxLatitude,
    double? minLongitude,
    double? maxLongitude,
    double? centerLatitude,
    double? centerLongitude,
    double? radiusKm,
    _i32jr0v4.SeverityLevel? severity,
    String? category,
    _ide3523z.ComplaintStatus? status,
    DateTime? fromDate,
    DateTime? toDate,
    int? limit,
    int? offset,
  }) : super._(
         cityId: cityId,
         wardId: wardId,
         minLatitude: minLatitude,
         maxLatitude: maxLatitude,
         minLongitude: minLongitude,
         maxLongitude: maxLongitude,
         centerLatitude: centerLatitude,
         centerLongitude: centerLongitude,
         radiusKm: radiusKm,
         severity: severity,
         category: category,
         status: status,
         fromDate: fromDate,
         toDate: toDate,
         limit: limit,
         offset: offset,
       );

  /// Returns a shallow copy of this [NearbyComplaintFilter]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearbyComplaintFilter copyWith({
    Object? cityId = _Undefined,
    Object? wardId = _Undefined,
    Object? minLatitude = _Undefined,
    Object? maxLatitude = _Undefined,
    Object? minLongitude = _Undefined,
    Object? maxLongitude = _Undefined,
    Object? centerLatitude = _Undefined,
    Object? centerLongitude = _Undefined,
    Object? radiusKm = _Undefined,
    Object? severity = _Undefined,
    Object? category = _Undefined,
    Object? status = _Undefined,
    DateTime? fromDate = const _isc.$UndefinedDateTime(),
    DateTime? toDate = const _isc.$UndefinedDateTime(),
    Object? limit = _Undefined,
    Object? offset = _Undefined,
  }) {
    return NearbyComplaintFilter(
      cityId: cityId is int? ? cityId : this.cityId,
      wardId: wardId is int? ? wardId : this.wardId,
      minLatitude: minLatitude is double? ? minLatitude : this.minLatitude,
      maxLatitude: maxLatitude is double? ? maxLatitude : this.maxLatitude,
      minLongitude: minLongitude is double? ? minLongitude : this.minLongitude,
      maxLongitude: maxLongitude is double? ? maxLongitude : this.maxLongitude,
      centerLatitude: centerLatitude is double?
          ? centerLatitude
          : this.centerLatitude,
      centerLongitude: centerLongitude is double?
          ? centerLongitude
          : this.centerLongitude,
      radiusKm: radiusKm is double? ? radiusKm : this.radiusKm,
      severity: severity is _i32jr0v4.SeverityLevel? ? severity : this.severity,
      category: category is String? ? category : this.category,
      status: status is _ide3523z.ComplaintStatus? ? status : this.status,
      fromDate: fromDate is _isc.UndefinedSentinel ? this.fromDate : fromDate,
      toDate: toDate is _isc.UndefinedSentinel ? this.toDate : toDate,
      limit: limit is int? ? limit : this.limit,
      offset: offset is int? ? offset : this.offset,
    );
  }
}
