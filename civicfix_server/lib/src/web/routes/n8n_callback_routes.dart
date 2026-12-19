import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../services/civic_config.dart';
import '../../services/n8n_callback_service.dart';

/// Health probe for the n8n integration surface (no secrets exposed).
class N8nHealthRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final config = CivicConfig.fromEnvironment();
    return Response.ok(
      body: Body.fromString(
        jsonEncode(<String, dynamic>{
          'status': 'ok',
          'service': 'civicfix-n8n-integration',
          'outboundConfigured': config.canDispatchN8n,
          'callbackAuthConfigured': config.canVerifyCallbacks,
          'timestamp': DateTime.now().toUtc().toIso8601String(),
        }),
        mimeType: MimeType.json,
      ),
    );
  }
}

/// POST `/api/integrations/n8n/complaint-analysis`
///
/// Secured with HMAC-SHA256 (`X-CivicFix-Timestamp`, `X-CivicFix-Event-Id`,
/// `X-CivicFix-Signature`). Idempotent per `X-CivicFix-Event-Id`.
class N8nComplaintAnalysisRoute extends Route {
  N8nComplaintAnalysisRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final config = CivicConfig.fromEnvironment();
    final rawBody = await request.readAsString();
    final timestamp = _header(request, 'X-CivicFix-Timestamp');
    final signature = _header(request, 'X-CivicFix-Signature');
    final eventId = _header(request, 'X-CivicFix-Event-Id');

    final authFailure = N8nCallbackService.verifyRequestAuth(
      config: config,
      timestampHeader: timestamp,
      signatureHeader: signature,
      eventIdHeader: eventId,
      rawBody: rawBody,
    );
    if (authFailure != null) {
      return _jsonResponse(authFailure.statusCode, authFailure.body);
    }

    final result = await N8nCallbackService.handleComplaintAnalysis(
      session,
      eventIdHeader: eventId!,
      rawBody: rawBody,
      config: config,
    );
    return _jsonResponse(result.statusCode, result.body);
  }
}

/// POST `/api/integrations/n8n/automation-result`
///
/// Secured with HMAC-SHA256 (`X-CivicFix-Timestamp`, `X-CivicFix-Event-Id`,
/// `X-CivicFix-Signature`). Idempotent per `X-CivicFix-Event-Id`.
class N8nAutomationResultRoute extends Route {
  N8nAutomationResultRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final config = CivicConfig.fromEnvironment();
    final rawBody = await request.readAsString();
    final timestamp = _header(request, 'X-CivicFix-Timestamp');
    final signature = _header(request, 'X-CivicFix-Signature');
    final eventId = _header(request, 'X-CivicFix-Event-Id');

    final authFailure = N8nCallbackService.verifyRequestAuth(
      config: config,
      timestampHeader: timestamp,
      signatureHeader: signature,
      eventIdHeader: eventId,
      rawBody: rawBody,
    );
    if (authFailure != null) {
      return _jsonResponse(authFailure.statusCode, authFailure.body);
    }

    final result = await N8nCallbackService.handleAutomationResult(
      session,
      eventIdHeader: eventId!,
      rawBody: rawBody,
    );
    return _jsonResponse(result.statusCode, result.body);
  }
}

String? _header(Request request, String name) {
  final exact = request.headers[name]?.firstOrNull;
  if (exact != null) return exact;
  return request.headers[name.toLowerCase()]?.firstOrNull;
}

Response _jsonResponse(int statusCode, Map<String, dynamic> body) {
  return Response(
    statusCode,
    body: Body.fromString(
      jsonEncode(body),
      mimeType: MimeType.json,
    ),
  );
}
