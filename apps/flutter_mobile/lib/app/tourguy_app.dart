import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/auth/auth_controller.dart';
import '../core/auth/auth_service.dart';
import '../core/localization/app_locale_controller.dart';
import '../core/lock/app_lock_controller.dart';
import '../core/settings/app_settings.dart';
import '../core/storage/key_value_store.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/discover/data/saved_destinations_store.dart';
import '../features/discover/presentation/saved_destinations_controller.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/lock/presentation/lock_screen.dart';
import '../features/my_data/my_data.dart';
import '../features/onboarding/presentation/onboarding_controller.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/quiz/presentation/quiz_progress_controller.dart';
import '../features/recently_viewed/presentation/recently_viewed_controller.dart';
import '../features/visited/presentation/visited_places_controller.dart';
import '../features/settings/presentation/settings_controller.dart';
import '../features/visit_notes/presentation/visit_notes_controller.dart';
import '../l10n/app_localizations.dart';

class TourGuyApp extends StatefulWidget {
  const TourGuyApp({
    this.validatedPack,
    this.localeController,
    this.settingsController,
    this.authController,
    this.lockController,
    this.savedDestinationsStore,
    this.preferences,
    this.enableOnboarding = false,
    this.requireAuthentication = false,
    super.key,
  });

  final ValidatedContentPack? validatedPack;
  final AppLocaleController? localeController;
  final AppSettingsController? settingsController;

  /// When omitted, the sign-in mode comes from --dart-define values.
  final AuthController? authController;

  /// Inactivity auto-lock; created from the Auto-lock setting when omitted.
  final AppLockController? lockController;
  final SavedDestinationsStore? savedDestinationsStore;

  /// Local key-value storage for the Sprint 01 features (settings, quiz
  /// progress). When omitted, those features stay hidden, which keeps the
  /// original Course MVP widget tests unchanged.
  final KeyValueStore? preferences;

  /// Shows the first-launch introduction. Requires [preferences].
  final bool enableOnboarding;

  /// Production enables this explicitly. Direct widget construction keeps the
  /// existing feature tests independent from authentication infrastructure.
  final bool requireAuthentication;

  @override
  State<TourGuyApp> createState() => _TourGuyAppState();
}

class _TourGuyAppState extends State<TourGuyApp> with WidgetsBindingObserver {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late final AppLocaleController _localeController;
  late final AppSettingsController _appSettingsController;
  late final AuthController _authController;
  late final AppLockController _lockController;
  bool _lockRunning = false;
  late final bool _ownsLocale;
  late final bool _ownsAppSettings;
  late final bool _ownsAuth;
  late final bool _ownsLock;
  bool _wasAuthenticated = false;
  SavedDestinationsController? _savedDestinations;
  SettingsController? _settings;
  QuizProgressController? _quizProgress;
  OnboardingController? _onboarding;
  VisitNotesController? _visitNotes;
  RecentlyViewedController? _recentlyViewed;
  VisitedPlacesController? _visitedPlaces;
  MyData? _myData;

  @override
  void initState() {
    super.initState();
    _ownsLocale = widget.localeController == null;
    _ownsAppSettings = widget.settingsController == null;
    _ownsAuth = widget.authController == null;
    _localeController =
        widget.localeController ??
        AppLocaleController(store: MemoryLocalePreferenceStore());
    _appSettingsController =
        widget.settingsController ??
        AppSettingsController(store: MemorySettingsStore());
    _authController =
        widget.authController ??
        AuthController(service: createConfiguredAuthService());
    _ownsLock = widget.lockController == null;
    _lockController =
        widget.lockController ??
        AppLockController(
          timeout: _appSettingsController.settings.autoLockEnabled
              ? _appSettingsController.settings.autoLockTimeout
              : AppLockController.defaultTimeout,
        );
    _wasAuthenticated = _authController.isAuthenticated;
    _authController.addListener(_onAuthChanged);
    _appSettingsController.addListener(_onAppSettingsChanged);
    WidgetsBinding.instance.addObserver(this);
    _syncLock();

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
      _visitedPlaces = VisitedPlacesController(preferences);
      unawaited(_visitedPlaces!.load());
      _myData = MyData(preferences, onRestored: _reloadPersonalData);
      unawaited(_myData!.load());
      if (widget.enableOnboarding) {
        _onboarding = OnboardingController(preferences);
        unawaited(_onboarding!.load());
      }
    }
  }

  Future<void> _reloadPersonalData() async {
    await _quizProgress?.load();
    await _visitNotes?.load();
    await _recentlyViewed?.load();
    await _visitedPlaces?.load();
  }

  void _onAppSettingsChanged() {
    final settings = _appSettingsController.settings;
    if (settings.autoLockEnabled) {
      _lockController.timeout = settings.autoLockTimeout;
    }
    _syncLock();
  }

  /// The lock runs only for a signed-in user who turned auto-lock on.
  void _syncLock() {
    final shouldRun =
        _authController.isAuthenticated &&
        _appSettingsController.settings.autoLockEnabled;
    if (shouldRun && !_lockRunning) {
      _lockRunning = true;
      _lockController.start();
    } else if (!shouldRun && _lockRunning) {
      _lockRunning = false;
      _lockController.stop();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lockController.handleLifecycle(state);
  }

  @override
  Future<bool> didPopRoute() async => _lockController.isLocked;

  void _onAuthChanged() {
    final authenticated = _authController.isAuthenticated;
    if (_wasAuthenticated && !authenticated) {
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    }
    _wasAuthenticated = authenticated;
    _syncLock();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _authController.removeListener(_onAuthChanged);
    _appSettingsController.removeListener(_onAppSettingsChanged);
    if (_ownsLock) {
      _lockController.dispose();
    } else {
      _lockController.stop();
    }
    _savedDestinations?.dispose();
    _settings?.dispose();
    _quizProgress?.dispose();
    _onboarding?.dispose();
    _visitNotes?.dispose();
    _recentlyViewed?.dispose();
    _visitedPlaces?.dispose();
    _myData?.dispose();
    if (_ownsLocale) _localeController.dispose();
    if (_ownsAppSettings) _appSettingsController.dispose();
    if (_ownsAuth) _authController.dispose();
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
        animation: Listenable.merge([
          _localeController,
          _settings,
          _appSettingsController,
        ]),
        builder: (context, _) {
          final appSettings = _appSettingsController.settings;
          final reducedMotion =
              appSettings.reducedMotion || (_settings?.reduceMotion ?? false);
          return MaterialApp(
            navigatorKey: _navigatorKey,
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            theme: AppTheme.light(reducedMotion: reducedMotion),
            darkTheme: AppTheme.dark(reducedMotion: reducedMotion),
            themeMode: appSettings.themeMode,
            themeAnimationDuration: reducedMotion
                ? Duration.zero
                : kThemeAnimationDuration,
            locale: _localeController.locale,
            supportedLocales: AppLocaleController.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) {
              Widget content = AppLockLayer(
                child: child ?? const SizedBox.shrink(),
              );
              final sprintSettings = _settings;
              if (sprintSettings != null) {
                content = MediaQuery(
                  data: sprintSettings.apply(MediaQuery.of(context)),
                  child: content,
                );
              } else if (reducedMotion) {
                content = MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(disableAnimations: true),
                  child: content,
                );
              }
              return content;
            },
            home: _AuthGate(
              requireAuthentication:
                  widget.requireAuthentication || widget.authController != null,
              home: _home(),
            ),
          );
        },
      ),
    );
    Widget scoped = AuthScope(
      controller: _authController,
      child: AppLockScope(
        controller: _lockController,
        child: AppSettingsScope(controller: _appSettingsController, child: app),
      ),
    );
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
    final visitedPlaces = _visitedPlaces;
    if (visitedPlaces != null) {
      scoped = VisitedPlacesScope(controller: visitedPlaces, child: scoped);
    }
    final myData = _myData;
    if (myData != null) {
      scoped = MyDataScope(data: myData, child: scoped);
    }
    return scoped;
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate({required this.home, required this.requireAuthentication});

  final Widget home;
  final bool requireAuthentication;

  @override
  Widget build(BuildContext context) {
    if (!requireAuthentication) return home;
    final auth = AuthScope.of(context);
    return auth.isAuthenticated ? home : const LoginScreen();
  }
}
