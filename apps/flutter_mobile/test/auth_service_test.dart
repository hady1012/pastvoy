import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/core/auth/auth_controller.dart';
import 'package:flutter_mobile/core/auth/auth_service.dart';
import 'package:flutter_mobile/core/auth/auth_transport.dart';
import 'package:flutter_mobile/core/auth/password_hash.dart';

import 'support/test_auth.dart';

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

String _encode(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');

/// Builds a test-only hash in the same format as services/api/hash_password.py.
String _testHash(String password, {int iterations = 1000}) {
  final salt = List<int>.generate(16, (i) => i * 7 + 3);
  final digest = pbkdf2Sha256(utf8.encode(password), salt, iterations, 32);
  return 'pbkdf2-sha256\$$iterations\$${_encode(salt)}\$${_encode(digest)}';
}

class _RecordingTransport implements AuthTransport {
  _RecordingTransport(this.response);

  AuthHttpResponse Function(Uri uri) response;
  final requests = <(Uri, Map<String, Object?>, String?)>[];

  @override
  Future<AuthHttpResponse> postJson(
    Uri uri,
    Map<String, Object?> body, {
    String? bearerToken,
  }) async {
    requests.add((uri, body, bearerToken));
    return response(uri);
  }
}

class _ThrowingTransport implements AuthTransport {
  @override
  Future<AuthHttpResponse> postJson(
    Uri uri,
    Map<String, Object?> body, {
    String? bearerToken,
  }) => Future.error(Exception('offline'));
}

void main() {
  group('PBKDF2-SHA256', () {
    test('matches the RFC 7914 test vector shared with the server', () {
      expect(
        _hex(pbkdf2Sha256(utf8.encode('passwd'), utf8.encode('salt'), 1, 32)),
        '55ac046e56e3089fec1691c22544b605f94185216dde0465e68b9d57c20dacbc',
      );
    });

    test('hash parsing rejects malformed values', () {
      expect(PasswordHash.tryParse(''), isNull);
      expect(PasswordHash.tryParse('plain-text-password'), isNull);
      expect(PasswordHash.tryParse('pbkdf2-sha256\$0\$AAAA\$BBBB'), isNull);
      expect(PasswordHash.tryParse('md5\$1\$AAAA\$BBBB'), isNull);
    });

    test('a parsed hash verifies only the right password', () {
      final hash = PasswordHash.tryParse(_testHash(testPassword))!;
      expect(hash.matches(testPassword), isTrue);
      expect(hash.matches('${testPassword}x'), isFalse);
      expect(hash.matches(''), isFalse);
    });
  });

  group('mode selection from launch configuration', () {
    test('nothing configured means nobody can sign in', () {
      final service = createConfiguredAuthService(
        serverUrl: '',
        demoCredentialHash: '',
      );
      expect(service.mode, AuthMode.unconfigured);
    });

    test('HTTPS server is the secure mode', () {
      expect(
        createConfiguredAuthService(
          serverUrl: 'https://auth.pastvoy.example',
          transport: _ThrowingTransport(),
        ).mode,
        AuthMode.secureServer,
      );
    });

    test('plain HTTP is allowed only for local development hosts', () {
      for (final url in [
        'http://127.0.0.1:8000',
        'http://localhost:8000',
        'http://10.0.2.2:8000',
      ]) {
        expect(
          createConfiguredAuthService(
            serverUrl: url,
            transport: _ThrowingTransport(),
          ).mode,
          AuthMode.developmentServer,
          reason: url,
        );
      }
      expect(
        createConfiguredAuthService(
          serverUrl: 'http://pastvoy.example',
          transport: _ThrowingTransport(),
        ).mode,
        AuthMode.unconfigured,
      );
    });

    test(
      'course fallback accepts only Hady / 1234 when nothing is set',
      () async {
        final service = createConfiguredAuthService(
          serverUrl: '',
          demoCredentialHash: '',
          courseDemoFallback: true,
        );
        expect(service.mode, AuthMode.demonstration);
        final session = await service.signIn(courseDemoUsername, '1234');
        expect(session.username, 'Hady');
        await expectLater(
          service.signIn('Hady', '12345'),
          throwsA(isA<AuthException>()),
        );
        await expectLater(
          service.signIn('hady', '1234'),
          throwsA(isA<AuthException>()),
        );
      },
    );

    test('private configuration wins over the course fallback', () {
      final service = createConfiguredAuthService(
        serverUrl: '',
        demoCredentialHash: _testHash('private'),
        courseDemoFallback: true,
      );
      expect(service, isA<DemoAuthService>());
      expect((service as DemoAuthService).username, pastVoyAuthorizedUsername);
    });

    test('a demo hash enables the labelled demonstration mode', () {
      expect(
        createConfiguredAuthService(demoCredentialHash: _testHash('x')).mode,
        AuthMode.demonstration,
      );
    });
  });

  group('server sign-in', () {
    test('success returns a session for the authorized account', () async {
      final transport = _RecordingTransport(
        (_) => const AuthHttpResponse(
          200,
          '{"access_token":"opaque","token_type":"bearer",'
          '"expires_in":3600,"username":"HadyAmasha"}',
        ),
      );
      final service = createConfiguredAuthService(
        serverUrl: 'https://auth.pastvoy.example/api',
        transport: transport,
      );
      final session = await service.signIn('HadyAmasha', testPassword);

      expect(session.username, 'HadyAmasha');
      expect(session.token, 'opaque');
      expect(session.mode, AuthMode.secureServer);
      expect(session.toString(), isNot(contains('opaque')));
      final (uri, body, bearer) = transport.requests.single;
      expect(uri.toString(), 'https://auth.pastvoy.example/api/v1/auth/login');
      expect(body['username'], 'HadyAmasha');
      expect(bearer, isNull);

      await service.signOut(session);
      final (logoutUri, _, logoutBearer) = transport.requests.last;
      expect(logoutUri.path, '/api/v1/auth/logout');
      expect(logoutBearer, 'opaque');
    });

    test('server responses map to sign-in failures', () async {
      final cases = {
        401: AuthFailure.invalidCredentials,
        422: AuthFailure.invalidCredentials,
        429: AuthFailure.rateLimited,
        503: AuthFailure.notConfigured,
        500: AuthFailure.unavailable,
      };
      for (final entry in cases.entries) {
        final service = createConfiguredAuthService(
          serverUrl: 'https://auth.pastvoy.example',
          transport: _RecordingTransport(
            (_) => AuthHttpResponse(entry.key, '{}'),
          ),
        );
        await expectLater(
          service.signIn('HadyAmasha', 'whatever'),
          throwsA(
            isA<AuthException>().having(
              (e) => e.failure,
              'failure',
              entry.value,
            ),
          ),
          reason: '${entry.key}',
        );
      }
    });

    test('network errors are reported as unavailable', () async {
      final service = createConfiguredAuthService(
        serverUrl: 'https://auth.pastvoy.example',
        transport: _ThrowingTransport(),
      );
      await expectLater(
        service.signIn('HadyAmasha', 'whatever'),
        throwsA(
          isA<AuthException>().having(
            (e) => e.failure,
            'failure',
            AuthFailure.unavailable,
          ),
        ),
      );
    });
  });

  group('demonstration sign-in (not secure)', () {
    test('accepts only the authorized username and password', () async {
      final service = DemoAuthService(
        PasswordHash.tryParse(_testHash(testPassword))!,
      );
      final session = await service.signIn(
        pastVoyAuthorizedUsername,
        testPassword,
      );
      expect(session.mode, AuthMode.demonstration);
      expect(session.token, isNull);

      await expectLater(
        service.signIn('SomeoneElse', testPassword),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        service.signIn(pastVoyAuthorizedUsername, 'wrong'),
        throwsA(isA<AuthException>()),
      );
    });

    test('locks out after repeated failures', () async {
      var now = DateTime(2026, 11, 26, 12);
      final service = DemoAuthService(
        PasswordHash.tryParse(_testHash(testPassword))!,
        clock: () => now,
      );
      for (var i = 0; i < DemoAuthService.maxFailures; i++) {
        await expectLater(
          service.signIn(pastVoyAuthorizedUsername, 'wrong'),
          throwsA(
            isA<AuthException>().having(
              (e) => e.failure,
              'failure',
              AuthFailure.invalidCredentials,
            ),
          ),
        );
      }
      await expectLater(
        service.signIn(pastVoyAuthorizedUsername, testPassword),
        throwsA(
          isA<AuthException>().having(
            (e) => e.failure,
            'failure',
            AuthFailure.rateLimited,
          ),
        ),
      );
      now = now.add(DemoAuthService.lockout);
      final session = await service.signIn(
        pastVoyAuthorizedUsername,
        testPassword,
      );
      expect(session.username, pastVoyAuthorizedUsername);
    });
  });

  group('AuthController', () {
    test('signs in, exposes the session, and signs out', () async {
      final service = FakeAuthService();
      final controller = AuthController(service: service);
      expect(controller.isAuthenticated, isFalse);

      await controller.signIn('  $pastVoyAuthorizedUsername ', testPassword);
      expect(controller.isAuthenticated, isTrue);

      await controller.signOut();
      expect(controller.isAuthenticated, isFalse);
      expect(controller.session, isNull);
      expect(service.signOutCalls, 1);
    });

    test('an expired session is no longer authenticated', () {
      var now = DateTime(2026, 11, 26, 12);
      final controller = AuthController(
        service: FakeAuthService(),
        clock: () => now,
        initialSession: AuthSession(
          username: pastVoyAuthorizedUsername,
          mode: AuthMode.secureServer,
          token: 't',
          expiresAt: now.add(const Duration(hours: 1)),
        ),
      );
      expect(controller.isAuthenticated, isTrue);
      now = now.add(const Duration(hours: 2));
      expect(controller.isAuthenticated, isFalse);
    });
  });
}
