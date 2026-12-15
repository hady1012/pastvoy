import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Inactivity auto-lock for a signed-in PastVoy session.
///
/// - One timer at a time: an inactivity timer, then a 1-second countdown step
///   for the final [countdownLength], then [lock]. Every activity cancels and
///   replaces the single pending timer.
/// - Background time is measured with a monotonic [Stopwatch] (not wall-clock
///   time), so changing the device clock cannot bypass the lock.
/// - This is a privacy screen, not the access-control boundary: unlocking
///   requires the password to be verified again by the sign-in service, and the
///   server session keeps its own expiry.
class AppLockController extends ChangeNotifier {
  AppLockController({
    Duration timeout = defaultTimeout,
    Duration Function()? monotonicElapsed,
  }) : _timeout = timeout > countdownLength ? timeout : defaultTimeout,
       _elapsed = monotonicElapsed ?? _stopwatchElapsed();

  static const defaultTimeout = Duration(seconds: 10);
  static const countdownLength = Duration(seconds: 3);

  static Duration Function() _stopwatchElapsed() {
    final stopwatch = Stopwatch()..start();
    return () => stopwatch.elapsed;
  }

  final Duration Function() _elapsed;
  Duration _timeout;
  bool _active = false;
  bool _locked = false;
  bool _disposed = false;
  int? _countdownSeconds;
  Timer? _timer;
  Duration _lastActivity = Duration.zero;
  Duration? _backgroundedAt;

  /// Whether inactivity tracking is running (only while signed in).
  bool get isActive => _active;
  bool get isLocked => _locked;
  Duration get timeout => _timeout;

  /// Seconds left before locking, only during the final countdown.
  int? get countdownSeconds => _countdownSeconds;

  @visibleForTesting
  bool get hasPendingTimer => _timer?.isActive ?? false;

  set timeout(Duration value) {
    if (value == _timeout || value <= countdownLength) return;
    _timeout = value;
    if (_active && !_locked) _restart(notify: false);
    notifyListeners();
  }

  /// Starts tracking after a successful sign-in.
  void start() {
    if (_active || _disposed) return;
    _active = true;
    _locked = false;
    HardwareKeyboard.instance.addHandler(_onKey);
    _restart();
  }

  /// Stops tracking (sign-out) and releases the timer.
  void stop() {
    if (!_active) return;
    _active = false;
    _locked = false;
    _countdownSeconds = null;
    _backgroundedAt = null;
    _cancelTimer();
    HardwareKeyboard.instance.removeHandler(_onKey);
    notifyListeners();
  }

  /// Any tap, drag, scroll, key press or text change.
  void registerActivity() {
    if (!_active || _locked) return;
    _restart();
  }

  void lock() {
    if (!_active || _locked) return;
    _cancelTimer();
    _locked = true;
    _countdownSeconds = null;
    // Nothing hidden behind the lock screen may keep keyboard focus.
    FocusManager.instance.primaryFocus?.unfocus();
    notifyListeners();
  }

  /// Call only after the password has been verified again.
  void unlock() {
    if (!_locked) return;
    _locked = false;
    _restart(notify: false);
    notifyListeners();
  }

  void handleLifecycle(AppLifecycleState state) {
    if (!_active) return;
    switch (state) {
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        if (_backgroundedAt == null && !_locked) {
          _backgroundedAt = _elapsed();
          // Timers are unreliable while suspended; decide again on resume.
          _cancelTimer();
        }
      case AppLifecycleState.resumed:
        if (_backgroundedAt == null) return;
        _backgroundedAt = null;
        if (_locked) return;
        final idle = _elapsed() - _lastActivity;
        if (idle >= _timeout) {
          lock();
        } else {
          _schedule(_timeout - idle);
        }
      case AppLifecycleState.inactive || AppLifecycleState.detached:
        break;
    }
  }

  bool _onKey(KeyEvent event) {
    registerActivity();
    return false;
  }

  void _restart({bool notify = true}) {
    _lastActivity = _elapsed();
    final hadCountdown = _countdownSeconds != null;
    _countdownSeconds = null;
    _schedule(_timeout);
    if (notify && hadCountdown) notifyListeners();
  }

  void _schedule(Duration remaining) {
    _cancelTimer();
    if (remaining <= Duration.zero) {
      lock();
    } else if (remaining > countdownLength) {
      _timer = Timer(remaining - countdownLength, () => _countdownStep(3));
    } else {
      _countdownStep((remaining.inMilliseconds / 1000).ceil());
    }
  }

  void _countdownStep(int seconds) {
    if (!_active || _locked || _disposed) return;
    _countdownSeconds = seconds;
    notifyListeners();
    _cancelTimer();
    _timer = Timer(const Duration(seconds: 1), () {
      if (seconds <= 1) {
        lock();
      } else {
        _countdownStep(seconds - 1);
      }
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelTimer();
    if (_active) HardwareKeyboard.instance.removeHandler(_onKey);
    _active = false;
    super.dispose();
  }
}

class AppLockScope extends InheritedNotifier<AppLockController> {
  const AppLockScope({
    required AppLockController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AppLockController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLockScope>()?.notifier;

  /// For event handlers: no rebuild dependency.
  static AppLockController? read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppLockScope>()?.notifier;

  static bool isLockedOf(BuildContext context) =>
      maybeOf(context)?.isLocked ?? false;
}
