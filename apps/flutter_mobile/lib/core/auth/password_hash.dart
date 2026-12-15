import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// PBKDF2-HMAC-SHA256, matching services/api/app/auth.py.
///
/// Only used by the clearly labelled, non-secure demonstration mode. Real
/// access control is done by the sign-in server.
List<int> pbkdf2Sha256(
  List<int> password,
  List<int> salt,
  int iterations,
  int length,
) {
  if (iterations < 1 || length < 1) {
    throw ArgumentError('iterations and length must be positive');
  }
  final hmac = Hmac(sha256, password);
  final output = BytesBuilder(copy: false);
  final blockCount = (length + 31) ~/ 32;
  for (var block = 1; block <= blockCount; block++) {
    final input = Uint8List(salt.length + 4)
      ..setAll(0, salt)
      ..[salt.length] = (block >> 24) & 0xff
      ..[salt.length + 1] = (block >> 16) & 0xff
      ..[salt.length + 2] = (block >> 8) & 0xff
      ..[salt.length + 3] = block & 0xff;
    var u = hmac.convert(input).bytes;
    final t = Uint8List.fromList(u);
    for (var round = 1; round < iterations; round++) {
      u = hmac.convert(u).bytes;
      for (var i = 0; i < t.length; i++) {
        t[i] ^= u[i];
      }
    }
    output.add(t);
  }
  return output.takeBytes().sublist(0, length);
}

/// A `pbkdf2-sha256$<iterations>$<salt>$<digest>` value (base64url, no padding).
class PasswordHash {
  const PasswordHash._(this.iterations, this.salt, this.digest);

  final int iterations;
  final List<int> salt;
  final List<int> digest;

  static PasswordHash? tryParse(String encoded) {
    final parts = encoded.trim().split(r'$');
    if (parts.length != 4 || parts[0] != 'pbkdf2-sha256') return null;
    final iterations = int.tryParse(parts[1]);
    if (iterations == null || iterations < 1 || iterations > 5000000) {
      return null;
    }
    try {
      final salt = base64Url.decode(base64Url.normalize(parts[2]));
      final digest = base64Url.decode(base64Url.normalize(parts[3]));
      if (salt.length < 16 || digest.length != 32) return null;
      return PasswordHash._(iterations, salt, digest);
    } on FormatException {
      return null;
    }
  }

  bool matches(String password) {
    final candidate = pbkdf2Sha256(
      utf8.encode(password),
      salt,
      iterations,
      digest.length,
    );
    return constantTimeEquals(candidate, digest);
  }
}

bool constantTimeEquals(List<int> a, List<int> b) {
  var difference = a.length ^ b.length;
  for (var i = 0; i < a.length && i < b.length; i++) {
    difference |= a[i] ^ b[i];
  }
  return difference == 0;
}
