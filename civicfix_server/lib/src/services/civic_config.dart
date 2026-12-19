import 'dart:io';

/// Environment-driven configuration for CivicFix integrations.
///
/// Secrets are never hardcoded here. Read them from environment variables or
/// Serverpod `config/passwords.yaml`.
class CivicConfig {
  CivicConfig({
    required this.n8nEnabled,
    required this.n8nWebhookUrl,
    required this.n8nWebhookSecret,
    required this.n8nCallbackSecret,
    required this.n8nTimeoutSeconds,
    required this.n8nCallbackToleranceSeconds,
    this.aiLowConfidenceThreshold = 0.65,
  });

  final bool n8nEnabled;
  final String? n8nWebhookUrl;
  final String? n8nWebhookSecret;
  final String? n8nCallbackSecret;
  final int n8nTimeoutSeconds;
  final int n8nCallbackToleranceSeconds;
  final double aiLowConfidenceThreshold;

  factory CivicConfig.fromEnvironment([Map<String, String>? env]) {
    final map = env ?? Platform.environment;

    bool parseBool(String? value, {bool fallback = false}) {
      if (value == null) return fallback;
      final normalized = value.trim().toLowerCase();
      return normalized == 'true' || normalized == '1' || normalized == 'yes';
    }

    int parseInt(String? value, {required int fallback, int min = 1}) {
      final parsed = int.tryParse(value?.trim() ?? '');
      if (parsed == null || parsed < min) return fallback;
      return parsed;
    }

    double parseDouble(
      String? value, {
      required double fallback,
      double min = 0.0,
      double max = 1.0,
    }) {
      final parsed = double.tryParse(value?.trim() ?? '');
      if (parsed == null || parsed < min || parsed > max) return fallback;
      return parsed;
    }

    String? clean(String? value) {
      final trimmed = value?.trim();
      if (trimmed == null || trimmed.isEmpty) return null;
      return trimmed;
    }

    return CivicConfig(
      n8nEnabled: parseBool(map['N8N_ENABLED'], fallback: false),
      n8nWebhookUrl: clean(map['N8N_WEBHOOK_URL']),
      n8nWebhookSecret: clean(map['N8N_WEBHOOK_SECRET']),
      n8nCallbackSecret: clean(map['N8N_CALLBACK_SECRET']),
      n8nTimeoutSeconds: parseInt(
        map['N8N_TIMEOUT_SECONDS'],
        fallback: 10,
        min: 1,
      ),
      n8nCallbackToleranceSeconds: parseInt(
        map['N8N_CALLBACK_TOLERANCE_SECONDS'],
        fallback: 300,
        min: 10,
      ),
      aiLowConfidenceThreshold: parseDouble(
        map['AI_LOW_CONFIDENCE_THRESHOLD'],
        fallback: 0.65,
      ),
    );
  }

  /// Whether outbound n8n webhook dispatch is fully configured.
  bool get canDispatchN8n =>
      n8nEnabled && n8nWebhookUrl != null && n8nWebhookSecret != null;

  /// Whether inbound n8n callbacks can be verified safely.
  bool get canVerifyCallbacks => n8nCallbackSecret != null;
}
