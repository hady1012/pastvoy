import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/experience/domain/caption_cue.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/narration_panel.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/fake_narration_controller.dart';

void main() {
  const captions = [
    CaptionCue(
      start: Duration.zero,
      end: Duration(seconds: 5),
      text: 'First synchronized cue.',
    ),
    CaptionCue(
      start: Duration(seconds: 5),
      end: Duration(seconds: 10),
      text: 'Second synchronized cue.',
    ),
    CaptionCue(
      start: Duration(seconds: 10),
      end: Duration(seconds: 17),
      text: 'Final synchronized cue.',
    ),
  ];

  Future<FakeNarrationController> pumpPanel(
    WidgetTester tester, {
    bool failInitialization = false,
    TextScaler textScaler = TextScaler.noScaling,
    TextDirection direction = TextDirection.ltr,
  }) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final controller = FakeNarrationController(
      failInitialization: failInitialization,
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(textScaler: textScaler),
          child: Directionality(
            textDirection: direction,
            child: Scaffold(
              body: SingleChildScrollView(
                child: NarrationPanel(
                  assetPath: 'fixture.wav',
                  captions: captions,
                  playbackController: controller,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return controller;
  }

  testWidgets('play pause and resume use playback state', (tester) async {
    final controller = await pumpPanel(tester);
    final toggle = find.byKey(const Key('narration-toggle'));

    expect(find.text('Play narration'), findsOneWidget);
    expect(find.text('First synchronized cue.'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pump();
    expect(controller.current.isPlaying, isTrue);
    expect(find.text('Pause narration'), findsOneWidget);

    controller.advance(const Duration(seconds: 6));
    await tester.pump();
    expect(find.text('Second synchronized cue.'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pump();
    expect(controller.current.isPlaying, isFalse);
    expect(controller.current.position, const Duration(seconds: 6));
    expect(find.text('Resume narration'), findsOneWidget);

    await tester.tap(toggle);
    await tester.pump();
    expect(controller.current.isPlaying, isTrue);
    expect(controller.current.position, const Duration(seconds: 6));
  });

  testWidgets('seek changes the caption from real playback position', (
    tester,
  ) async {
    final controller = await pumpPanel(tester);

    await controller.seek(const Duration(seconds: 12));
    await tester.pump();

    expect(find.text('Final synchronized cue.'), findsOneWidget);
    expect(find.text('0:12'), findsOneWidget);
  });

  testWidgets('completion exposes replay and restarts at zero', (tester) async {
    final controller = await pumpPanel(tester);
    controller.complete();
    await tester.pump();

    expect(find.text('Narration complete.'), findsOneWidget);
    expect(find.text('Replay narration'), findsOneWidget);

    await tester.tap(find.byKey(const Key('narration-toggle')));
    await tester.pump();
    expect(controller.current.position, Duration.zero);
    expect(controller.current.isPlaying, isTrue);
  });

  testWidgets('load failure is announced and transcript stays available', (
    tester,
  ) async {
    await pumpPanel(tester, failInitialization: true);

    expect(find.byKey(const Key('narration-error')), findsOneWidget);
    expect(find.text('Narration is unavailable.'), findsOneWidget);
    expect(find.byKey(const Key('transcript-toggle')), findsOneWidget);
  });

  testWidgets('lifecycle pause and resume preserve playback intent', (
    tester,
  ) async {
    final controller = await pumpPanel(tester);
    await tester.tap(find.byKey(const Key('narration-toggle')));
    await tester.pump();

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(controller.current.isPlaying, isFalse);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(controller.current.isPlaying, isTrue);
    expect(
      controller.lifecycleStates,
      containsAllInOrder([AppLifecycleState.paused, AppLifecycleState.resumed]),
    );
  });

  testWidgets('controls remain usable with large text and RTL', (tester) async {
    await pumpPanel(
      tester,
      textScaler: const TextScaler.linear(1.5),
      direction: TextDirection.rtl,
    );

    expect(find.byKey(const Key('narration-toggle')), findsOneWidget);
    expect(find.byKey(const Key('narration-seek')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narration actions expose visual screen-reader order', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpPanel(tester);

    double orderFor(Key key) {
      final widget = tester.widget<Semantics>(find.byKey(key));
      return (widget.properties.sortKey! as OrdinalSortKey).order;
    }

    expect(orderFor(const Key('narration-toggle-semantics')), 1.0);
    expect(orderFor(const Key('narration-back-semantics')), 2.0);
    expect(orderFor(const Key('narration-forward-semantics')), 3.0);
    expect(orderFor(const Key('transcript-toggle-semantics')), 4.0);
    semantics.dispose();
  });
}
