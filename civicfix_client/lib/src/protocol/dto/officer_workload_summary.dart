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

abstract class OfficerWorkloadSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OfficerWorkloadSummary._({
    required this.officerId,
    required this.userProfileId,
    required this.fullName,
    required this.designation,
    required this.cityId,
    required this.departmentId,
    required this.maxActiveComplaints,
    required this.activeComplaintCount,
    required this.resolvedComplaintCount,
    required this.workloadRatio,
    required this.isAvailable,
    required this.isActive,
    required this.coveredWardIds,
    this.lastAssignedAt,
  });

  factory OfficerWorkloadSummary({
    required int officerId,
    required int userProfileId,
    required String fullName,
    required String designation,
    required int cityId,
    required int departmentId,
    required int maxActiveComplaints,
    required int activeComplaintCount,
    required int resolvedComplaintCount,
    required double workloadRatio,
    required bool isAvailable,
    required bool isActive,
    required List<int> coveredWardIds,
    DateTime? lastAssignedAt,
  }) = _OfficerWorkloadSummaryImpl;

  factory OfficerWorkloadSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OfficerWorkloadSummary(
      officerId: jsonSerialization['officerId'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      fullName: jsonSerialization['fullName'] as String,
      designation: jsonSerialization['designation'] as String,
      cityId: jsonSerialization['cityId'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      maxActiveComplaints: jsonSerialization['maxActiveComplaints'] as int,
      activeComplaintCount: jsonSerialization['activeComplaintCount'] as int,
      resolvedComplaintCount:
          jsonSerialization['resolvedComplaintCount'] as int,
      workloadRatio: (jsonSerialization['workloadRatio'] as num).toDouble(),
      isAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAvailable'],
      ),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      coveredWardIds: _iqnny6r3.Protocol().deserialize<List<int>>(
        jsonSerialization['coveredWardIds'],
      ),
      lastAssignedAt: jsonSerialization['lastAssignedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAssignedAt'],
            ),
    );
  }

  int officerId;

  int userProfileId;

  String fullName;

  String designation;

  int cityId;

  int departmentId;

  int maxActiveComplaints;

  int activeComplaintCount;

  int resolvedComplaintCount;

  double workloadRatio;

  bool isAvailable;

  bool isActive;

  List<int> coveredWardIds;

  DateTime? lastAssignedAt;

  /// Returns a shallow copy of this [OfficerWorkloadSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OfficerWorkloadSummary copyWith({
    int? officerId,
    int? userProfileId,
    String? fullName,
    String? designation,
    int? cityId,
    int? departmentId,
    int? maxActiveComplaints,
    int? activeComplaintCount,
    int? resolvedComplaintCount,
    double? workloadRatio,
    bool? isAvailable,
    bool? isActive,
    List<int>? coveredWardIds,
    DateTime? lastAssignedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfficerWorkloadSummary',
      'officerId': officerId,
      'userProfileId': userProfileId,
      'fullName': fullName,
      'designation': designation,
      'cityId': cityId,
      'departmentId': departmentId,
      'maxActiveComplaints': maxActiveComplaints,
      'activeComplaintCount': activeComplaintCount,
      'resolvedComplaintCount': resolvedComplaintCount,
      'workloadRatio': workloadRatio,
      'isAvailable': isAvailable,
      'isActive': isActive,
      'coveredWardIds': coveredWardIds.toJson(),
      if (lastAssignedAt != null) 'lastAssignedAt': lastAssignedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfficerWorkloadSummary',
      'officerId': officerId,
      'userProfileId': userProfileId,
      'fullName': fullName,
      'designation': designation,
      'cityId': cityId,
      'departmentId': departmentId,
      'maxActiveComplaints': maxActiveComplaints,
      'activeComplaintCount': activeComplaintCount,
      'resolvedComplaintCount': resolvedComplaintCount,
      'workloadRatio': workloadRatio,
      'isAvailable': isAvailable,
      'isActive': isActive,
      'coveredWardIds': coveredWardIds.toJson(),
      if (lastAssignedAt != null) 'lastAssignedAt': lastAssignedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OfficerWorkloadSummaryImpl extends OfficerWorkloadSummary {
  _OfficerWorkloadSummaryImpl({
    required int officerId,
    required int userProfileId,
    required String fullName,
    required String designation,
    required int cityId,
    required int departmentId,
    required int maxActiveComplaints,
    required int activeComplaintCount,
    required int resolvedComplaintCount,
    required double workloadRatio,
    required bool isAvailable,
    required bool isActive,
    required List<int> coveredWardIds,
    DateTime? lastAssignedAt,
  }) : super._(
         officerId: officerId,
         userProfileId: userProfileId,
         fullName: fullName,
         designation: designation,
         cityId: cityId,
         departmentId: departmentId,
         maxActiveComplaints: maxActiveComplaints,
         activeComplaintCount: activeComplaintCount,
         resolvedComplaintCount: resolvedComplaintCount,
         workloadRatio: workloadRatio,
         isAvailable: isAvailable,
         isActive: isActive,
         coveredWardIds: coveredWardIds,
         lastAssignedAt: lastAssignedAt,
       );

  /// Returns a shallow copy of this [OfficerWorkloadSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OfficerWorkloadSummary copyWith({
    int? officerId,
    int? userProfileId,
    String? fullName,
    String? designation,
    int? cityId,
    int? departmentId,
    int? maxActiveComplaints,
    int? activeComplaintCount,
    int? resolvedComplaintCount,
    double? workloadRatio,
    bool? isAvailable,
    bool? isActive,
    List<int>? coveredWardIds,
    DateTime? lastAssignedAt = const _isc.$UndefinedDateTime(),
  }) {
    return OfficerWorkloadSummary(
      officerId: officerId ?? this.officerId,
      userProfileId: userProfileId ?? this.userProfileId,
      fullName: fullName ?? this.fullName,
      designation: designation ?? this.designation,
      cityId: cityId ?? this.cityId,
      departmentId: departmentId ?? this.departmentId,
      maxActiveComplaints: maxActiveComplaints ?? this.maxActiveComplaints,
      activeComplaintCount: activeComplaintCount ?? this.activeComplaintCount,
      resolvedComplaintCount:
          resolvedComplaintCount ?? this.resolvedComplaintCount,
      workloadRatio: workloadRatio ?? this.workloadRatio,
      isAvailable: isAvailable ?? this.isAvailable,
      isActive: isActive ?? this.isActive,
      coveredWardIds:
          coveredWardIds ?? this.coveredWardIds.map((e0) => e0).toList(),
      lastAssignedAt: lastAssignedAt is _isc.UndefinedSentinel
          ? this.lastAssignedAt
          : lastAssignedAt,
    );
  }
}
