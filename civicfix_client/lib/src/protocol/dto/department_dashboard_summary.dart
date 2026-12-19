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
import '../dto/officer_workload_summary.dart' as _i2d8re04;

abstract class DepartmentDashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DepartmentDashboardSummary._({
    required this.cityId,
    required this.departmentId,
    required this.totalComplaints,
    required this.submittedCount,
    required this.acceptedCount,
    required this.scheduledCount,
    required this.inProgressCount,
    required this.resolvedCount,
    required this.rejectedCount,
    required this.unassignedCount,
    required this.overdueCount,
    required this.manualReviewCount,
    required this.criticalOpenCount,
    required this.highOpenCount,
    required this.officerWorkloads,
  });

  factory DepartmentDashboardSummary({
    required int cityId,
    required int departmentId,
    required int totalComplaints,
    required int submittedCount,
    required int acceptedCount,
    required int scheduledCount,
    required int inProgressCount,
    required int resolvedCount,
    required int rejectedCount,
    required int unassignedCount,
    required int overdueCount,
    required int manualReviewCount,
    required int criticalOpenCount,
    required int highOpenCount,
    required List<_i2d8re04.OfficerWorkloadSummary> officerWorkloads,
  }) = _DepartmentDashboardSummaryImpl;

  factory DepartmentDashboardSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DepartmentDashboardSummary(
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      totalComplaints: jsonSerialization['totalComplaints'] as int,
      submittedCount: jsonSerialization['submittedCount'] as int,
      acceptedCount: jsonSerialization['acceptedCount'] as int,
      scheduledCount: jsonSerialization['scheduledCount'] as int,
      inProgressCount: jsonSerialization['inProgressCount'] as int,
      resolvedCount: jsonSerialization['resolvedCount'] as int,
      rejectedCount: jsonSerialization['rejectedCount'] as int,
      unassignedCount: jsonSerialization['unassignedCount'] as int,
      overdueCount: jsonSerialization['overdueCount'] as int,
      manualReviewCount: jsonSerialization['manualReviewCount'] as int,
      criticalOpenCount: jsonSerialization['criticalOpenCount'] as int,
      highOpenCount: jsonSerialization['highOpenCount'] as int,
      officerWorkloads: _iqnny6r3.Protocol()
          .deserialize<List<_i2d8re04.OfficerWorkloadSummary>>(
            jsonSerialization['officerWorkloads'],
          ),
    );
  }

  int cityId;

  int departmentId;

  int totalComplaints;

  int submittedCount;

  int acceptedCount;

  int scheduledCount;

  int inProgressCount;

  int resolvedCount;

  int rejectedCount;

  int unassignedCount;

  int overdueCount;

  int manualReviewCount;

  int criticalOpenCount;

  int highOpenCount;

  List<_i2d8re04.OfficerWorkloadSummary> officerWorkloads;

  /// Returns a shallow copy of this [DepartmentDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DepartmentDashboardSummary copyWith({
    int? cityId,
    int? departmentId,
    int? totalComplaints,
    int? submittedCount,
    int? acceptedCount,
    int? scheduledCount,
    int? inProgressCount,
    int? resolvedCount,
    int? rejectedCount,
    int? unassignedCount,
    int? overdueCount,
    int? manualReviewCount,
    int? criticalOpenCount,
    int? highOpenCount,
    List<_i2d8re04.OfficerWorkloadSummary>? officerWorkloads,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DepartmentDashboardSummary',
      'cityId': cityId,
      'departmentId': departmentId,
      'totalComplaints': totalComplaints,
      'submittedCount': submittedCount,
      'acceptedCount': acceptedCount,
      'scheduledCount': scheduledCount,
      'inProgressCount': inProgressCount,
      'resolvedCount': resolvedCount,
      'rejectedCount': rejectedCount,
      'unassignedCount': unassignedCount,
      'overdueCount': overdueCount,
      'manualReviewCount': manualReviewCount,
      'criticalOpenCount': criticalOpenCount,
      'highOpenCount': highOpenCount,
      'officerWorkloads': officerWorkloads.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DepartmentDashboardSummary',
      'cityId': cityId,
      'departmentId': departmentId,
      'totalComplaints': totalComplaints,
      'submittedCount': submittedCount,
      'acceptedCount': acceptedCount,
      'scheduledCount': scheduledCount,
      'inProgressCount': inProgressCount,
      'resolvedCount': resolvedCount,
      'rejectedCount': rejectedCount,
      'unassignedCount': unassignedCount,
      'overdueCount': overdueCount,
      'manualReviewCount': manualReviewCount,
      'criticalOpenCount': criticalOpenCount,
      'highOpenCount': highOpenCount,
      'officerWorkloads': officerWorkloads.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DepartmentDashboardSummaryImpl extends DepartmentDashboardSummary {
  _DepartmentDashboardSummaryImpl({
    required int cityId,
    required int departmentId,
    required int totalComplaints,
    required int submittedCount,
    required int acceptedCount,
    required int scheduledCount,
    required int inProgressCount,
    required int resolvedCount,
    required int rejectedCount,
    required int unassignedCount,
    required int overdueCount,
    required int manualReviewCount,
    required int criticalOpenCount,
    required int highOpenCount,
    required List<_i2d8re04.OfficerWorkloadSummary> officerWorkloads,
  }) : super._(
         cityId: cityId,
         departmentId: departmentId,
         totalComplaints: totalComplaints,
         submittedCount: submittedCount,
         acceptedCount: acceptedCount,
         scheduledCount: scheduledCount,
         inProgressCount: inProgressCount,
         resolvedCount: resolvedCount,
         rejectedCount: rejectedCount,
         unassignedCount: unassignedCount,
         overdueCount: overdueCount,
         manualReviewCount: manualReviewCount,
         criticalOpenCount: criticalOpenCount,
         highOpenCount: highOpenCount,
         officerWorkloads: officerWorkloads,
       );

  /// Returns a shallow copy of this [DepartmentDashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DepartmentDashboardSummary copyWith({
    int? cityId,
    int? departmentId,
    int? totalComplaints,
    int? submittedCount,
    int? acceptedCount,
    int? scheduledCount,
    int? inProgressCount,
    int? resolvedCount,
    int? rejectedCount,
    int? unassignedCount,
    int? overdueCount,
    int? manualReviewCount,
    int? criticalOpenCount,
    int? highOpenCount,
    List<_i2d8re04.OfficerWorkloadSummary>? officerWorkloads,
  }) {
    return DepartmentDashboardSummary(
      cityId: cityId ?? this.cityId,
      departmentId: departmentId ?? this.departmentId,
      totalComplaints: totalComplaints ?? this.totalComplaints,
      submittedCount: submittedCount ?? this.submittedCount,
      acceptedCount: acceptedCount ?? this.acceptedCount,
      scheduledCount: scheduledCount ?? this.scheduledCount,
      inProgressCount: inProgressCount ?? this.inProgressCount,
      resolvedCount: resolvedCount ?? this.resolvedCount,
      rejectedCount: rejectedCount ?? this.rejectedCount,
      unassignedCount: unassignedCount ?? this.unassignedCount,
      overdueCount: overdueCount ?? this.overdueCount,
      manualReviewCount: manualReviewCount ?? this.manualReviewCount,
      criticalOpenCount: criticalOpenCount ?? this.criticalOpenCount,
      highOpenCount: highOpenCount ?? this.highOpenCount,
      officerWorkloads:
          officerWorkloads ??
          this.officerWorkloads.map((e0) => e0.copyWith()).toList(),
    );
  }
}
