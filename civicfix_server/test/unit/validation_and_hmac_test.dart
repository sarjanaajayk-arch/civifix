import 'package:civicfix_server/src/generated/protocol.dart';
import 'package:civicfix_server/src/services/civic_config.dart';
import 'package:civicfix_server/src/services/crypto_utils.dart';
import 'package:civicfix_server/src/services/n8n_callback_service.dart';
import 'package:civicfix_server/src/services/validation_service.dart';
import 'package:test/test.dart';

void main() {
  group('CivicCrypto (RFC 2104 HMAC-SHA256)', () {
    test('matches known SHA-256 and HMAC-SHA256 test vectors', () {
      expect(
        CivicCrypto.sha256Hex('abc'),
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
      expect(
        CivicCrypto.hmacSha256Hex(
          'key',
          'The quick brown fox jumps over the lazy dog',
        ),
        'f7bc83f430538424b13298e6aa6fb143ef4d59a14946175997479dbc2d1a3cd8',
      );
    });

    test('verifies valid webhook signatures and rejects tampered payloads', () {
      final secret = 'test-webhook-secret';
      final ts = '1766140000';
      final eventId = 'evt-123';
      final body = '{"complaintId":42}';

      final sig = CivicCrypto.signWebhook(
        secret: secret,
        timestamp: ts,
        eventId: eventId,
        rawBody: body,
      );

      expect(
        CivicCrypto.verifyWebhookSignature(
          secret: secret,
          timestamp: ts,
          eventId: eventId,
          rawBody: body,
          providedSignature: sig,
        ),
        isTrue,
      );
      expect(
        CivicCrypto.verifyWebhookSignature(
          secret: secret,
          timestamp: ts,
          eventId: eventId,
          rawBody: '{"complaintId":99}',
          providedSignature: sig,
        ),
        isFalse,
      );
    });

    test('rejects expired timestamps in verifyRequestAuth', () {
      final now = DateTime.utc(2026, 12, 19, 12, 0);
      final staleTs =
          ((now.subtract(const Duration(minutes: 15)).millisecondsSinceEpoch) ~/
                  1000)
              .toString();
      final body = '{"complaintId":1}';
      final sig = CivicCrypto.signWebhook(
        secret: 'cb-secret',
        timestamp: staleTs,
        eventId: 'evt-stale',
        rawBody: body,
      );

      final failure = N8nCallbackService.verifyRequestAuth(
        config: CivicConfig(
          n8nEnabled: true,
          n8nWebhookUrl: 'http://localhost:5678/webhook/civicfix',
          n8nWebhookSecret: 'wh-secret',
          n8nCallbackSecret: 'cb-secret',
          n8nTimeoutSeconds: 10,
          n8nCallbackToleranceSeconds: 300,
        ),
        timestampHeader: staleTs,
        signatureHeader: sig,
        eventIdHeader: 'evt-stale',
        rawBody: body,
        now: now,
      );

      expect(failure, isNotNull);
      expect(failure!.statusCode, 401);
      expect(failure.body['error'], 'timestamp_out_of_range');
    });
  });

  group('ValidationService', () {
    test('rejects invalid coordinates', () {
      expect(
        () => ValidationService.validateCoordinates(95, 78),
        throwsA(isA<CivicException>()),
      );
      expect(
        () => ValidationService.validateCoordinates(17.4, 200),
        throwsA(isA<CivicException>()),
      );
      expect(
        () => ValidationService.validateCoordinates(17.43, 78.40),
        returnsNormally,
      );
    });

    test(
      'rejects rejection without meaningful reason and resolution without notes/evidence',
      () {
        expect(
          () => ValidationService.validateTransition(
            from: ComplaintStatus.submitted,
            to: ComplaintStatus.rejected,
            reason: 'no',
          ),
          throwsA(isA<CivicException>()),
        );
        expect(
          () => ValidationService.validateTransition(
            from: ComplaintStatus.inProgress,
            to: ComplaintStatus.resolved,
          ),
          throwsA(isA<CivicException>()),
        );
        expect(
          () => ValidationService.validateTransition(
            from: ComplaintStatus.inProgress,
            to: ComplaintStatus.resolved,
            hasResolutionEvidence: true,
          ),
          returnsNormally,
        );
      },
    );

    test('rejects invalid lifecycle transition', () {
      expect(
        () => ValidationService.validateTransition(
          from: ComplaintStatus.submitted,
          to: ComplaintStatus.resolved,
          resolutionNotes: 'Done quickly',
        ),
        throwsA(isA<CivicException>()),
      );
    });
  });
}
