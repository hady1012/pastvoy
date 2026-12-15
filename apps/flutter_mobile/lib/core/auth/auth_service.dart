import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'auth_transport.dart';
import 'password_hash.dart';

/// The only account allowed into the PastVoy demonstration. The username is
/// not a secret; the password is never stored in the app.
const pastVoyAuthorizedUsername = String.fromEnvironment(
  'PASTVOY_AUTH_USERNAME',
  defaultValue: 'HadyAmasha',
);

enum AuthMode {
  /// Credentials are verified by the sign-in server over HTTPS.
  secureServer,

  /// Credentials are verified by the sign-in server, but over plain HTTP to a
  /// loopback/emulator development address. Not production-secure.
  developmentServer,

  /// Clearly labelled demonstration: a password hash supplied at launch is
  /// checked on the device. Not real access control.
  demonstration,

  /// Nothing configured: nobody can sign in.
  unconfigured,
}

enum AuthFailure { invalidCredentials, rateLimited, unavailable, notConfigured }

class AuthException implements Exception {
  const AuthException(this.failure);

  final AuthFailure failure;

  @override
  String toString() => 'AuthException(${failure.name})';
}

@immutable
class AuthSession {
  const AuthSession({
    required this.username,
    required this.mode,
    this.token,
    this.expiresAt,
  });

  final String username;
  final AuthMode mode;

  /// Opaque server token. Kept in memory only; never logged or persisted.
  final String? token;
  final DateTime? expiresAt;

  bool isExpiredAt(DateTime now) =>
      expiresAt != null && !now.isBefore(expiresAt!);

  @override
  String toString() => 'AuthSession(${mode.name})';
}

abstract interface class AuthService {
  AuthMode get mode;

  Future<AuthSession> signIn(String username, String password);

  Future<void> signOut(AuthSession session);
}

/// Course account so the lecturer can run and grade the app with a plain
/// `flutter run`. Username `Hady`, password `1234` (documented in README).
/// NOT a secret and NOT real access control: only a PBKDF2 hash of the
/// password is in the code, but anyone with the build can sign in.
const courseDemoUsername = 'Hady';
const courseDemoCredentialHash =
    r'pbkdf2-sha256$60000$1PgLTSezalY0lZcPcMRxVg$'
    r'emNw8uKGmpNHX71QWAt68nadYpsi3XuIS8nv-qT2Mp8';

/// Picks the sign-in mode from `--dart-define` values. Neither value is a
/// password:
/// - PASTVOY_AUTH_URL: base URL of the sign-in server (services/api).
/// - PASTVOY_DEMO_CREDENTIAL_HASH: PBKDF2 hash for the non-secure demo mode.
///
/// When neither is set and [courseDemoFallback] is true, the course account
/// ([courseDemoUsername] / password `1234`) is used instead of refusing every
/// sign-in, so a grader can open the app without private configuration.
AuthService createConfiguredAuthService({
  String serverUrl = const String.fromEnvironment('PASTVOY_AUTH_URL'),
  String demoCredentialHash = const String.fromEnvironment(
    'PASTVOY_DEMO_CREDENTIAL_HASH',
  ),
  bool courseDemoFallback = false,
  AuthTransport? transport,
}) {
  final server = ServerAuthService.tryCreate(serverUrl, transport: transport);
  if (server != null) return server;
  final hash = PasswordHash.tryParse(demoCredentialHash);
  if (hash != null) return DemoAuthService(hash);
  if (courseDemoFallback) {
    return DemoAuthService(
      PasswordHash.tryParse(courseDemoCredentialHash)!,
      username: courseDemoUsername,
    );
  }
  return const UnconfiguredAuthService();
}

class UnconfiguredAuthService implements AuthService {
  const UnconfiguredAuthService();

  @override
  AuthMode get mode => AuthMode.unconfigured;

  @override
  Future<AuthSession> signIn(String username, String password) async =>
      throw const AuthException(AuthFailure.notConfigured);

  @override
  Future<void> signOut(AuthSession session) async {}
}

class ServerAuthService implements AuthService {
  ServerAuthService._(this.baseUri, this.mode, AuthTransport? transport)
    : _transport = transport ?? AuthTransport.platform();

  final Uri baseUri;
  @override
  final AuthMode mode;
  final AuthTransport _transport;

  static const _developmentHosts = {'localhost', '127.0.0.1', '10.0.2.2'};

  /// HTTPS is required, except for loopback and the Android emulator host
  /// address used during development. Anything else is refused.
  static ServerAuthService? tryCreate(String url, {AuthTransport? transport}) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme == 'https') {
      return ServerAuthService._(uri, AuthMode.secureServer, transport);
    }
    if (uri.scheme == 'http' && _developmentHosts.contains(uri.host)) {
      return ServerAuthService._(uri, AuthMode.developmentServer, transport);
    }
    return null;
  }

  Uri _endpoint(String path) {
    final base = baseUri.path.endsWith('/')
        ? baseUri.path.substring(0, baseUri.path.length - 1)
        : baseUri.path;
    return baseUri.replace(path: '$base$path');
  }

  @override
  Future<AuthSession> signIn(String username, String password) async {
    final AuthHttpResponse response;
    try {
      response = await _transport.postJson(_endpoint('/v1/auth/login'), {
        'username': username,
        'password': password,
      });
    } catch (_) {
      throw const AuthException(AuthFailure.unavailable);
    }
    switch (response.statusCode) {
      case 200:
        try {
          final json = jsonDecode(response.body) as Map<String, dynamic>;
          final token = json['access_token'] as String;
          final expiresIn = (json['expires_in'] as num).toInt();
          return AuthSession(
            username: json['username'] as String,
            mode: mode,
            token: token,
            expiresAt: DateTime.now().add(Duration(seconds: expiresIn)),
          );
        } catch (_) {
          throw const AuthException(AuthFailure.unavailable);
        }
      case 401 || 422:
        throw const AuthException(AuthFailure.invalidCredentials);
      case 429:
        throw const AuthException(AuthFailure.rateLimited);
      case 503:
        throw const AuthException(AuthFailure.notConfigured);
      default:
        throw const AuthException(AuthFailure.unavailable);
    }
  }

  @override
  Future<void> signOut(AuthSession session) async {
    final token = session.token;
    if (token == null) return;
    try {
      await _transport.postJson(
        _endpoint('/v1/auth/logout'),
        const {},
        bearerToken: token,
      );
    } catch (_) {
      // The local session is cleared regardless; the server token expires.
    }
  }
}

/// NOT SECURE. A hash passed with --dart-define is compiled into the app and
/// checked on the device, so anyone holding the build can attack it offline.
/// It exists only so the UI can be demonstrated without the server.
class DemoAuthService implements AuthService {
  DemoAuthService(
    this._hash, {
    DateTime Function()? clock,
    this.username = pastVoyAuthorizedUsername,
  }) : _clock = clock ?? DateTime.now;

  final PasswordHash _hash;

  /// The single username this demo service accepts.
  final String username;
  final DateTime Function() _clock;
  final List<DateTime> _failures = [];

  static const maxFailures = 5;
  static const lockout = Duration(minutes: 1);

  @override
  AuthMode get mode => AuthMode.demonstration;

  @override
  Future<AuthSession> signIn(String username, String password) async {
    final now = _clock();
    _failures.removeWhere((time) => now.difference(time) >= lockout);
    if (_failures.length >= maxFailures) {
      throw const AuthException(AuthFailure.rateLimited);
    }
    final passwordOk = await compute(_matches, (_hash, password));
    final usernameOk = constantTimeEquals(
      utf8.encode(username),
      utf8.encode(this.username),
    );
    if (!(usernameOk && passwordOk)) {
      _failures.add(now);
      throw const AuthException(AuthFailure.invalidCredentials);
    }
    _failures.clear();
    return AuthSession(username: this.username, mode: mode);
  }

  @override
  Future<void> signOut(AuthSession session) async {}
}

bool _matches((PasswordHash, String) input) => input.$1.matches(input.$2);
