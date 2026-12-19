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
import '../severity_level.dart' as _i32jr0v4;

abstract class PriorityBreakdown
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PriorityBreakdown._({
    required this.effectiveSeverity,
    required this.severityBaseScore,
    required this.independentReportCount,
    required this.independentReportPoints,
    required this.publicImpactPoints,
    required this.waitingTimePoints,
    required this.totalScore,
  });

  factory PriorityBreakdown({
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required int severityBaseScore,
    required int independentReportCount,
    required int independentReportPoints,
    required int publicImpactPoints,
    required int waitingTimePoints,
    required int totalScore,
  }) = _PriorityBreakdownImpl;

  factory PriorityBreakdown.fromJson(Map<String, dynamic> jsonSerialization) {
    return PriorityBreakdown(
      effectiveSeverity: _i32jr0v4.SeverityLevel.fromJson(
        (jsonSerialization['effectiveSeverity'] as String),
      ),
      severityBaseScore: jsonSerialization['severityBaseScore'] as int,
      independentReportCount:
          jsonSerialization['independentReportCount'] as int,
      independentReportPoints:
          jsonSerialization['independentReportPoints'] as int,
      publicImpactPoints: jsonSerialization['publicImpactPoints'] as int,
      waitingTimePoints: jsonSerialization['waitingTimePoints'] as int,
      totalScore: jsonSerialization['totalScore'] as int,
    );
  }

  _i32jr0v4.SeverityLevel effectiveSeverity;

  int severityBaseScore;

  int independentReportCount;

  int independentReportPoints;

  int publicImpactPoints;

  int waitingTimePoints;

  int totalScore;

  /// Returns a shallow copy of this [PriorityBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PriorityBreakdown copyWith({
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    int? severityBaseScore,
    int? independentReportCount,
    int? independentReportPoints,
    int? publicImpactPoints,
    int? waitingTimePoints,
    int? totalScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PriorityBreakdown',
      'effectiveSeverity': effectiveSeverity.toJson(),
      'severityBaseScore': severityBaseScore,
      'independentReportCount': independentReportCount,
      'independentReportPoints': independentReportPoints,
      'publicImpactPoints': publicImpactPoints,
      'waitingTimePoints': waitingTimePoints,
      'totalScore': totalScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PriorityBreakdown',
      'effectiveSeverity': effectiveSeverity.toJson(),
      'severityBaseScore': severityBaseScore,
      'independentReportCount': independentReportCount,
      'independentReportPoints': independentReportPoints,
      'publicImpactPoints': publicImpactPoints,
      'waitingTimePoints': waitingTimePoints,
      'totalScore': totalScore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PriorityBreakdownImpl extends PriorityBreakdown {
  _PriorityBreakdownImpl({
    required _i32jr0v4.SeverityLevel effectiveSeverity,
    required int severityBaseScore,
    required int independentReportCount,
    required int independentReportPoints,
    required int publicImpactPoints,
    required int waitingTimePoints,
    required int totalScore,
  }) : super._(
         effectiveSeverity: effectiveSeverity,
         severityBaseScore: severityBaseScore,
         independentReportCount: independentReportCount,
         independentReportPoints: independentReportPoints,
         publicImpactPoints: publicImpactPoints,
         waitingTimePoints: waitingTimePoints,
         totalScore: totalScore,
       );

  /// Returns a shallow copy of this [PriorityBreakdown]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PriorityBreakdown copyWith({
    _i32jr0v4.SeverityLevel? effectiveSeverity,
    int? severityBaseScore,
    int? independentReportCount,
    int? independentReportPoints,
    int? publicImpactPoints,
    int? waitingTimePoints,
    int? totalScore,
  }) {
    return PriorityBreakdown(
      effectiveSeverity: effectiveSeverity ?? this.effectiveSeverity,
      severityBaseScore: severityBaseScore ?? this.severityBaseScore,
      independentReportCount:
          independentReportCount ?? this.independentReportCount,
      independentReportPoints:
          independentReportPoints ?? this.independentReportPoints,
      publicImpactPoints: publicImpactPoints ?? this.publicImpactPoints,
      waitingTimePoints: waitingTimePoints ?? this.waitingTimePoints,
      totalScore: totalScore ?? this.totalScore,
    );
  }
}
