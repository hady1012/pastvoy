import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/theme/app_theme.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/experience/presentation/take_me_back_screen.dart';
import 'package:flutter_mobile/features/experience/data/bundled_content_pack_repository.dart';
import 'package:flutter_mobile/features/experience/presentation/experience_dependencies.dart';
import 'package:flutter_mobile/features/timeline/domain/historical_timeline_models.dart';
import 'package:flutter_mobile/features/timeline/domain/timeline_selection_controller.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/narration_panel.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/panorama_viewer.dart';
import 'package:flutter_mobile/features/home/presentation/home_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';
import 'support/fake_narration_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ValidatedContentPack validatedPack;

  setUpAll(() async {
    validatedPack = await const BundledContentPackRepository()
        .loadAndValidate();
  });

  Future<void> setPhoneSurface(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  Future<void> openDiscover(WidgetTester tester, {Widget? app}) async {
    await tester.pumpWidget(app ?? TourGuyApp(authController: signedInAuth()));
    await tester.tap(find.text('Where do you want to explore?'));
    await tester.pumpAndSettle();
  }

  Future<void> openCaesareaDetails(WidgetTester tester, {Widget? app}) async {
    await tester.pumpWidget(app ?? TourGuyApp(authController: signedInAuth()));
    final caesarea = find.text('Caesarea').first;
    await tester.scrollUntilVisible(
      caesarea,
      260,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(caesarea);
    await tester.pumpAndSettle();
    await tester.tap(caesarea);
    await tester.pumpAndSettle();
  }

  /// The Take Me Back button now plays the time-travel film, so the
  /// synthetic M3 demonstration is opened directly from the details page.
  Future<void> pushTakeMeBackDemo(WidgetTester tester) async {
    final details = find.byType(DestinationDetailsScreen);
    final screen = tester.widget<DestinationDetailsScreen>(details);
    unawaited(
      Navigator.of(tester.element(details)).push(
        MaterialPageRoute<void>(
          builder: (_) => TakeMeBackScreen(
            destination: screen.destination,
            validatedPack: screen.validatedPack,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> openM3Experience(WidgetTester tester, {Widget? app}) async {
    await openCaesareaDetails(tester, app: app);
    await pushTakeMeBackDemo(tester);
    for (var attempt = 0; attempt < 20; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
      if (find
          .byKey(const Key('synthetic-fixture-label'))
          .evaluate()
          .isNotEmpty) {
        break;
      }
    }
    expect(find.byKey(const Key('synthetic-fixture-label')), findsOneWidget);
    for (var attempt = 0; attempt < 30; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
      if (find.byKey(const Key('panorama-viewer')).evaluate().isNotEmpty) {
        break;
      }
    }
  }

  testWidgets('home screen renders the M2 landing experience', (tester) async {
    await setPhoneSurface(tester);
    await tester.pumpWidget(TourGuyApp(authController: signedInAuth()));

    expect(find.text('PastVoy'), findsOneWidget);
    expect(find.text('Explore the Past. Experience History.'), findsOneWidget);
    expect(
      find.bySemanticsLabel('PastVoy, Explore the Past. Experience History.'),
      findsOneWidget,
    );
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(
      app.onGenerateTitle!(tester.element(find.byType(HomeScreen))),
      'PastVoy',
    );
    expect(find.text('Featured destinations'), findsOneWidget);
    expect(find.text('Where do you want to explore?'), findsOneWidget);
    expect(find.text('Caesarea'), findsOneWidget);
  });

  testWidgets('home search entry opens Discover', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Find your next story'), findsOneWidget);
    expect(find.byKey(const Key('destination-search')), findsOneWidget);
    expect(find.text('12 destinations'), findsOneWidget);
  });

  testWidgets('accessible language selector applies an RTL locale', (
    tester,
  ) async {
    await setPhoneSurface(tester);
    final semantics = tester.ensureSemantics();
    final store = MemoryLocalePreferenceStore();
    final controller = AppLocaleController(store: store);
    await tester.pumpWidget(
      TourGuyApp(localeController: controller, authController: signedInAuth()),
    );

    final selector = find.byKey(const Key('language-selector'));
    expect(tester.widget<IconButton>(selector).tooltip, 'Choose language');
    await tester.tap(selector);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('עברית'), findsOneWidget);
    await tester.tap(find.byKey(const Key('language-he')));
    await tester.pumpAndSettle();

    expect(store.languageCode, 'he');
    expect(
      Directionality.of(tester.element(find.byType(HomeScreen))),
      TextDirection.rtl,
    );
    // The translation note lives in the language picker, not on screens.
    expect(find.byKey(const Key('translation-coverage-notice')), findsNothing);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('Arabic Home and Discover reflow at 2x text on a small screen', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('ar'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocaleController.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: HomeScreen(repository: LocalDestinationRepository.instance),
      ),
    );

    expect(find.text('استكشف الماضي. عِش التاريخ.'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(HomeScreen))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    final searchEntry = find.text('أين تريد أن تستكشف؟');
    await tester.ensureVisible(searchEntry);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(searchEntry);
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel(RegExp('البحث عن وجهات')), findsOneWidget);
    expect(find.textContaining('12'), findsOneWidget);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('French Home and Discover reflow at 2x text on a small screen', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('fr'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocaleController.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: HomeScreen(repository: LocalDestinationRepository.instance),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      Directionality.of(tester.element(find.byType(HomeScreen))),
      TextDirection.ltr,
    );
    expect(tester.takeException(), isNull);
    final tagline = find.text('Explorez le passé. Vivez l’histoire.');
    await tester.scrollUntilVisible(
      tagline,
      180,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tagline, findsOneWidget);
    expect(tester.takeException(), isNull);
    final searchEntry = find.text('Quel lieu souhaitez-vous explorer ?');
    await tester.ensureVisible(searchEntry);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(searchEntry);
    await tester.pumpAndSettle();

    expect(
      find.bySemanticsLabel(RegExp('Rechercher des destinations')),
      findsOneWidget,
    );
    expect(find.text('12 destinations'), findsOneWidget);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('destination search filters local results', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    await tester.enterText(
      find.byKey(const Key('destination-search')),
      'Petra',
    );
    await tester.pump();

    expect(find.text('1 destination'), findsOneWidget);
    expect(find.text('Petra'), findsWidgets);
    expect(find.text('Colosseum'), findsNothing);
  });

  testWidgets('empty destination search offers recovery', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    await tester.enterText(
      find.byKey(const Key('destination-search')),
      'Atlantis',
    );
    await tester.pump();

    expect(find.text('0 destinations'), findsOneWidget);
    expect(find.text('No destinations found'), findsOneWidget);
    expect(find.text('Reset filters'), findsOneWidget);
  });

  testWidgets('destination card opens correct site details', (tester) async {
    await setPhoneSurface(tester);
    await openCaesareaDetails(tester);

    expect(find.text('Caesarea'), findsWidgets);
    expect(find.text('About this profile'), findsOneWidget);
    expect(find.text('Roman and Byzantine periods'), findsOneWidget);
    expect(find.byKey(const Key('take-me-back-cta')), findsOneWidget);
  });

  testWidgets('Take Me Back opens the verified synthetic M3 experience', (
    tester,
  ) async {
    await setPhoneSurface(tester);
    await openM3Experience(tester);

    expect(find.text('Take Me Back'), findsWidgets);
    expect(find.text('SYNTHETIC FIXTURE · INTERACTIVE 360°'), findsOneWidget);
    expect(find.byKey(const Key('panorama-viewer')), findsOneWidget);
    expect(find.text('Validated provenance'), findsOneWidget);
    expect(find.textContaining('Available offline:'), findsOneWidget);

    final fallback = find.byKey(const Key('panorama-fallback-toggle'));
    await tester.ensureVisible(fallback);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(fallback);
    await tester.pump();

    expect(find.textContaining('Static fallback is active'), findsOneWidget);

    final transcript = find.byKey(const Key('transcript-toggle'));
    await tester.ensureVisible(transcript);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(transcript);
    await tester.pump();

    expect(find.text('Full transcript'), findsWidgets);
    expect(
      find.textContaining('This is a synthetic engineering demonstration.'),
      findsWidgets,
    );
  });

  testWidgets(
    'complete Course MVP journey switches period and opens transcript',
    (tester) async {
      await setPhoneSurface(tester);
      final loader = _JourneyPanoramaLoader();
      await tester.runAsync(loader.prepare);
      addTearDown(loader.disposeUnused);
      final narration = FakeNarrationController();
      await openDiscover(
        tester,
        app: ExperienceDependencies(
          panoramaLoader: loader,
          createNarration: () => narration,
          child: TourGuyApp(
            validatedPack: validatedPack,
            authController: signedInAuth(),
          ),
        ),
      );
      await tester.enterText(
        find.byKey(const Key('destination-search')),
        'Pompeii',
      );
      await tester.pump();
      await tester.tap(find.text('Pompeii').last);
      await tester.pumpAndSettle();

      await pushTakeMeBackDemo(tester);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('panorama-viewer')), findsOneWidget);
      expect(narration.initializedAssets, hasLength(1));
      final caption = find.byKey(const Key('current-caption'));
      expect(caption, findsOneWidget);
      expect(
        find.descendant(
          of: caption,
          matching: find.text('This is a synthetic engineering demonstration.'),
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('narration-error')), findsNothing);

      final guideEntry = find.byKey(const Key('ask-tourguy-entry'));
      await tester.ensureVisible(guideEntry);
      await tester.tap(guideEntry);
      await tester.pump();
      expect(find.byKey(const Key('ask-tourguy-input')), findsOneWidget);
      expect(find.text('Ask PastVoy'), findsOneWidget);
      expect(find.text('OFFLINE DEMO · NOT LIVE AI'), findsOneWidget);

      final transcript = find.byKey(const Key('transcript-toggle'));
      await tester.ensureVisible(transcript);
      await tester.tap(transcript);
      await tester.pump();
      expect(find.text('Full transcript'), findsWidgets);
      expect(find.byKey(const Key('full-transcript')), findsOneWidget);

      final dusk = find.byKey(const Key('timeline-period-fictional-dusk-grid'));
      await tester.ensureVisible(dusk);
      await tester.tap(dusk);
      await tester.pump();
      expect(loader.duskRequested, isTrue);
      expect(tester.widget<ChoiceChip>(dusk).selected, isFalse);
      expect(find.byKey(const Key('narration-unavailable')), findsOneWidget);
      loader.finishDusk();
      await tester.pumpAndSettle();
      expect(tester.widget<ChoiceChip>(dusk).selected, isTrue);
      expect(find.byKey(const Key('narration-unavailable')), findsOneWidget);
      expect(
        find.textContaining('AI-generated abstract engineering fixture'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('language changes preserve panorama camera and narration state', (
    tester,
  ) async {
    await setPhoneSurface(tester);
    final store = MemoryLocalePreferenceStore();
    final controller = AppLocaleController(store: store);
    await openM3Experience(
      tester,
      app: TourGuyApp(
        authController: signedInAuth(),
        validatedPack: validatedPack,
        localeController: controller,
      ),
    );

    final panorama = find.byKey(const Key('interactive-panorama'));
    final gesture = await tester.startGesture(tester.getCenter(panorama));
    await gesture.moveBy(const Offset(90, 24));
    await gesture.up();
    await tester.pump();
    final cameraBefore = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .orientation;

    await tester.scrollUntilVisible(
      find.byType(NarrationPanel),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    final narrationStateBefore = tester.state(find.byType(NarrationPanel));

    await controller.selectLocale(const Locale('ar'));
    await tester.pump();

    final cameraAfter = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .orientation;
    expect(cameraAfter.yawDegrees, closeTo(cameraBefore.yawDegrees, 0.001));
    expect(cameraAfter.pitchDegrees, closeTo(cameraBefore.pitchDegrees, 0.001));
    expect(
      cameraAfter.fieldOfViewDegrees,
      closeTo(cameraBefore.fieldOfViewDegrees, 0.001),
    );
    expect(tester.state(find.byType(NarrationPanel)), narrationStateBefore);
    expect(
      Directionality.of(tester.element(find.byType(PanoramaViewer))),
      TextDirection.rtl,
    );
    expect(store.languageCode, 'ar');
    // The translation note lives in the language picker, not on screens.
    expect(find.byKey(const Key('translation-coverage-notice')), findsNothing);
    expect(tester.takeException(), isNull);

    await controller.selectLocale(const Locale('fr'));
    await tester.pump();

    final cameraInFrench = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .orientation;
    expect(cameraInFrench.yawDegrees, closeTo(cameraBefore.yawDegrees, 0.001));
    expect(
      cameraInFrench.pitchDegrees,
      closeTo(cameraBefore.pitchDegrees, 0.001),
    );
    expect(
      cameraInFrench.fieldOfViewDegrees,
      closeTo(cameraBefore.fieldOfViewDegrees, 0.001),
    );
    expect(tester.state(find.byType(NarrationPanel)), narrationStateBefore);
    expect(
      Directionality.of(tester.element(find.byType(PanoramaViewer))),
      TextDirection.ltr,
    );
    expect(store.languageCode, 'fr');
    expect(tester.takeException(), isNull);
  });

  test(
    'locale preference loads supported values and rejects stale values',
    () async {
      final supportedStore = MemoryLocalePreferenceStore('fr');
      final supported = AppLocaleController(store: supportedStore);
      await supported.load();
      expect(supported.locale, const Locale('fr'));

      final stale = AppLocaleController(
        store: MemoryLocalePreferenceStore('unsupported'),
      );
      await stale.load();
      expect(stale.locale, isNull);

      supported.dispose();
      stale.dispose();
    },
  );
}

class _JourneyPanoramaLoader implements PanoramaTransitionLoader {
  final _images = <String, ui.Image>{};
  final _pendingDusk = Completer<void>();
  bool duskRequested = false;

  Future<void> prepare() async {
    for (final id in ['panorama-4k', 'panorama-period-b']) {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawColor(Colors.teal, BlendMode.src);
      final picture = recorder.endRecording();
      _images[id] = await picture.toImage(64, 32);
      picture.dispose();
    }
  }

  void finishDusk() => _pendingDusk.complete();

  void disposeUnused() {
    for (final image in _images.values) {
      image.dispose();
    }
  }

  @override
  Future<LoadedPanorama> load(
    PanoramaAsset asset,
    PanoramaLoadRequest request,
  ) async {
    if (asset.id == 'panorama-period-b') {
      duskRequested = true;
      await _pendingDusk.future;
    }
    if (request.isCancelled) throw StateError('Cancelled test panorama load.');
    return LoadedPanorama(assetId: asset.id, handle: _images.remove(asset.id)!);
  }

  @override
  Future<void> release(LoadedPanorama panorama) async {
    (panorama.handle as ui.Image).dispose();
  }
}
