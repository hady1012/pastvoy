import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/settings/app_settings.dart';
import 'package:flutter_mobile/features/ai_guide/domain/historical_guide.dart';
import 'package:flutter_mobile/features/ai_guide/presentation/ask_tourguy_panel.dart';
import 'package:flutter_mobile/features/experience/domain/caption_cue.dart';
import 'package:flutter_mobile/features/experience/domain/narration_playback.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/narration_panel.dart';
import 'package:flutter_mobile/features/settings/presentation/settings_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';

Future<void> _openSettings(
  WidgetTester tester,
  AppSettingsController controller,
) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    TourGuyApp(authController: signedInAuth(), settingsController: controller),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('open-settings')));
  await tester.pumpAndSettle();
  expect(find.byType(SettingsScreen), findsOneWidget);
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    150,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  group('AppSettings persistence', () {
    test('round-trips through its storage map', () {
      const settings = AppSettings(
        captionsEnabled: false,
        narrationAutoplay: true,
        transcriptByDefault: true,
        reducedMotion: true,
        themeMode: ThemeMode.dark,
      );
      expect(AppSettings.fromMap(settings.toMap()), settings);
    });

    test('malformed stored values fall back to safe defaults', () {
      final settings = AppSettings.fromMap({
        'captions': 'yes',
        'theme_mode': 'sepia',
        'reduced_motion': true,
      });
      expect(settings.captionsEnabled, isTrue);
      expect(settings.themeMode, ThemeMode.system);
      expect(settings.reducedMotion, isTrue);
    });

    test('preferences survive a new controller (app restart)', () async {
      final store = MemorySettingsStore();
      final first = AppSettingsController(store: store);
      await first.load();
      await first.setCaptionsEnabled(false);
      await first.setNarrationAutoplay(true);
      await first.setReducedMotion(true);
      await first.setThemeMode(ThemeMode.dark);

      final second = AppSettingsController(store: store);
      await second.load();
      expect(second.settings, first.settings);
      expect(second.settings.themeMode, ThemeMode.dark);
      expect(second.settings.captionsEnabled, isFalse);
    });

    test('a storage failure keeps the choice for the session', () async {
      final controller = AppSettingsController(store: _ThrowingStore());
      await controller.load();
      expect(controller.settings, const AppSettings());
      await controller.setReducedMotion(true);
      expect(controller.settings.reducedMotion, isTrue);
    });
  });

  testWidgets('Settings switches update and persist preferences', (
    tester,
  ) async {
    final store = MemorySettingsStore();
    final controller = AppSettingsController(store: store);
    await _openSettings(tester, controller);

    await _tapVisible(tester, find.byKey(const Key('settings-captions')));
    await _tapVisible(
      tester,
      find.byKey(const Key('settings-narration-autoplay')),
    );
    await _tapVisible(
      tester,
      find.byKey(const Key('settings-transcript-default')),
    );

    expect(controller.settings.captionsEnabled, isFalse);
    expect(controller.settings.narrationAutoplay, isTrue);
    expect(controller.settings.transcriptByDefault, isTrue);
    expect(store.stored?['captions'], isFalse);
    expect(store.stored?['narration_autoplay'], isTrue);
    final captions = tester.widget<SwitchListTile>(
      find.byKey(const Key('settings-captions')),
    );
    expect(captions.value, isFalse);
  });

  testWidgets('appearance switches the app to dark theme', (tester) async {
    final controller = AppSettingsController(store: MemorySettingsStore());
    await _openSettings(tester, controller);

    await _tapVisible(tester, find.text('Dark'));
    expect(controller.settings.themeMode, ThemeMode.dark);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.dark,
    );
  });

  testWidgets('reduced motion disables animations app-wide', (tester) async {
    final controller = AppSettingsController(store: MemorySettingsStore());
    await _openSettings(tester, controller);
    BuildContext settingsContext() =>
        tester.element(find.byType(SettingsScreen));
    expect(MediaQuery.disableAnimationsOf(settingsContext()), isFalse);

    await _tapVisible(tester, find.byKey(const Key('settings-reduced-motion')));

    expect(controller.settings.reducedMotion, isTrue);
    expect(MediaQuery.disableAnimationsOf(settingsContext()), isTrue);
  });

  group('narration preferences', () {
    const captions = [
      CaptionCue(
        start: Duration.zero,
        end: Duration(seconds: 5),
        text: 'Opening caption',
      ),
    ];

    Future<_FakeNarration> pumpPanel(
      WidgetTester tester,
      AppSettings settings,
    ) async {
      final narration = _FakeNarration();
      await tester.pumpWidget(
        AppSettingsScope(
          controller: AppSettingsController(
            store: MemorySettingsStore(),
            initial: settings,
          ),
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: NarrationPanel(
                  assetPath: 'unused.wav',
                  captions: captions,
                  playbackController: narration,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      return narration;
    }

    testWidgets('captions can be hidden', (tester) async {
      await pumpPanel(tester, const AppSettings(captionsEnabled: false));
      expect(find.byKey(const Key('current-caption')), findsNothing);
      expect(find.byKey(const Key('narration-toggle')), findsOneWidget);
    });

    testWidgets('captions show by default', (tester) async {
      await pumpPanel(tester, const AppSettings());
      expect(find.byKey(const Key('current-caption')), findsOneWidget);
    });

    testWidgets('autoplay and transcript-by-default are applied', (
      tester,
    ) async {
      final narration = await pumpPanel(
        tester,
        const AppSettings(narrationAutoplay: true, transcriptByDefault: true),
      );
      expect(narration.playCalls, 1);
      expect(find.byKey(const Key('full-transcript')), findsOneWidget);
    });

    testWidgets('narration does not autoplay by default', (tester) async {
      final narration = await pumpPanel(tester, const AppSettings());
      expect(narration.playCalls, 0);
      expect(find.byKey(const Key('full-transcript')), findsNothing);
    });
  });

  group('Ask PastVoy form validation', () {
    Future<_SpyGuideRepository> pumpPanel(WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(430, 932));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repository = _SpyGuideRepository();
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: AskTourGuyPanel(
                siteId: 'synthetic-site',
                periodId: 'fictional-period',
                repository: repository,
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
      await tester.pump();
      return repository;
    }

    testWidgets('an empty question is rejected inline without a request', (
      tester,
    ) async {
      final repository = await pumpPanel(tester);
      await tester.enterText(find.byKey(const Key('ask-tourguy-input')), '   ');
      await tester.tap(find.byKey(const Key('ask-tourguy-submit')));
      await tester.pump();

      expect(find.text('Enter a question first.'), findsOneWidget);
      expect(repository.calls, 0);
    });

    testWidgets('a valid question clears the error and is sent', (
      tester,
    ) async {
      final repository = await pumpPanel(tester);
      await tester.tap(find.byKey(const Key('ask-tourguy-submit')));
      await tester.pump();
      expect(find.text('Enter a question first.'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('ask-tourguy-input')),
        'Who built the harbor?',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('ask-tourguy-submit')));
      await tester.pumpAndSettle();

      expect(find.text('Enter a question first.'), findsNothing);
      expect(repository.calls, 1);
      expect(find.byKey(const Key('ask-tourguy-answer')), findsOneWidget);
    });
  });

  test('narration speed is saved and bad values fall back to normal', () {
    expect(const AppSettings().narrationSpeed, 100);
    expect(AppSettings.fromMap({'narration_speed': 125}).narrationRate, 1.25);
    expect(AppSettings.fromMap({'narration_speed': 300}).narrationSpeed, 100);
  });

  testWidgets('Settings changes the narration speed', (tester) async {
    final store = MemorySettingsStore();
    final controller = AppSettingsController(store: store);
    await _openSettings(tester, controller);

    await _tapVisible(tester, find.text('Slow'));
    expect(controller.settings.narrationSpeed, 75);
    expect(store.stored?['narration_speed'], 75);
  });
}

class _ThrowingStore implements AppSettingsStore {
  @override
  Future<AppSettings> read() => Future.error(StateError('storage offline'));

  @override
  Future<void> write(AppSettings settings) =>
      Future.error(StateError('storage offline'));
}

class _FakeNarration implements NarrationPlaybackController {
  final _snapshots = StreamController<NarrationPlaybackSnapshot>.broadcast(
    sync: true,
  );
  NarrationPlaybackSnapshot _current = const NarrationPlaybackSnapshot();
  int playCalls = 0;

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
  Future<void> pause() async => _emit(_current.copyWith(isPlaying: false));

  @override
  Future<void> seek(Duration position) async =>
      _emit(_current.copyWith(position: position));

  @override
  Future<void> handleLifecycleState(AppLifecycleState state) async {}

  @override
  Future<void> dispose() => _snapshots.close();
}

class _SpyGuideRepository implements HistoricalGuideRepository {
  int calls = 0;

  @override
  List<String> get suggestedQuestions => const [];

  @override
  Future<HistoricalGuideAnswer> ask(HistoricalGuideRequest request) async {
    calls += 1;
    return const HistoricalGuideAnswer(
      text: 'Synthetic answer',
      uncertaintyNotice: 'Synthetic uncertainty',
      sources: [],
      isSupported: true,
    );
  }
}
