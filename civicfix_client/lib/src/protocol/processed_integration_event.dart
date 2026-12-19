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

abstract class ProcessedIntegrationEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProcessedIntegrationEvent._({
    this.id,
    required this.eventId,
    required this.route,
    required this.payloadHash,
    required this.responseJson,
    DateTime? processedAt,
  }) : processedAt = processedAt ?? DateTime.now();

  factory ProcessedIntegrationEvent({
    int? id,
    required String eventId,
    required String route,
    required String payloadHash,
    required String responseJson,
    DateTime? processedAt,
  }) = _ProcessedIntegrationEventImpl;

  factory ProcessedIntegrationEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProcessedIntegrationEvent(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as String,
      route: jsonSerialization['route'] as String,
      payloadHash: jsonSerialization['payloadHash'] as String,
      responseJson: jsonSerialization['responseJson'] as String,
      processedAt: jsonSerialization['processedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['processedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String eventId;

  String route;

  String payloadHash;

  String responseJson;

  DateTime processedAt;

  /// Returns a shallow copy of this [ProcessedIntegrationEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProcessedIntegrationEvent copyWith({
    int? id,
    String? eventId,
    String? route,
    String? payloadHash,
    String? responseJson,
    DateTime? processedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProcessedIntegrationEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'route': route,
      'payloadHash': payloadHash,
      'responseJson': responseJson,
      'processedAt': processedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProcessedIntegrationEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'route': route,
      'payloadHash': payloadHash,
      'responseJson': responseJson,
      'processedAt': processedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProcessedIntegrationEventImpl extends ProcessedIntegrationEvent {
  _ProcessedIntegrationEventImpl({
    int? id,
    required String eventId,
    required String route,
    required String payloadHash,
    required String responseJson,
    DateTime? processedAt,
  }) : super._(
         id: id,
         eventId: eventId,
         route: route,
         payloadHash: payloadHash,
         responseJson: responseJson,
         processedAt: processedAt,
       );

  /// Returns a shallow copy of this [ProcessedIntegrationEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProcessedIntegrationEvent copyWith({
    Object? id = _Undefined,
    String? eventId,
    String? route,
    String? payloadHash,
    String? responseJson,
    DateTime? processedAt,
  }) {
    return ProcessedIntegrationEvent(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      route: route ?? this.route,
      payloadHash: payloadHash ?? this.payloadHash,
      responseJson: responseJson ?? this.responseJson,
      processedAt: processedAt ?? this.processedAt,
    );
  }
}
