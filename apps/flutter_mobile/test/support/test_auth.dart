import 'package:flutter_mobile/core/auth/auth_controller.dart';
import 'package:flutter_mobile/core/auth/auth_service.dart';

/// Test-only credential. It is not the project owner's password.
const testPassword = 'test-only-passphrase';

/// In-memory stand-in for the sign-in server, used by widget tests.
class FakeAuthService implements AuthService {
  FakeAuthService({this.mode = AuthMode.secureServer, this.failure});

  @override
  final AuthMode mode;

  /// When set, every sign-in attempt fails with this reason.
  AuthFailure? failure;
  int signInCalls = 0;
  int signOutCalls = 0;
  Duration delay = Duration.zero;

  @override
  Future<AuthSession> signIn(String username, String password) async {
    signInCalls += 1;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failure != null) throw AuthException(failure!);
    if (username != pastVoyAuthorizedUsername || password != testPassword) {
      throw const AuthException(AuthFailure.invalidCredentials);
    }
    return AuthSession(username: username, mode: mode, token: 'test-token');
  }

  @override
  Future<void> signOut(AuthSession session) async {
    signOutCalls += 1;
  }
}

AuthController signedInAuth([FakeAuthService? service]) => AuthController(
  service: service ?? FakeAuthService(),
  initialSession: const AuthSession(
    username: pastVoyAuthorizedUsername,
    mode: AuthMode.secureServer,
    token: 'test-token',
  ),
);

AuthController signedOutAuth([FakeAuthService? service]) =>
    AuthController(service: service ?? FakeAuthService());
