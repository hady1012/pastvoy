import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/auth/auth_controller.dart';
import '../core/auth/auth_service.dart';
import '../core/localization/app_locale_controller.dart';
import '../core/lock/app_lock_controller.dart';
import '../core/settings/app_settings.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/lock/presentation/lock_screen.dart';
import '../l10n/app_localizations.dart';

class TourGuyApp extends StatefulWidget {
  const TourGuyApp({
    this.validatedPack,
    this.localeController,
    this.settingsController,
    this.authController,
    this.lockController,
    super.key,
  });

  final ValidatedContentPack? validatedPack;
  final AppLocaleController? localeController;
  final AppSettingsController? settingsController;

  /// When omitted, the sign-in mode comes from --dart-define values (see
  /// [createConfiguredAuthService]); with nothing configured nobody can sign in.
  final AuthController? authController;

  /// Inactivity auto-lock; created from the Auto-lock setting when omitted.
  final AppLockController? lockController;

  @override
  State<TourGuyApp> createState() => _TourGuyAppState();
}

class _TourGuyAppState extends State<TourGuyApp> with WidgetsBindingObserver {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late final AppLocaleController _localeController;
  late final AppSettingsController _settingsController;
  late final AuthController _authController;
  late final AppLockController _lockController;
  late final bool _ownsLock;
  late final bool _ownsLocale;
  late final bool _ownsSettings;
  late final bool _ownsAuth;
  bool _wasAuthenticated = false;

  @override
  void initState() {
    super.initState();
    _ownsLocale = widget.localeController == null;
    _ownsSettings = widget.settingsController == null;
    _ownsAuth = widget.authController == null;
    _localeController =
        widget.localeController ??
        AppLocaleController(store: MemoryLocalePreferenceStore());
    _settingsController =
        widget.settingsController ??
        AppSettingsController(store: MemorySettingsStore());
    _authController =
        widget.authController ??
        AuthController(service: createConfiguredAuthService());
    _ownsLock = widget.lockController == null;
    _lockController =
        widget.lockController ??
        AppLockController(
          timeout: _settingsController.settings.autoLockTimeout,
        );
    _wasAuthenticated = _authController.isAuthenticated;
    _authController.addListener(_onAuthChanged);
    _settingsController.addListener(_onSettingsChanged);
    WidgetsBinding.instance.addObserver(this);
    if (_wasAuthenticated) _lockController.start();
  }

  void _onSettingsChanged() {
    _lockController.timeout = _settingsController.settings.autoLockTimeout;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // On the web, Flutter reports browser tab visibility as hidden/resumed.
    _lockController.handleLifecycle(state);
  }

  /// While locked, the system/browser back action must not pop the hidden
  /// screens behind the lock screen.
  @override
  Future<bool> didPopRoute() async => _lockController.isLocked;

  /// Protected screens are pushed on top of Home. When the session ends, every
  /// pushed route is removed so nothing behind the Login screen stays reachable.
  void _onAuthChanged() {
    final authenticated = _authController.isAuthenticated;
    if (_wasAuthenticated && !authenticated) {
      _lockController.stop();
      _navigatorKey.currentState?.popUntil((route) => route.isFirst);
    } else if (!_wasAuthenticated && authenticated) {
      _lockController.start();
    }
    _wasAuthenticated = authenticated;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _authController.removeListener(_onAuthChanged);
    _settingsController.removeListener(_onSettingsChanged);
    if (_ownsLock) {
      _lockController.dispose();
    } else {
      _lockController.stop();
    }
    if (_ownsLocale) _localeController.dispose();
    if (_ownsSettings) _settingsController.dispose();
    if (_ownsAuth) _authController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScope(
      controller: _authController,
      child: AppLockScope(
        controller: _lockController,
        child: AppSettingsScope(
          controller: _settingsController,
          child: AppLocaleScope(
            controller: _localeController,
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _localeController,
                _settingsController,
              ]),
              builder: (context, _) {
                final settings = _settingsController.settings;
                return MaterialApp(
                  navigatorKey: _navigatorKey,
                  debugShowCheckedModeBanner: false,
                  onGenerateTitle: (context) =>
                      AppLocalizations.of(context).appTitle,
                  theme: AppTheme.light(reducedMotion: settings.reducedMotion),
                  darkTheme: AppTheme.dark(
                    reducedMotion: settings.reducedMotion,
                  ),
                  themeMode: settings.themeMode,
                  themeAnimationDuration: settings.reducedMotion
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
                    Widget content = AppLockLayer(child: child!);
                    if (settings.reducedMotion) {
                      content = MediaQuery(
                        data: MediaQuery.of(context)
                            .copyWith(disableAnimations: true),
                        child: content,
                      );
                    }
                    return content;
                  },
                  home: _AuthGate(validatedPack: widget.validatedPack),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Login → Home. Home and everything pushed from it require a session.
class _AuthGate extends StatelessWidget {
  const _AuthGate({this.validatedPack});

  final ValidatedContentPack? validatedPack;

  @override
  Widget build(BuildContext context) {
    final auth = AuthScope.of(context);
    if (!auth.isAuthenticated) return const LoginScreen();
    return HomeScreen(
      repository: LocalDestinationRepository.instance,
      validatedPack: validatedPack,
    );
  }
}
