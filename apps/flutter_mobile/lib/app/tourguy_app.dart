import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/localization/app_locale_controller.dart';
import '../core/storage/key_value_store.dart';
import '../core/theme/app_theme.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/discover/data/saved_destinations_store.dart';
import '../features/discover/presentation/saved_destinations_controller.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/onboarding/presentation/onboarding_controller.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/quiz/presentation/quiz_progress_controller.dart';
import '../features/recently_viewed/presentation/recently_viewed_controller.dart';
import '../features/settings/presentation/settings_controller.dart';
import '../features/visit_notes/presentation/visit_notes_controller.dart';
import '../l10n/app_localizations.dart';

class TourGuyApp extends StatefulWidget {
  const TourGuyApp({
    this.validatedPack,
    this.localeController,
    this.savedDestinationsStore,
    this.preferences,
    this.enableOnboarding = false,
    super.key,
  });

  final ValidatedContentPack? validatedPack;
  final AppLocaleController? localeController;
  final SavedDestinationsStore? savedDestinationsStore;

  /// Local key-value storage for the Sprint 01 features (settings, quiz
  /// progress). When omitted, those features stay hidden, which keeps the
  /// original Course MVP widget tests unchanged.
  final KeyValueStore? preferences;

  /// Shows the first-launch introduction. Requires [preferences].
  final bool enableOnboarding;

  @override
  State<TourGuyApp> createState() => _TourGuyAppState();
}

class _TourGuyAppState extends State<TourGuyApp> {
  late final AppLocaleController _localeController;
  late final bool _ownsController;
  SavedDestinationsController? _savedDestinations;
  SettingsController? _settings;
  QuizProgressController? _quizProgress;
  OnboardingController? _onboarding;
  VisitNotesController? _visitNotes;
  RecentlyViewedController? _recentlyViewed;

  @override
  void initState() {
    super.initState();
    final store = widget.savedDestinationsStore;
    if (store != null) {
      final controller = SavedDestinationsController(store);
      _savedDestinations = controller;
      unawaited(controller.load());
    }
    final preferences = widget.preferences;
    if (preferences != null) {
      _settings = SettingsController(preferences);
      unawaited(_settings!.load());
      _quizProgress = QuizProgressController(preferences);
      unawaited(_quizProgress!.load());
      _visitNotes = VisitNotesController(preferences);
      unawaited(_visitNotes!.load());
      _recentlyViewed = RecentlyViewedController(preferences);
      unawaited(_recentlyViewed!.load());
      if (widget.enableOnboarding) {
        _onboarding = OnboardingController(preferences);
        unawaited(_onboarding!.load());
      }
    }
    _ownsController = widget.localeController == null;
    _localeController =
        widget.localeController ??
        AppLocaleController(store: MemoryLocalePreferenceStore());
  }

  @override
  void dispose() {
    _savedDestinations?.dispose();
    _settings?.dispose();
    _quizProgress?.dispose();
    _onboarding?.dispose();
    _visitNotes?.dispose();
    _recentlyViewed?.dispose();
    if (_ownsController) _localeController.dispose();
    super.dispose();
  }

  Widget _home() {
    final home = HomeScreen(
      repository: LocalDestinationRepository.instance,
      validatedPack: widget.validatedPack,
    );
    final onboarding = _onboarding;
    if (onboarding == null) return home;
    return OnboardingGate(
      controller: onboarding,
      home: home,
      introduction: OnboardingScreen(onFinished: onboarding.complete),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = AppLocaleScope(
      controller: _localeController,
      child: AnimatedBuilder(
        animation: Listenable.merge([_localeController, _settings]),
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          theme: AppTheme.light(),
          locale: _localeController.locale,
          supportedLocales: AppLocaleController.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            final settings = _settings;
            final content = child ?? const SizedBox.shrink();
            if (settings == null) return content;
            return MediaQuery(
              data: settings.apply(MediaQuery.of(context)),
              child: content,
            );
          },
          home: _home(),
        ),
      ),
    );
    Widget scoped = app;
    final saved = _savedDestinations;
    if (saved != null) {
      scoped = SavedDestinationsScope(controller: saved, child: scoped);
    }
    final settings = _settings;
    if (settings != null) {
      scoped = SettingsScope(controller: settings, child: scoped);
    }
    final quizProgress = _quizProgress;
    if (quizProgress != null) {
      scoped = QuizProgressScope(controller: quizProgress, child: scoped);
    }
    final visitNotes = _visitNotes;
    if (visitNotes != null) {
      scoped = VisitNotesScope(controller: visitNotes, child: scoped);
    }
    final recentlyViewed = _recentlyViewed;
    if (recentlyViewed != null) {
      scoped = RecentlyViewedScope(controller: recentlyViewed, child: scoped);
    }
    return scoped;
  }
}
