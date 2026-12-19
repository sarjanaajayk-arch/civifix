@Tags(['live_n8n'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:civicfix_server/src/generated/protocol.dart';
import 'package:civicfix_server/src/generated/serverpod.dart';
import 'package:civicfix_server/src/services/civic_config.dart';
import 'package:civicfix_server/src/services/complaint_service.dart';
import 'package:civicfix_server/src/services/n8n_callback_service.dart';
import 'package:civicfix_server/src/services/outbox_service.dart';
import 'package:civicfix_server/src/services/seed_service.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;
import 'package:test/test.dart';

/// Repeatable LIVE end-to-end integration test:
///
/// Running Serverpod (ports 8080/8082) + PostgreSQL (8090) + n8n (5678) + Gemini
/// must already be running. This test:
/// 1. Ensures Hyderabad reference data (`City`, `Department`, `Ward`, `SlaPolicy`)
///    exists via [SeedService.ensureHyderabadDemoData].
/// 2. Creates/reuses a real Serverpod `AuthUser` + `UserProfile` (`citizen`)
///    using `AuthServices.instance.authUsers`.
/// 3. Submits a real complaint through [ComplaintService.createComplaint]
///    (NO direct SQL inserts into `complaint`).
/// 4. Confirms a `complaint.created` row is queued in `n8n_outbox_event`.
/// 5. Waits for the live Serverpod server's `OutboxDispatchFutureCall` to
///    deliver the event to n8n → Gemini → HMAC-signed callback → PostgreSQL.
/// 6. Verifies outbox delivery, AI analysis fields, `aiAnalyzedAt`,
///    `ProcessedIntegrationEvent`, and `AuditLog`.
/// 7. Verifies callback idempotency (if `N8N_CALLBACK_SECRET` is configured in
///    the test shell, or verifies `ProcessedIntegrationEvent` count == 1).
///
/// Run with:
///   dart test -t live_n8n test/integration/n8n_live_e2e_test.dart
void main() {
  test(
    'Given live Serverpod, PostgreSQL, n8n, and Gemini when submitting a citizen complaint then outbox delivers, Gemini analyzes, and callback persists AI results',
    () async {
      // 1. Pre-flight check: verify live Serverpod web health endpoint.
      final health = await _getJson(
        'http://localhost:8082/api/integrations/health',
      );
      expect(health['status'], 'ok');
      expect(
        health['outboundConfigured'],
        isTrue,
        reason:
            'Live Serverpod server must have N8N_ENABLED, N8N_WEBHOOK_URL, and N8N_WEBHOOK_SECRET configured.',
      );
      expect(
        health['callbackAuthConfigured'],
        isTrue,
        reason:
            'Live Serverpod server must have N8N_CALLBACK_SECRET configured.',
      );

      // 2. Connect to the live development PostgreSQL DB via Serverpod without
      //    claiming the running server's ports or starting a competing FutureCall worker.
      final ephemeral = ServerConfig(
        port: 0,
        publicScheme: 'http',
        publicHost: 'localhost',
        publicPort: 0,
      );
      final pod = Serverpod(
        ['--mode', 'development', '--role', 'serverless'],
        configOverride: (config) => config.copyWith(
          apiServer: ephemeral,
          insightsServer: ephemeral,
          webServer: ephemeral,
          futureCallExecutionEnabled: false,
        ),
      );

      pod.initializeAuthServices(
        tokenManagerBuilders: [JwtConfigFromPasswords()],
      );

      await pod.start();
      Session? session;

      try {
        session = await pod.createSession(enableLogging: false);

        // 3. Ensure valid City / Department / Ward / SlaPolicy references exist.
        final hydCity = await SeedService.ensureHyderabadDemoData(session);
        final ward = await Ward.db.findFirstRow(
          session,
          where: (t) =>
              t.cityId.equals(hydCity.id!) &
              t.code.equals('HYD-W095') &
              t.isActive.equals(true),
        );
        final roadsDept = await Department.db.findFirstRow(
          session,
          where: (t) =>
              t.cityId.equals(hydCity.id!) &
              t.code.equals('ROADS') &
              t.isActive.equals(true),
        );
        expect(ward, isNotNull);
        expect(roadsDept, isNotNull);

        // 4. Create a real citizen AuthUser + UserProfile using Serverpod Auth.
        final authUser = await AuthServices.instance.authUsers.create(session);
        final now = DateTime.now().toUtc();
        final citizenProfile = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserIdentifier: authUser.id.toString(),
            fullName: 'E2E Test Citizen',
            role: CivicRole.citizen,
            cityId: hydCity.id,
            wardId: ward!.id,
            isActive: true,
            createdAt: now,
            updatedAt: now,
          ),
        );

        // 5. Submit a realistic complaint through the actual domain service.
        //    Leave departmentId null so AI routing/classification is genuinely tested.
        final clientRequestId =
            'live-e2e-${DateTime.now().toUtc().millisecondsSinceEpoch}';
        final created = await ComplaintService.createComplaint(
          session,
          reporter: citizenProfile,
          request: CreateComplaintRequest(
            clientRequestId: clientRequestId,
            cityId: hydCity.id!,
            wardId: ward.id!,
            departmentId: null,
            title: 'Large open pothole near Jubilee Hills Road 36 junction',
            description:
                'A deep broken road crater filled with rainwater is blocking the left lane near the traffic signal and causing two-wheelers to skid at night.',
            issueCategory: 'pothole',
            reportedSeverity: SeverityLevel.high,
            latitude: 17.4312,
            longitude: 78.4071,
            address: 'Road No. 36, Jubilee Hills, Hyderabad',
          ),
        );

        stdout.writeln(
          'Created complaint id=${created.id}, trackingCode=${created.trackingCode}, cityId=${created.cityId}, wardId=${created.wardId}',
        );

        // 6. Verify transactional outbox queued exactly one `complaint.created` event.
        final outboxEvents = await N8nOutboxEvent.db.find(
          session,
          where: (t) =>
              t.aggregateType.equals('complaint') &
              t.aggregateId.equals(created.id.toString()) &
              t.eventType.equals(OutboxService.complaintCreated),
        );
        expect(outboxEvents, hasLength(1));
        final outboxEvent = outboxEvents.first;
        stdout.writeln(
          'Outbox event queued: eventId=${outboxEvent.eventId}, status=${outboxEvent.deliveryStatus.name}',
        );

        // 7. Wait up to 120s for the live Serverpod FutureCall to dispatch
        //    `complaint.created` → n8n → Gemini → HMAC callback → PostgreSQL.
        N8nOutboxEvent latestOutbox = outboxEvent;
        Complaint? latestComplaint = created;
        final deadline = DateTime.now().toUtc().add(
          const Duration(seconds: 120),
        );

        while (DateTime.now().toUtc().isBefore(deadline)) {
          await Future<void>.delayed(const Duration(seconds: 3));
          latestOutbox = (await N8nOutboxEvent.db.findById(
            session,
            outboxEvent.id!,
          ))!;
          latestComplaint = await Complaint.db.findById(session, created.id!);

          if (latestOutbox.deliveryStatus == OutboxDeliveryStatus.delivered &&
              latestComplaint?.aiAnalyzedAt != null) {
            break;
          }
          if (latestOutbox.deliveryStatus == OutboxDeliveryStatus.failed &&
              latestOutbox.attemptCount >= 1) {
            stdout.writeln(
              'Outbox delivery attempt #${latestOutbox.attemptCount} failed: ${latestOutbox.lastError}',
            );
            break;
          }
        }

        stdout.writeln(
          'Final outbox: status=${latestOutbox.deliveryStatus.name}, attempts=${latestOutbox.attemptCount}, deliveredAt=${latestOutbox.deliveredAt}, lastError=${latestOutbox.lastError}',
        );
        stdout.writeln(
          'Final complaint AI fields: '
          'aiAnalyzedAt=${latestComplaint?.aiAnalyzedAt}, '
          'aiSuggestedCategory=${latestComplaint?.aiSuggestedCategory}, '
          'aiSuggestedSeverity=${latestComplaint?.aiSuggestedSeverity?.name}, '
          'aiSuggestedDepartmentCode=${latestComplaint?.aiSuggestedDepartmentCode}, '
          'departmentId=${latestComplaint?.departmentId}, '
          'aiConfidence=${latestComplaint?.aiConfidence}, '
          'aiSummary=${latestComplaint?.aiSummary}, '
          'aiTagsJson=${latestComplaint?.aiTagsJson}, '
          'aiSuggestedAction=${latestComplaint?.aiSuggestedAction}, '
          'needsManualReview=${latestComplaint?.needsManualReview}, '
          'priorityScore=${latestComplaint?.priorityScore}',
        );

        expect(
          latestOutbox.deliveryStatus,
          OutboxDeliveryStatus.delivered,
          reason:
              'Expected outbox event to be delivered to n8n. Last error: ${latestOutbox.lastError}',
        );
        expect(
          latestComplaint?.aiAnalyzedAt,
          isNotNull,
          reason:
              'Outbox was delivered to n8n, but Serverpod did not receive/persist a valid AI analysis callback within 120s.',
        );
        expect(latestComplaint!.aiSuggestedCategory, isNotNull);
        expect(latestComplaint.aiSuggestedSeverity, isNotNull);
        expect(latestComplaint.aiConfidence, isNotNull);
        expect(latestComplaint.aiSummary, isNotNull);
        expect(latestComplaint.aiTagsJson, isNotNull);

        // 8. Verify audit trail and ProcessedIntegrationEvent record exist.
        final audits = await AuditLog.db.find(
          session,
          where: (t) =>
              t.entityType.equals('complaint') &
              t.entityId.equals(created.id.toString()) &
              t.action.equals('integration.n8n.complaint_analysis'),
        );
        expect(audits, isNotEmpty);

        // 9. Verify callback idempotency directly with the recorded eventId.
        final processed = await ProcessedIntegrationEvent.db.find(
          session,
          where: (t) =>
              t.route.equals('/api/integrations/n8n/complaint-analysis'),
          orderBy: (t) => t.processedAt.desc(),
          limit: 5,
        );
        final matchingProcessed = processed.firstWhere(
          (p) => p.responseJson.contains('"complaintId":${created.id}'),
        );
        final replay = await N8nCallbackService.handleComplaintAnalysis(
          session,
          eventIdHeader: matchingProcessed.eventId,
          rawBody: '{}',
          config: CivicConfig.fromEnvironment(),
        );
        expect(replay.statusCode, 200);
        expect(replay.body['duplicate'], isTrue);
        stdout.writeln(
          'Idempotency verified for callback eventId=${matchingProcessed.eventId}',
        );
      } finally {
        await session?.close();
        await pod.shutdown(exitProcess: false);
      }
    },
    timeout: const Timeout(Duration(seconds: 180)),
  );
}

Future<Map<String, dynamic>> _getJson(String url) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
  try {
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError('HTTP ${response.statusCode} from $url: $body');
    }
    return jsonDecode(body) as Map<String, dynamic>;
  } finally {
    client.close(force: true);
  }
}
