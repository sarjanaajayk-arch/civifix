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
import 'package:civicfix_client/src/protocol/protocol.dart' as _iqnny6r3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dto/city_dashboard_summary.dart' as _i6u1amuc;

abstract class PlatformDashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlatformDashboardSummary._({
    required this.totalCities,
    required this.totalDepartments,
    required this.totalWards,
    required this.totalOfficers,
    required this.totalComplaints,
    required this.openComplaints,
    required this.resolvedComplaints,
    required this.overdueComplaints,
    required this.pendingOutboxEvents,
    required this.failedOutboxEvents,
    required this.cities,
  });

  factory PlatformDashboardSummary({
    required int totalCities,
    required int totalDepartments,
    required int totalWards,
    required int totalOfficers,
    required int totalComplaints,
    required int openComplaints,
    required int resolvedComplaints,
    required int overdueComplaints,
    required int pendingOutboxEvents,
    required int failedOutboxEvents,
    required List<_i6u1amuc.CityDashboardSummary> cities,
  }) = _PlatformDashboardSummaryImpl;

  factory PlatformDashboardSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PlatformDashboardSummary(
      totalCities: jsonSerialization['totalCities'] as int,
      totalDepartments: jsonSerialization['totalDepartments'] as int,
      totalWards: jsonSerialization['totalWards'] as int,
      totalOfficers: jsonSerialization['totalOfficers'] as int,
      totalComplaints: jsonSerialization['totalComplaints'] as int,
      openComplaints: jsonSerialization['openComplaints'] as int,
      resolvedComplaints: jsonSerialization['resolvedComplaints'] as int,
      overdueComplaints: jsonSerialization['overdueComplaints'] as int,
      pendingOutboxEvents: jsonSerialization['pendingOutboxEvents'] as int,
      failedOutboxEvents: jsonSerialization['failedOutboxEvents'] as int,
      cities: _iqnny6r3.Protocol()
          .deserialize<List<_i6u1amuc.CityDashboardSummary>>(
            jsonSerialization['cities'],
          ),
    );
  }

  int totalCities;

  int totalDepartments;

  int totalWards;

  int totalOfficers;

  int totalComplaints;

  int openComplaints;

  int resolvedComplaints;

  int overdueComplaints;

  int pendingOutboxEvents;

  int failedOutboxEvents;

  List<_i6u1amuc.CityDashboardSummary> cities;

  /// Returns a shallow copy of this [PlatformDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlatformDashboardSummary copyWith({
    int? totalCities,
    int? totalDepartments,
    int? totalWards,
    int? totalOfficers,
    int? totalComplaints,
    int? openComplaints,
    int? resolvedComplaints,
    int? overdueComplaints,
    int? pendingOutboxEvents,
    int? failedOutboxEvents,
    List<_i6u1amuc.CityDashboardSummary>? cities,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformDashboardSummary',
      'totalCities': totalCities,
      'totalDepartments': totalDepartments,
      'totalWards': totalWards,
      'totalOfficers': totalOfficers,
      'totalComplaints': totalComplaints,
      'openComplaints': openComplaints,
      'resolvedComplaints': resolvedComplaints,
      'overdueComplaints': overdueComplaints,
      'pendingOutboxEvents': pendingOutboxEvents,
      'failedOutboxEvents': failedOutboxEvents,
      'cities': cities.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformDashboardSummary',
      'totalCities': totalCities,
      'totalDepartments': totalDepartments,
      'totalWards': totalWards,
      'totalOfficers': totalOfficers,
      'totalComplaints': totalComplaints,
      'openComplaints': openComplaints,
      'resolvedComplaints': resolvedComplaints,
      'overdueComplaints': overdueComplaints,
      'pendingOutboxEvents': pendingOutboxEvents,
      'failedOutboxEvents': failedOutboxEvents,
      'cities': cities.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlatformDashboardSummaryImpl extends PlatformDashboardSummary {
  _PlatformDashboardSummaryImpl({
    required int totalCities,
    required int totalDepartments,
    required int totalWards,
    required int totalOfficers,
    required int totalComplaints,
    required int openComplaints,
    required int resolvedComplaints,
    required int overdueComplaints,
    required int pendingOutboxEvents,
    required int failedOutboxEvents,
    required List<_i6u1amuc.CityDashboardSummary> cities,
  }) : super._(
         totalCities: totalCities,
         totalDepartments: totalDepartments,
         totalWards: totalWards,
         totalOfficers: totalOfficers,
         totalComplaints: totalComplaints,
         openComplaints: openComplaints,
         resolvedComplaints: resolvedComplaints,
         overdueComplaints: overdueComplaints,
         pendingOutboxEvents: pendingOutboxEvents,
         failedOutboxEvents: failedOutboxEvents,
         cities: cities,
       );

  /// Returns a shallow copy of this [PlatformDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlatformDashboardSummary copyWith({
    int? totalCities,
    int? totalDepartments,
    int? totalWards,
    int? totalOfficers,
    int? totalComplaints,
    int? openComplaints,
    int? resolvedComplaints,
    int? overdueComplaints,
    int? pendingOutboxEvents,
    int? failedOutboxEvents,
    List<_i6u1amuc.CityDashboardSummary>? cities,
  }) {
    return PlatformDashboardSummary(
      totalCities: totalCities ?? this.totalCities,
      totalDepartments: totalDepartments ?? this.totalDepartments,
      totalWards: totalWards ?? this.totalWards,
      totalOfficers: totalOfficers ?? this.totalOfficers,
      totalComplaints: totalComplaints ?? this.totalComplaints,
      openComplaints: openComplaints ?? this.openComplaints,
      resolvedComplaints: resolvedComplaints ?? this.resolvedComplaints,
      overdueComplaints: overdueComplaints ?? this.overdueComplaints,
      pendingOutboxEvents: pendingOutboxEvents ?? this.pendingOutboxEvents,
      failedOutboxEvents: failedOutboxEvents ?? this.failedOutboxEvents,
      cities: cities ?? this.cities.map((e0) => e0.copyWith()).toList(),
    );
  }
}
