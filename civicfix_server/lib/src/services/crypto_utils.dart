import 'dart:convert';
import 'dart:typed_data';

/// Zero-dependency SHA-256 and HMAC-SHA256 helpers (FIPS 180-4 / RFC 2104)
/// plus constant-time comparison and header signing utilities for n8n webhooks.
class CivicCrypto {
  CivicCrypto._();

  static const List<int> _k = <int>[
    0x428a2f98,
    0x71374491,
    0xb5c0fbcf,
    0xe9b5dba5,
    0x3956c25b,
    0x59f111f1,
    0x923f82a4,
    0xab1c5ed5,
    0xd807aa98,
    0x12835b01,
    0x243185be,
    0x550c7dc3,
    0x72be5d74,
    0x80deb1fe,
    0x9bdc06a7,
    0xc19bf174,
    0xe49b69c1,
    0xefbe4786,
    0x0fc19dc6,
    0x240ca1cc,
    0x2de92c6f,
    0x4a7484aa,
    0x5cb0a9dc,
    0x76f988da,
    0x983e5152,
    0xa831c66d,
    0xb00327c8,
    0xbf597fc7,
    0xc6e00bf3,
    0xd5a79147,
    0x06ca6351,
    0x14292967,
    0x27b70a85,
    0x2e1b2138,
    0x4d2c6dfc,
    0x53380d13,
    0x650a7354,
    0x766a0abb,
    0x81c2c92e,
    0x92722c85,
    0xa2bfe8a1,
    0xa81a664b,
    0xc24b8b70,
    0xc76c51a3,
    0xd192e819,
    0xd6990624,
    0xf40e3585,
    0x106aa070,
    0x19a4c116,
    0x1e376c08,
    0x2748774c,
    0x34b0bcb5,
    0x391c0cb3,
    0x4ed8aa4a,
    0x5b9cca4f,
    0x682e6ff3,
    0x748f82ee,
    0x78a5636f,
    0x84c87814,
    0x8cc70208,
    0x90befffa,
    0xa4506ceb,
    0xbef9a3f7,
    0xc67178f2,
  ];

  static int _rotr(int x, int n) =>
      ((x & 0xffffffff) >>> n) | ((x << (32 - n)) & 0xffffffff);

  static Uint8List sha256Bytes(List<int> input) {
    final bitLen = input.length * 8;
    final paddedLen = ((input.length + 9 + 63) ~/ 64) * 64;
    final data = Uint8List(paddedLen);
    data.setRange(0, input.length, input);
    data[input.length] = 0x80;

    final view = ByteData.sublistView(data);
    view.setUint32(paddedLen - 8, (bitLen ~/ 0x100000000) & 0xffffffff);
    view.setUint32(paddedLen - 4, bitLen & 0xffffffff);

    var h0 = 0x6a09e667;
    var h1 = 0xbb67ae85;
    var h2 = 0x3c6ef372;
    var h3 = 0xa54ff53a;
    var h4 = 0x510e527f;
    var h5 = 0x9b05688c;
    var h6 = 0x1f83d9ab;
    var h7 = 0x5be0cd19;

    final w = List<int>.filled(64, 0);
    for (var offset = 0; offset < paddedLen; offset += 64) {
      for (var i = 0; i < 16; i++) {
        w[i] = view.getUint32(offset + i * 4);
      }
      for (var i = 16; i < 64; i++) {
        final s0 =
            _rotr(w[i - 15], 7) ^ _rotr(w[i - 15], 18) ^ (w[i - 15] >>> 3);
        final s1 =
            _rotr(w[i - 2], 17) ^ _rotr(w[i - 2], 19) ^ (w[i - 2] >>> 10);
        w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & 0xffffffff;
      }

      var a = h0, b = h1, c = h2, d = h3;
      var e = h4, f = h5, g = h6, h = h7;

      for (var i = 0; i < 64; i++) {
        final s1 = _rotr(e, 6) ^ _rotr(e, 11) ^ _rotr(e, 25);
        final ch = (e & f) ^ ((~e & 0xffffffff) & g);
        final temp1 = (h + s1 + ch + _k[i] + w[i]) & 0xffffffff;
        final s0 = _rotr(a, 2) ^ _rotr(a, 13) ^ _rotr(a, 22);
        final maj = (a & b) ^ (a & c) ^ (b & c);
        final temp2 = (s0 + maj) & 0xffffffff;

        h = g;
        g = f;
        f = e;
        e = (d + temp1) & 0xffffffff;
        d = c;
        c = b;
        b = a;
        a = (temp1 + temp2) & 0xffffffff;
      }

      h0 = (h0 + a) & 0xffffffff;
      h1 = (h1 + b) & 0xffffffff;
      h2 = (h2 + c) & 0xffffffff;
      h3 = (h3 + d) & 0xffffffff;
      h4 = (h4 + e) & 0xffffffff;
      h5 = (h5 + f) & 0xffffffff;
      h6 = (h6 + g) & 0xffffffff;
      h7 = (h7 + h) & 0xffffffff;
    }

    final out = Uint8List(32);
    final outView = ByteData.sublistView(out);
    outView.setUint32(0, h0);
    outView.setUint32(4, h1);
    outView.setUint32(8, h2);
    outView.setUint32(12, h3);
    outView.setUint32(16, h4);
    outView.setUint32(20, h5);
    outView.setUint32(24, h6);
    outView.setUint32(28, h7);
    return out;
  }

  static String sha256Hex(String input) =>
      _toHex(sha256Bytes(utf8.encode(input)));

  static String hmacSha256Hex(String secret, String message) {
    const blockSize = 64;
    var keyBytes = utf8.encode(secret);
    if (keyBytes.length > blockSize) {
      keyBytes = sha256Bytes(keyBytes);
    }
    final key = Uint8List(blockSize);
    key.setRange(0, keyBytes.length, keyBytes);

    final oKeyPad = Uint8List(blockSize);
    final iKeyPad = Uint8List(blockSize);
    for (var i = 0; i < blockSize; i++) {
      oKeyPad[i] = key[i] ^ 0x5c;
      iKeyPad[i] = key[i] ^ 0x36;
    }

    final messageBytes = utf8.encode(message);
    final inner = Uint8List(blockSize + messageBytes.length);
    inner.setRange(0, blockSize, iKeyPad);
    inner.setRange(blockSize, inner.length, messageBytes);
    final innerHash = sha256Bytes(inner);

    final outer = Uint8List(blockSize + innerHash.length);
    outer.setRange(0, blockSize, oKeyPad);
    outer.setRange(blockSize, outer.length, innerHash);
    return _toHex(sha256Bytes(outer));
  }

  /// Signs a CivicFix webhook payload as:
  /// `HMAC-SHA256(secret, "$timestamp.$eventId.$rawBody")`.
  static String signWebhook({
    required String secret,
    required String timestamp,
    required String eventId,
    required String rawBody,
  }) {
    final signingInput = '$timestamp.$eventId.$rawBody';
    return 'sha256=${hmacSha256Hex(secret, signingInput)}';
  }

  /// Constant-time string comparison to avoid timing side channels.
  static bool constantTimeEquals(String a, String b) {
    final bytesA = utf8.encode(a);
    final bytesB = utf8.encode(b);
    if (bytesA.length != bytesB.length) return false;
    var diff = 0;
    for (var i = 0; i < bytesA.length; i++) {
      diff |= bytesA[i] ^ bytesB[i];
    }
    return diff == 0;
  }

  /// Verifies an incoming webhook HMAC signature (`sha256=<hex>` or raw `<hex>`).
  static bool verifyWebhookSignature({
    required String secret,
    required String timestamp,
    required String eventId,
    required String rawBody,
    required String providedSignature,
  }) {
    final expectedPrefixed = signWebhook(
      secret: secret,
      timestamp: timestamp,
      eventId: eventId,
      rawBody: rawBody,
    );
    final normalizedProvided = providedSignature.trim().toLowerCase();
    if (normalizedProvided.startsWith('sha256=')) {
      return constantTimeEquals(expectedPrefixed, normalizedProvided);
    }
    final expectedRaw = expectedPrefixed.substring('sha256='.length);
    return constantTimeEquals(expectedRaw, normalizedProvided);
  }

  /// Checks whether the webhook timestamp is within tolerance seconds of [now].
  /// Accepts Unix epoch seconds or ISO-8601 UTC string.
  static bool isTimestampValid({
    required String timestampHeader,
    required DateTime now,
    int toleranceSeconds = 300,
  }) {
    final trimmed = timestampHeader.trim();
    if (trimmed.isEmpty) return false;

    DateTime? parsed;
    final epochSeconds = int.tryParse(trimmed);
    if (epochSeconds != null) {
      parsed = DateTime.fromMillisecondsSinceEpoch(
        epochSeconds * 1000,
        isUtc: true,
      );
    } else {
      parsed = DateTime.tryParse(trimmed)?.toUtc();
    }
    if (parsed == null) return false;

    final diffSeconds = now.toUtc().difference(parsed).inSeconds.abs();
    return diffSeconds <= toleranceSeconds;
  }

  static String _toHex(Uint8List bytes) {
    final buffer = StringBuffer();
    for (final byte in bytes) {
      buffer.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
