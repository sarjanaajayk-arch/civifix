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
import 'outbox_delivery_status.dart' as _ibyj0o2w;

abstract class N8nOutboxEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  N8nOutboxEvent._({
    this.id,
    required this.eventId,
    required this.eventType,
    required this.aggregateType,
    required this.aggregateId,
    required this.payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    this.lastAttemptAt,
    this.nextAttemptAt,
    this.deliveredAt,
    this.lastError,
  }) : deliveryStatus =
           deliveryStatus ?? _ibyj0o2w.OutboxDeliveryStatus.pending,
       attemptCount = attemptCount ?? 0,
       maxAttempts = maxAttempts ?? 5,
       createdAt = createdAt ?? DateTime.now();

  factory N8nOutboxEvent({
    int? id,
    required String eventId,
    required String eventType,
    required String aggregateType,
    required String aggregateId,
    required String payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt,
    DateTime? nextAttemptAt,
    DateTime? deliveredAt,
    String? lastError,
  }) = _N8nOutboxEventImpl;

  factory N8nOutboxEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return N8nOutboxEvent(
      id: jsonSerialization['id'] as int?,
      eventId: jsonSerialization['eventId'] as String,
      eventType: jsonSerialization['eventType'] as String,
      aggregateType: jsonSerialization['aggregateType'] as String,
      aggregateId: jsonSerialization['aggregateId'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      deliveryStatus: jsonSerialization['deliveryStatus'] == null
          ? null
          : _ibyj0o2w.OutboxDeliveryStatus.fromJson(
              (jsonSerialization['deliveryStatus'] as String),
            ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
      maxAttempts: jsonSerialization['maxAttempts'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastAttemptAt: jsonSerialization['lastAttemptAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAttemptAt'],
            ),
      nextAttemptAt: jsonSerialization['nextAttemptAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['nextAttemptAt'],
            ),
      deliveredAt: jsonSerialization['deliveredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['deliveredAt'],
            ),
      lastError: jsonSerialization['lastError'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String eventId;

  String eventType;

  String aggregateType;

  String aggregateId;

  String payloadJson;

  _ibyj0o2w.OutboxDeliveryStatus deliveryStatus;

  int attemptCount;

  int maxAttempts;

  DateTime createdAt;

  DateTime? lastAttemptAt;

  DateTime? nextAttemptAt;

  DateTime? deliveredAt;

  String? lastError;

  /// Returns a shallow copy of this [N8nOutboxEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  N8nOutboxEvent copyWith({
    int? id,
    String? eventId,
    String? eventType,
    String? aggregateType,
    String? aggregateId,
    String? payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt = const _isc.$UndefinedDateTime(),
    DateTime? nextAttemptAt = const _isc.$UndefinedDateTime(),
    DateTime? deliveredAt = const _isc.$UndefinedDateTime(),
    String? lastError,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'N8nOutboxEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'eventType': eventType,
      'aggregateType': aggregateType,
      'aggregateId': aggregateId,
      'payloadJson': payloadJson,
      'deliveryStatus': deliveryStatus.toJson(),
      'attemptCount': attemptCount,
      'maxAttempts': maxAttempts,
      'createdAt': createdAt.toJson(),
      if (lastAttemptAt != null) 'lastAttemptAt': lastAttemptAt?.toJson(),
      if (nextAttemptAt != null) 'nextAttemptAt': nextAttemptAt?.toJson(),
      if (deliveredAt != null) 'deliveredAt': deliveredAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'N8nOutboxEvent',
      if (id != null) 'id': id,
      'eventId': eventId,
      'eventType': eventType,
      'aggregateType': aggregateType,
      'aggregateId': aggregateId,
      'payloadJson': payloadJson,
      'deliveryStatus': deliveryStatus.toJson(),
      'attemptCount': attemptCount,
      'maxAttempts': maxAttempts,
      'createdAt': createdAt.toJson(),
      if (lastAttemptAt != null) 'lastAttemptAt': lastAttemptAt?.toJson(),
      if (nextAttemptAt != null) 'nextAttemptAt': nextAttemptAt?.toJson(),
      if (deliveredAt != null) 'deliveredAt': deliveredAt?.toJson(),
      if (lastError != null) 'lastError': lastError,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _N8nOutboxEventImpl extends N8nOutboxEvent {
  _N8nOutboxEventImpl({
    int? id,
    required String eventId,
    required String eventType,
    required String aggregateType,
    required String aggregateId,
    required String payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt,
    DateTime? nextAttemptAt,
    DateTime? deliveredAt,
    String? lastError,
  }) : super._(
         id: id,
         eventId: eventId,
         eventType: eventType,
         aggregateType: aggregateType,
         aggregateId: aggregateId,
         payloadJson: payloadJson,
         deliveryStatus: deliveryStatus,
         attemptCount: attemptCount,
         maxAttempts: maxAttempts,
         createdAt: createdAt,
         lastAttemptAt: lastAttemptAt,
         nextAttemptAt: nextAttemptAt,
         deliveredAt: deliveredAt,
         lastError: lastError,
       );

  /// Returns a shallow copy of this [N8nOutboxEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  N8nOutboxEvent copyWith({
    Object? id = _Undefined,
    String? eventId,
    String? eventType,
    String? aggregateType,
    String? aggregateId,
    String? payloadJson,
    _ibyj0o2w.OutboxDeliveryStatus? deliveryStatus,
    int? attemptCount,
    int? maxAttempts,
    DateTime? createdAt,
    DateTime? lastAttemptAt = const _isc.$UndefinedDateTime(),
    DateTime? nextAttemptAt = const _isc.$UndefinedDateTime(),
    DateTime? deliveredAt = const _isc.$UndefinedDateTime(),
    Object? lastError = _Undefined,
  }) {
    return N8nOutboxEvent(
      id: id is int? ? id : this.id,
      eventId: eventId ?? this.eventId,
      eventType: eventType ?? this.eventType,
      aggregateType: aggregateType ?? this.aggregateType,
      aggregateId: aggregateId ?? this.aggregateId,
      payloadJson: payloadJson ?? this.payloadJson,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      attemptCount: attemptCount ?? this.attemptCount,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      createdAt: createdAt ?? this.createdAt,
      lastAttemptAt: lastAttemptAt is _isc.UndefinedSentinel
          ? this.lastAttemptAt
          : lastAttemptAt,
      nextAttemptAt: nextAttemptAt is _isc.UndefinedSentinel
          ? this.nextAttemptAt
          : nextAttemptAt,
      deliveredAt: deliveredAt is _isc.UndefinedSentinel
          ? this.deliveredAt
          : deliveredAt,
      lastError: lastError is String? ? lastError : this.lastError,
    );
  }
}
