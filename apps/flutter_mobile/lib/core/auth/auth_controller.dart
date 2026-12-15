import 'dart:async';

import 'package:flutter/material.dart';

import 'auth_service.dart';

/// Holds the signed-in session for the running app.
///
/// The session (including any server token) is kept in memory only, so
/// closing the app signs the user out. PastVoy has no secure-storage plugin;
/// persisting a bearer token in shared_preferences would leave it readable on
/// disk, so we deliberately do not.
class AuthController extends ChangeNotifier {
  AuthController({
    required this.service,
    AuthSession? initialSession,
    DateTime Function()? clock,
  }) : _session = initialSession,
       _clock = clock ?? DateTime.now;

  final AuthService service;
  final DateTime Function() _clock;
  AuthSession? _session;
  bool _busy = false;

  AuthMode get mode => service.mode;
  AuthSession? get session => _session;
  bool get isBusy => _busy;

  bool get isAuthenticated {
    final session = _session;
    return session != null && !session.isExpiredAt(_clock());
  }

  /// Throws [AuthException] when sign-in fails.
  Future<void> signIn(String username, String password) async {
    if (_busy) return;
    _busy = true;
    notifyListeners();
    try {
      _session = await service.signIn(username.trim(), password);
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  /// Verifies the password again for the signed-in account (used to unlock
  /// the inactivity lock). The credential check is done by the same service as
  /// sign-in, so on the server mode it is verified server-side. Throws
  /// [AuthException] on failure; the current session is kept.
  Future<void> reauthenticate(String password) async {
    final current = _session;
    if (current == null) {
      throw const AuthException(AuthFailure.invalidCredentials);
    }
    if (_busy) return;
    _busy = true;
    notifyListeners();
    try {
      final next = await service.signIn(current.username, password);
      _session = next;
      if (current.token != null && current.token != next.token) {
        unawaited(service.signOut(current));
      }
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    final session = _session;
    _session = null;
    notifyListeners();
    if (session != null) await service.signOut(session);
  }
}

class AuthScope extends InheritedNotifier<AuthController> {
  const AuthScope({
    required AuthController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AuthController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'AuthScope is missing from the widget tree.');
    return controller!;
  }

  static AuthController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AuthScope>()?.notifier;
}
