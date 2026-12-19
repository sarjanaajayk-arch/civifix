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

abstract class SlaMonitorSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SlaMonitorSummary._({
    required this.scannedCount,
    required this.warningEventsCreated,
    required this.breachEventsCreated,
    required this.escalationEventsCreated,
  });

  factory SlaMonitorSummary({
    required int scannedCount,
    required int warningEventsCreated,
    required int breachEventsCreated,
    required int escalationEventsCreated,
  }) = _SlaMonitorSummaryImpl;

  factory SlaMonitorSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return SlaMonitorSummary(
      scannedCount: jsonSerialization['scannedCount'] as int,
      warningEventsCreated: jsonSerialization['warningEventsCreated'] as int,
      breachEventsCreated: jsonSerialization['breachEventsCreated'] as int,
      escalationEventsCreated:
          jsonSerialization['escalationEventsCreated'] as int,
    );
  }

  int scannedCount;

  int warningEventsCreated;

  int breachEventsCreated;

  int escalationEventsCreated;

  /// Returns a shallow copy of this [SlaMonitorSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SlaMonitorSummary copyWith({
    int? scannedCount,
    int? warningEventsCreated,
    int? breachEventsCreated,
    int? escalationEventsCreated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SlaMonitorSummary',
      'scannedCount': scannedCount,
      'warningEventsCreated': warningEventsCreated,
      'breachEventsCreated': breachEventsCreated,
      'escalationEventsCreated': escalationEventsCreated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SlaMonitorSummary',
      'scannedCount': scannedCount,
      'warningEventsCreated': warningEventsCreated,
      'breachEventsCreated': breachEventsCreated,
      'escalationEventsCreated': escalationEventsCreated,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SlaMonitorSummaryImpl extends SlaMonitorSummary {
  _SlaMonitorSummaryImpl({
    required int scannedCount,
    required int warningEventsCreated,
    required int breachEventsCreated,
    required int escalationEventsCreated,
  }) : super._(
         scannedCount: scannedCount,
         warningEventsCreated: warningEventsCreated,
         breachEventsCreated: breachEventsCreated,
         escalationEventsCreated: escalationEventsCreated,
       );

  /// Returns a shallow copy of this [SlaMonitorSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SlaMonitorSummary copyWith({
    int? scannedCount,
    int? warningEventsCreated,
    int? breachEventsCreated,
    int? escalationEventsCreated,
  }) {
    return SlaMonitorSummary(
      scannedCount: scannedCount ?? this.scannedCount,
      warningEventsCreated: warningEventsCreated ?? this.warningEventsCreated,
      breachEventsCreated: breachEventsCreated ?? this.breachEventsCreated,
      escalationEventsCreated:
          escalationEventsCreated ?? this.escalationEventsCreated,
    );
  }
}
