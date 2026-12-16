import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/lock/app_lock_controller.dart';
import 'package:flutter_mobile/core/settings/app_settings.dart';
import 'package:flutter_mobile/features/discover/presentation/discover_screen.dart';
import 'package:flutter_mobile/features/experience/domain/caption_cue.dart';
import 'package:flutter_mobile/features/experience/domain/narration_playback.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/narration_panel.dart';
import 'package:flutter_mobile/features/home/presentation/home_screen.dart';
import 'package:flutter_mobile/features/settings/presentation/settings_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';

const _homePrompt = 'Where do you want to explore?';
final _lockScreen = find.byKey(const Key('lock-screen'));

/// Android and iOS share the same Flutter code path; Chrome is covered by the
/// desktop-width layout test below (kIsWeb cannot be switched in a VM test).
final _mobilePlatforms = TargetPlatformVariant(const {
  TargetPlatform.android,
  TargetPlatform.iOS,
});

Future<void> _pumpApp(
  WidgetTester tester, {
  FakeAuthService? service,
  AppLockController? lock,
  AppSettingsController? settings,
  Size size = const Size(430, 932),
}) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    TourGuyApp(
      authController: signedInAuth(service),
      lockController: lock,
      // Auto-lock is off by default; these tests turn it on (10 s).
      settingsController:
          settings ??
          AppSettingsController(
            store: MemorySettingsStore(),
            initial: const AppSettings(autoLockSeconds: 10),
          ),
    ),
  );
  await tester.pump();
}

Future<void> _unlock(WidgetTester tester, String password) async {
  if (find.byKey(const Key('lock-password')).evaluate().isEmpty) {
    await tester.tap(find.byKey(const Key('lock-unlock')));
    await tester.pump();
  }
  await tester.enterText(find.byKey(const Key('lock-password')), password);
  await tester.tap(find.byKey(const Key('lock-confirm')));
  await tester.pump();
  await tester.pump();
}

void main() {
  testWidgets('auto-lock is off by default', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      TourGuyApp(
        authController: signedInAuth(),
        settingsController: AppSettingsController(
          store: MemorySettingsStore(),
        ),
      ),
    );
    await tester.pump(const Duration(minutes: 5));
    expect(_lockScreen, findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('locks after 10 seconds of inactivity', (tester) async {
    await _pumpApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.pump(const Duration(seconds: 9));
    expect(_lockScreen, findsNothing);
    expect(find.text(_homePrompt), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    expect(_lockScreen, findsOneWidget);
    expect(find.text('PastVoy Locked'), findsOneWidget);
    expect(find.byKey(const Key('lock-unlock')), findsOneWidget);
    // Historical content and account details are hidden.
    expect(find.text(_homePrompt), findsNothing);
    expect(find.byType(HomeScreen), findsNothing);
    expect(find.textContaining('HadyAmasha'), findsNothing);
    final background = tester.widget<Material>(_lockScreen);
    expect(background.color, Colors.black);
  }, variant: _mobilePlatforms);

  testWidgets('shows a countdown during the last 3 seconds', (tester) async {
    await _pumpApp(tester);
    await tester.pump(const Duration(seconds: 6));
    expect(find.byKey(const Key('lock-countdown')), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const Key('lock-countdown')), findsOneWidget);
    expect(find.textContaining('Locking in 3 s'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Locking in 2 s'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Locking in 1 s'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(_lockScreen, findsOneWidget);
    expect(find.byKey(const Key('lock-countdown')), findsNothing);
  });

  testWidgets('a touch resets the inactivity timer and the countdown', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.pump(const Duration(seconds: 8));
    expect(find.byKey(const Key('lock-countdown')), findsOneWidget);

    await tester.tapAt(const Offset(4, 600));
    await tester.pump();
    expect(find.byKey(const Key('lock-countdown')), findsNothing);

    await tester.pump(const Duration(seconds: 9));
    expect(_lockScreen, findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(_lockScreen, findsOneWidget);
  }, variant: _mobilePlatforms);

  testWidgets('scrolling and typing reset the inactivity timer', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.pump(const Duration(seconds: 8));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -120));
    await tester.pump(const Duration(seconds: 8));
    expect(_lockScreen, findsNothing);

    await tester.tap(find.text(_homePrompt));
    await tester.pumpAndSettle();
    expect(find.byType(DiscoverScreen), findsOneWidget);
    await tester.pump(const Duration(seconds: 8));
    // Soft-keyboard typing produces text changes, not pointer events.
    await tester.enterText(find.byKey(const Key('destination-search')), 'Caes');
    await tester.pump(const Duration(seconds: 8));
    expect(_lockScreen, findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(_lockScreen, findsOneWidget);
  });

  testWidgets('lock covers pushed screens and unlock restores them', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.tap(find.text(_homePrompt));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('destination-search')));
    await tester.enterText(
      find.byKey(const Key('destination-search')),
      'Caesarea',
    );
    await tester.pumpAndSettle();

    await tester.pump(const Duration(seconds: 10));
    expect(_lockScreen, findsOneWidget);
    expect(find.byType(DiscoverScreen), findsNothing);
    expect(find.text('Caesarea'), findsNothing);

    // System or browser Back must not pop the hidden screen while locked.
    await tester.binding.handlePopRoute();
    await tester.pump();

    await _unlock(tester, testPassword);
    expect(_lockScreen, findsNothing);
    expect(find.byType(DiscoverScreen), findsOneWidget);
    final search = tester.widget<TextField>(
      find.byKey(const Key('destination-search')),
    );
    expect(search.controller!.text, 'Caesarea');
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    expect(navigator.canPop(), isTrue);

    // The timer runs again after unlocking.
    await tester.pump(const Duration(seconds: 10));
    expect(_lockScreen, findsOneWidget);
  });

  testWidgets('lock also covers Settings', (tester) async {
    await _pumpApp(tester);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    expect(_lockScreen, findsOneWidget);
    expect(find.byType(SettingsScreen), findsNothing);
    await _unlock(tester, testPassword);
    expect(find.byType(SettingsScreen), findsOneWidget);
  });

  testWidgets('unlock requires the authorized password', (tester) async {
    final service = FakeAuthService();
    await _pumpApp(tester, service: service);
    await tester.pump(const Duration(seconds: 10));

    await tester.tap(find.byKey(const Key('lock-unlock')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('lock-confirm')));
    await tester.pump();
    expect(find.text('Enter your password.'), findsOneWidget);
    expect(service.signInCalls, 0);

    await _unlock(tester, 'wrong-password');
    expect(find.byKey(const Key('lock-error')), findsOneWidget);
    expect(find.text('The username or password is incorrect.'), findsOneWidget);
    expect(_lockScreen, findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);

    await _unlock(tester, testPassword);
    expect(_lockScreen, findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(service.signInCalls, 2);
    // iOS form validation schedules a 1 s accessibility announcement timer.
    await tester.pump(const Duration(seconds: 1));
  }, variant: _mobilePlatforms);

  testWidgets('signing out from the lock screen returns to Login', (
    tester,
  ) async {
    final lock = AppLockController();
    addTearDown(lock.dispose);
    await _pumpApp(tester, lock: lock);
    await tester.pump(const Duration(seconds: 10));
    await tester.tap(find.byKey(const Key('lock-unlock')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('lock-sign-out')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('login-card')), findsOneWidget);
    expect(_lockScreen, findsNothing);
    expect(lock.isActive, isFalse);
    expect(lock.hasPendingTimer, isFalse);
  });

  testWidgets('narration pauses on lock and does not resume on unlock', (
    tester,
  ) async {
    final narration = _FakeNarration();
    final lock = AppLockController();
    addTearDown(lock.dispose);
    lock.start();
    await tester.pumpWidget(
      AppLockScope(
        controller: lock,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: NarrationPanel(
                assetPath: 'unused.wav',
                captions: const [
                  CaptionCue(
                    start: Duration.zero,
                    end: Duration(seconds: 5),
                    text: 'Caption',
                  ),
                ],
                playbackController: narration,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('narration-toggle')));
    await tester.pump();
    expect(narration.current.isPlaying, isTrue);

    await tester.pump(const Duration(seconds: 10));
    expect(lock.isLocked, isTrue);
    expect(narration.pauseCalls, 1);
    expect(narration.current.isPlaying, isFalse);

    lock.unlock();
    await tester.pump();
    expect(narration.playCalls, 1);
    expect(narration.current.isPlaying, isFalse);
    lock.stop();
  });

  testWidgets('returning from background locks when the timeout elapsed', (
    tester,
  ) async {
    var monotonic = Duration.zero;
    final lock = AppLockController(monotonicElapsed: () => monotonic);
    addTearDown(lock.dispose);
    await _pumpApp(tester, lock: lock);

    Future<void> background() async {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump();
    }

    Future<void> foreground() async {
      for (final state in [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump();
    }

    // Short trip: 4 s away, then 6 s of remaining time.
    monotonic += const Duration(seconds: 1);
    await background();
    expect(lock.hasPendingTimer, isFalse);
    monotonic += const Duration(seconds: 4);
    await foreground();
    expect(_lockScreen, findsNothing);
    await tester.pump(const Duration(seconds: 5));
    expect(_lockScreen, findsOneWidget);

    await _unlock(tester, testPassword);
    expect(_lockScreen, findsNothing);

    // Long trip: longer than the timeout.
    await background();
    monotonic += const Duration(minutes: 2);
    await foreground();
    expect(_lockScreen, findsOneWidget);
  });

  testWidgets('Auto-lock setting changes and persists the timeout', (
    tester,
  ) async {
    final store = MemorySettingsStore();
    final settings = AppSettingsController(
      store: store,
      initial: const AppSettings(autoLockSeconds: 10),
    );
    final lock = AppLockController();
    addTearDown(lock.dispose);
    await _pumpApp(tester, settings: settings, lock: lock);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();

    final menu = find.byKey(const Key('settings-auto-lock-menu'));
    await tester.scrollUntilVisible(
      menu,
      150,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(menu);
    await tester.pumpAndSettle();
    expect(find.textContaining('Current: 10 seconds'), findsOneWidget);

    await tester.tap(menu);
    await tester.pumpAndSettle();
    await tester.tap(find.text('30 seconds').last);
    await tester.pumpAndSettle();

    expect(settings.settings.autoLockSeconds, 30);
    expect(store.stored?['auto_lock_seconds'], 30);
    expect(lock.timeout, const Duration(seconds: 30));
    expect(find.textContaining('Current: 30 seconds'), findsOneWidget);

    await tester.pump(const Duration(seconds: 28));
    expect(_lockScreen, findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(_lockScreen, findsOneWidget);
  });

  test('settings only accept the offered auto-lock choices', () async {
    expect(const AppSettings().autoLockSeconds, 0);
    expect(const AppSettings().autoLockEnabled, isFalse);
    expect(AppSettings.fromMap({'auto_lock_seconds': 7}).autoLockSeconds, 0);
    expect(AppSettings.fromMap({'auto_lock_seconds': 10}).autoLockSeconds, 10);
    expect(
      AppSettings.fromMap({'auto_lock_seconds': 300}).autoLockSeconds,
      300,
    );
    final controller = AppSettingsController(store: MemorySettingsStore());
    expect(() => controller.setAutoLockSeconds(15), throwsArgumentError);
  });

  testWidgets('one timer at a time and nothing left after stop or dispose', (
    tester,
  ) async {
    final lock = AppLockController();
    expect(lock.hasPendingTimer, isFalse);
    lock.start();
    lock.start();
    for (var i = 0; i < 50; i++) {
      lock.registerActivity();
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(lock.hasPendingTimer, isTrue);
    expect(lock.isLocked, isFalse);

    await tester.pump(const Duration(seconds: 10));
    expect(lock.isLocked, isTrue);
    expect(lock.hasPendingTimer, isFalse);
    lock.registerActivity();
    expect(lock.hasPendingTimer, isFalse, reason: 'no timer while locked');

    lock.unlock();
    expect(lock.hasPendingTimer, isTrue);
    lock.stop();
    expect(lock.hasPendingTimer, isFalse);
    expect(lock.isLocked, isFalse);

    lock.start();
    lock.dispose();
    expect(lock.hasPendingTimer, isFalse);
    // The test framework also fails if any timer is still pending here.
  });

  for (final size in const [Size(1280, 800), Size(390, 844), Size(844, 390)]) {
    testWidgets('lock screen fits ${size.width.toInt()}x${size.height.toInt()}'
        ' (Chrome desktop, phone portrait, phone landscape)', (tester) async {
      await _pumpApp(tester, size: size);
      await tester.pump(const Duration(seconds: 10));
      expect(_lockScreen, findsOneWidget);
      await tester.tap(find.byKey(const Key('lock-unlock')));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('lock-password')), findsOneWidget);
      final rect = tester.getRect(_lockScreen);
      expect(rect.size, size);
    });
  }

  testWidgets('desktop-class platform (as used by Chrome) locks the same way', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await _pumpApp(tester, size: const Size(1440, 900));
    await tester.pump(const Duration(seconds: 10));
    expect(_lockScreen, findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });
}

class _FakeNarration implements NarrationPlaybackController {
  final _snapshots = StreamController<NarrationPlaybackSnapshot>.broadcast(
    sync: true,
  );
  NarrationPlaybackSnapshot _current = const NarrationPlaybackSnapshot();
  int playCalls = 0;
  int pauseCalls = 0;

  void _emit(NarrationPlaybackSnapshot snapshot) {
    _current = snapshot;
    _snapshots.add(snapshot);
  }

  @override
  NarrationPlaybackSnapshot get current => _current;

  @override
  Stream<NarrationPlaybackSnapshot> get snapshots => _snapshots.stream;

  @override
  Future<void> initialize(String assetPath) async => _emit(
    const NarrationPlaybackSnapshot(
      duration: Duration(seconds: 17),
      processingState: NarrationProcessingState.ready,
    ),
  );

  @override
  Future<void> play() async {
    playCalls += 1;
    _emit(_current.copyWith(isPlaying: true));
  }

  @override
  Future<void> pause() async {
    pauseCalls += 1;
    _emit(_current.copyWith(isPlaying: false));
  }

  @override
  Future<void> seek(Duration position) async =>
      _emit(_current.copyWith(position: position));

  @override
  Future<void> handleLifecycleState(AppLifecycleState state) async {}

  @override
  Future<void> dispose() => _snapshots.close();
}
