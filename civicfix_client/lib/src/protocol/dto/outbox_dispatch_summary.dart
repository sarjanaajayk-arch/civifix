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

abstract class OutboxDispatchSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OutboxDispatchSummary._({
    required this.attempted,
    required this.delivered,
    required this.failed,
    required this.skipped,
  });

  factory OutboxDispatchSummary({
    required int attempted,
    required int delivered,
    required int failed,
    required int skipped,
  }) = _OutboxDispatchSummaryImpl;

  factory OutboxDispatchSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return OutboxDispatchSummary(
      attempted: jsonSerialization['attempted'] as int,
      delivered: jsonSerialization['delivered'] as int,
      failed: jsonSerialization['failed'] as int,
      skipped: jsonSerialization['skipped'] as int,
    );
  }

  int attempted;

  int delivered;

  int failed;

  int skipped;

  /// Returns a shallow copy of this [OutboxDispatchSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OutboxDispatchSummary copyWith({
    int? attempted,
    int? delivered,
    int? failed,
    int? skipped,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OutboxDispatchSummary',
      'attempted': attempted,
      'delivered': delivered,
      'failed': failed,
      'skipped': skipped,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OutboxDispatchSummary',
      'attempted': attempted,
      'delivered': delivered,
      'failed': failed,
      'skipped': skipped,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OutboxDispatchSummaryImpl extends OutboxDispatchSummary {
  _OutboxDispatchSummaryImpl({
    required int attempted,
    required int delivered,
    required int failed,
    required int skipped,
  }) : super._(
         attempted: attempted,
         delivered: delivered,
         failed: failed,
         skipped: skipped,
       );

  /// Returns a shallow copy of this [OutboxDispatchSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OutboxDispatchSummary copyWith({
    int? attempted,
    int? delivered,
    int? failed,
    int? skipped,
  }) {
    return OutboxDispatchSummary(
      attempted: attempted ?? this.attempted,
      delivered: delivered ?? this.delivered,
      failed: failed ?? this.failed,
      skipped: skipped ?? this.skipped,
    );
  }
}
