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

abstract class CityDashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CityDashboardSummary._({
    required this.cityId,
    required this.cityName,
    required this.departmentCount,
    required this.wardCount,
    required this.activeOfficerCount,
    required this.totalComplaints,
    required this.openComplaints,
    required this.resolvedComplaints,
    required this.overdueComplaints,
    required this.unassignedComplaints,
    required this.criticalOpenComplaints,
  });

  factory CityDashboardSummary({
    required int cityId,
    required String cityName,
    required int departmentCount,
    required int wardCount,
    required int activeOfficerCount,
    required int totalComplaints,
    required int openComplaints,
    required int resolvedComplaints,
    required int overdueComplaints,
    required int unassignedComplaints,
    required int criticalOpenComplaints,
  }) = _CityDashboardSummaryImpl;

  factory CityDashboardSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CityDashboardSummary(
      cityId: jsonSerialization['cityId'] as int,
      cityName: jsonSerialization['cityName'] as String,
      departmentCount: jsonSerialization['departmentCount'] as int,
      wardCount: jsonSerialization['wardCount'] as int,
      activeOfficerCount: jsonSerialization['activeOfficerCount'] as int,
      totalComplaints: jsonSerialization['totalComplaints'] as int,
      openComplaints: jsonSerialization['openComplaints'] as int,
      resolvedComplaints: jsonSerialization['resolvedComplaints'] as int,
      overdueComplaints: jsonSerialization['overdueComplaints'] as int,
      unassignedComplaints: jsonSerialization['unassignedComplaints'] as int,
      criticalOpenComplaints:
          jsonSerialization['criticalOpenComplaints'] as int,
    );
  }

  int cityId;

  String cityName;

  int departmentCount;

  int wardCount;

  int activeOfficerCount;

  int totalComplaints;

  int openComplaints;

  int resolvedComplaints;

  int overdueComplaints;

  int unassignedComplaints;

  int criticalOpenComplaints;

  /// Returns a shallow copy of this [CityDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CityDashboardSummary copyWith({
    int? cityId,
    String? cityName,
    int? departmentCount,
    int? wardCount,
    int? activeOfficerCount,
    int? totalComplaints,
    int? openComplaints,
    int? resolvedComplaints,
    int? overdueComplaints,
    int? unassignedComplaints,
    int? criticalOpenComplaints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CityDashboardSummary',
      'cityId': cityId,
      'cityName': cityName,
      'departmentCount': departmentCount,
      'wardCount': wardCount,
      'activeOfficerCount': activeOfficerCount,
      'totalComplaints': totalComplaints,
      'openComplaints': openComplaints,
      'resolvedComplaints': resolvedComplaints,
      'overdueComplaints': overdueComplaints,
      'unassignedComplaints': unassignedComplaints,
      'criticalOpenComplaints': criticalOpenComplaints,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CityDashboardSummary',
      'cityId': cityId,
      'cityName': cityName,
      'departmentCount': departmentCount,
      'wardCount': wardCount,
      'activeOfficerCount': activeOfficerCount,
      'totalComplaints': totalComplaints,
      'openComplaints': openComplaints,
      'resolvedComplaints': resolvedComplaints,
      'overdueComplaints': overdueComplaints,
      'unassignedComplaints': unassignedComplaints,
      'criticalOpenComplaints': criticalOpenComplaints,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CityDashboardSummaryImpl extends CityDashboardSummary {
  _CityDashboardSummaryImpl({
    required int cityId,
    required String cityName,
    required int departmentCount,
    required int wardCount,
    required int activeOfficerCount,
    required int totalComplaints,
    required int openComplaints,
    required int resolvedComplaints,
    required int overdueComplaints,
    required int unassignedComplaints,
    required int criticalOpenComplaints,
  }) : super._(
         cityId: cityId,
         cityName: cityName,
         departmentCount: departmentCount,
         wardCount: wardCount,
         activeOfficerCount: activeOfficerCount,
         totalComplaints: totalComplaints,
         openComplaints: openComplaints,
         resolvedComplaints: resolvedComplaints,
         overdueComplaints: overdueComplaints,
         unassignedComplaints: unassignedComplaints,
         criticalOpenComplaints: criticalOpenComplaints,
       );

  /// Returns a shallow copy of this [CityDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CityDashboardSummary copyWith({
    int? cityId,
    String? cityName,
    int? departmentCount,
    int? wardCount,
    int? activeOfficerCount,
    int? totalComplaints,
    int? openComplaints,
    int? resolvedComplaints,
    int? overdueComplaints,
    int? unassignedComplaints,
    int? criticalOpenComplaints,
  }) {
    return CityDashboardSummary(
      cityId: cityId ?? this.cityId,
      cityName: cityName ?? this.cityName,
      departmentCount: departmentCount ?? this.departmentCount,
      wardCount: wardCount ?? this.wardCount,
      activeOfficerCount: activeOfficerCount ?? this.activeOfficerCount,
      totalComplaints: totalComplaints ?? this.totalComplaints,
      openComplaints: openComplaints ?? this.openComplaints,
      resolvedComplaints: resolvedComplaints ?? this.resolvedComplaints,
      overdueComplaints: overdueComplaints ?? this.overdueComplaints,
      unassignedComplaints: unassignedComplaints ?? this.unassignedComplaints,
      criticalOpenComplaints:
          criticalOpenComplaints ?? this.criticalOpenComplaints,
    );
  }
}
