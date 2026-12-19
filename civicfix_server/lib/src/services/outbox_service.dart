import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'civic_config.dart';
import 'crypto_utils.dart';

/// Reliable transactional outbox for outbound n8n integration events.
///
/// Events are persisted in `n8n_outbox_event` inside the caller's database
/// transaction. Dispatching runs with bounded HTTP timeouts, HMAC-SHA256
/// signatures, and exponential backoff retries.
class OutboxService {
  OutboxService._();

  static const int schemaVersion = 1;
  static const String sourceName = 'civicfix-server';

  /// Supported outbound event types.
  static const String complaintCreated = 'complaint.created';
  static const String complaintAnalysisRequested =
      'complaint.analysis.requested';
  static const String complaintAnalysisCompleted =
      'complaint.analysis.completed';
  static const String complaintAssignmentRequested =
      'complaint.assignment.requested';
  static const String complaintAssignmentCompleted =
      'complaint.assignment.completed';
  static const String complaintStatusChanged = 'complaint.status.changed';
  static const String complaintSlaWarning = 'complaint.sla.warning';
  static const String complaintSlaBreached = 'complaint.sla.breached';
  static const String complaintEscalated = 'complaint.escalated';
  static const String citizenNotificationRequested =
      'citizen.notification.requested';

  /// Builds the canonical v1 event envelope JSON without unnecessary PII.
  static String buildEnvelopeJson({
    required String eventId,
    required String eventType,
    required DateTime occurredAt,
    required Map<String, dynamic> data,
  }) {
    final envelope = <String, dynamic>{
      'schemaVersion': schemaVersion,
      'eventId': eventId,
      'eventType': eventType,
      'occurredAt': occurredAt.toUtc().toIso8601String(),
      'source': sourceName,
      'data': data,
    };
    return jsonEncode(envelope);
  }

  /// Enqueues an event inside the current transaction (or standalone if null).
  static Future<N8nOutboxEvent> enqueue(
    Session session, {
    required String eventType,
    required String aggregateType,
    required String aggregateId,
    required Map<String, dynamic> data,
    String? eventId,
    int maxAttempts = 5,
    Transaction? transaction,
  }) async {
    final now = DateTime.now().toUtc();
    final resolvedEventId = eventId ?? const Uuid().v4();
    final payloadJson = buildEnvelopeJson(
      eventId: resolvedEventId,
      eventType: eventType,
      occurredAt: now,
      data: data,
    );

    return N8nOutboxEvent.db.insertRow(
      session,
      N8nOutboxEvent(
        eventId: resolvedEventId,
        eventType: eventType,
        aggregateType: aggregateType,
        aggregateId: aggregateId,
        payloadJson: payloadJson,
        deliveryStatus: OutboxDeliveryStatus.pending,
        attemptCount: 0,
        maxAttempts: maxAttempts,
        createdAt: now,
        nextAttemptAt: now,
      ),
      transaction: transaction,
    );
  }

  /// Builds non-PII complaint event payload data.
  static Map<String, dynamic> complaintEventData(
    Complaint complaint, {
    List<String> attachmentReferences = const <String>[],
    Map<String, dynamic>? extra,
  }) {
    return <String, dynamic>{
      'complaintId': complaint.id,
      'trackingCode': complaint.trackingCode,
      'cityId': complaint.cityId,
      'departmentId': complaint.departmentId,
      'wardId': complaint.wardId,
      'title': complaint.title,
      'description': complaint.description,
      'issueCategory': complaint.issueCategory,
      'latitude': complaint.latitude,
      'longitude': complaint.longitude,
      'address': complaint.address,
      'reportedSeverity': complaint.reportedSeverity.name,
      'verifiedSeverity': complaint.verifiedSeverity?.name,
      'status': complaint.status.name,
      'priorityScore': complaint.priorityScore,
      'assignedOfficerId': complaint.assignedOfficerId,
      'attachmentReferences': attachmentReferences,
      ...?extra,
    };
  }

  /// Dispatches pending/retry-eligible outbox events to n8n.
  ///
  /// Never throws on webhook failures — records failure metadata and schedules
  /// exponential backoff retry so citizen requests are never lost.
  static Future<OutboxDispatchSummary> dispatchPending(
    Session session, {
    CivicConfig? config,
    int limit = 25,
    Future<({int statusCode, String body})> Function({
      required Uri url,
      required Map<String, String> headers,
      required String body,
      required Duration timeout,
    })?
    httpPoster,
    DateTime? now,
  }) async {
    final effectiveConfig = config ?? CivicConfig.fromEnvironment();
    if (!effectiveConfig.canDispatchN8n) {
      return OutboxDispatchSummary(
        attempted: 0,
        delivered: 0,
        failed: 0,
        skipped: 0,
      );
    }

    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();
    final candidates = await N8nOutboxEvent.db.find(
      session,
      where: (t) =>
          (t.deliveryStatus.equals(OutboxDeliveryStatus.pending) |
              t.deliveryStatus.equals(OutboxDeliveryStatus.failed)) &
          ((t.nextAttemptAt <= referenceNow) | t.nextAttemptAt.equals(null)),
      orderBy: (t) => t.createdAt,
      limit: limit,
    );

    var attempted = 0;
    var delivered = 0;
    var failed = 0;
    var skipped = 0;

    final webhookUri = Uri.parse(effectiveConfig.n8nWebhookUrl!);
    final timeout = Duration(seconds: effectiveConfig.n8nTimeoutSeconds);
    final poster = httpPoster ?? _defaultHttpPost;

    for (final event in candidates) {
      if (event.attemptCount >= event.maxAttempts) {
        skipped++;
        continue;
      }

      attempted++;
      final attemptNumber = event.attemptCount + 1;
      final timestamp = (referenceNow.millisecondsSinceEpoch ~/ 1000)
          .toString();
      final signature = CivicCrypto.signWebhook(
        secret: effectiveConfig.n8nWebhookSecret!,
        timestamp: timestamp,
        eventId: event.eventId,
        rawBody: event.payloadJson,
      );

      final headers = <String, String>{
        'Content-Type': 'application/json; charset=utf-8',
        'X-CivicFix-Timestamp': timestamp,
        'X-CivicFix-Event-Id': event.eventId,
        'X-CivicFix-Event-Type': event.eventType,
        'X-CivicFix-Signature': signature,
      };

      try {
        final response = await poster(
          url: webhookUri,
          headers: headers,
          body: event.payloadJson,
          timeout: timeout,
        );

        if (response.statusCode >= 200 && response.statusCode < 300) {
          await N8nOutboxEvent.db.updateRow(
            session,
            event.copyWith(
              deliveryStatus: OutboxDeliveryStatus.delivered,
              attemptCount: attemptNumber,
              lastAttemptAt: referenceNow,
              deliveredAt: referenceNow,
              nextAttemptAt: null,
              lastError: null,
            ),
          );
          delivered++;
        } else {
          final errorText =
              'HTTP ${response.statusCode}: ${_truncate(response.body, 400)}';
          await _markFailed(
            session,
            event: event,
            attemptNumber: attemptNumber,
            now: referenceNow,
            error: errorText,
          );
          failed++;
        }
      } catch (e) {
        await _markFailed(
          session,
          event: event,
          attemptNumber: attemptNumber,
          now: referenceNow,
          error: _truncate(e.toString(), 400),
        );
        failed++;
      }
    }

    return OutboxDispatchSummary(
      attempted: attempted,
      delivered: delivered,
      failed: failed,
      skipped: skipped,
    );
  }

  /// Resets selected failed events back to pending for manual retry.
  static Future<int> resetFailedEvents(
    Session session, {
    List<String>? eventIds,
    int limit = 100,
  }) async {
    final now = DateTime.now().toUtc();
    final rows = await N8nOutboxEvent.db.find(
      session,
      where: (t) {
        final failedOnly = t.deliveryStatus.equals(OutboxDeliveryStatus.failed);
        if (eventIds != null && eventIds.isNotEmpty) {
          return failedOnly & t.eventId.inSet(eventIds.toSet());
        }
        return failedOnly;
      },
      orderBy: (t) => t.createdAt,
      limit: limit,
    );

    for (final row in rows) {
      await N8nOutboxEvent.db.updateRow(
        session,
        row.copyWith(
          deliveryStatus: OutboxDeliveryStatus.pending,
          attemptCount: 0,
          nextAttemptAt: now,
          lastError: null,
        ),
      );
    }
    return rows.length;
  }

  static Future<void> _markFailed(
    Session session, {
    required N8nOutboxEvent event,
    required int attemptNumber,
    required DateTime now,
    required String error,
  }) async {
    final backoffSeconds = (30 * (1 << (attemptNumber - 1).clamp(0, 6))).clamp(
      30,
      3600,
    );
    await N8nOutboxEvent.db.updateRow(
      session,
      event.copyWith(
        deliveryStatus: OutboxDeliveryStatus.failed,
        attemptCount: attemptNumber,
        lastAttemptAt: now,
        nextAttemptAt: attemptNumber >= event.maxAttempts
            ? null
            : now.add(Duration(seconds: backoffSeconds)),
        lastError: error,
      ),
    );
  }

  static Future<({int statusCode, String body})> _defaultHttpPost({
    required Uri url,
    required Map<String, String> headers,
    required String body,
    required Duration timeout,
  }) async {
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.postUrl(url).timeout(timeout);
      headers.forEach(request.headers.set);
      final encoded = utf8.encode(body);
      request.contentLength = encoded.length;
      request.add(encoded);
      final response = await request.close().timeout(timeout);
      final responseBody = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return (statusCode: response.statusCode, body: responseBody);
    } finally {
      client.close(force: true);
    }
  }

  static String _truncate(String value, int maxLen) =>
      value.length <= maxLen ? value : value.substring(0, maxLen);
}
