import 'package:flutter/material.dart';

import 'app/tourguy_app.dart';
import 'core/auth/auth_controller.dart';
import 'core/auth/auth_service.dart';
import 'core/localization/app_locale_controller.dart';
import 'core/performance/performance_trace.dart';
import 'core/settings/app_settings.dart';
import 'core/storage/key_value_store.dart';
import 'features/discover/data/saved_destinations_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final startup = PerformanceTrace.startSpan('application_startup');
  PerformanceTrace.installFrameTimingObserver();
  final localeController = AppLocaleController();
  final settingsController = AppSettingsController();
  await Future.wait([localeController.load(), settingsController.load()]);
  final authController = AuthController(
    service: createConfiguredAuthService(courseDemoFallback: true),
  );
  WidgetsBinding.instance.addPostFrameCallback((_) {
    startup.finish(fields: const {'milestone': 'first_application_frame'});
  });
  runApp(
    TourGuyApp(
      localeController: localeController,
      settingsController: settingsController,
      authController: authController,
      savedDestinationsStore: PreferencesSavedDestinationsStore(),
      preferences: PreferencesKeyValueStore(),
      enableOnboarding: true,
      requireAuthentication: true,
    ),
  );
}
