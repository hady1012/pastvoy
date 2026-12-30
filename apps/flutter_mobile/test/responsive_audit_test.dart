import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/toolbox/presentation/trip_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/toolbox_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/packing_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/compare_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/badges_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/backup_screen.dart';
import 'package:flutter_mobile/features/quiz/presentation/flashcards_screen.dart';
import 'package:flutter_mobile/features/my_data/my_data.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/core/auth/auth_controller.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/lock/app_lock_controller.dart';
import 'package:flutter_mobile/core/settings/app_settings.dart';
import 'package:flutter_mobile/core/theme/app_theme.dart';
import 'package:flutter_mobile/features/auth/presentation/login_screen.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/discover_screen.dart';
import 'package:flutter_mobile/features/home/presentation/home_screen.dart';
import 'package:flutter_mobile/features/lock/presentation/lock_screen.dart';
import 'package:flutter_mobile/features/settings/presentation/settings_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';

/// Phone widths requested for the PastVoy layout review (logical pixels).
const _phones = [Size(360, 780), Size(393, 852), Size(430, 932)];

/// Locale and text-scale combinations: LTR, RTL, and large accessibility text.
const _variants = [
  (Locale('en'), 1.0),
  (Locale('ar'), 1.0),
  (Locale('he'), 1.3),
  (Locale('en'), 2.0),
  (Locale('ar'), 2.0),
];

Future<void> _pumpScreen(
  WidgetTester tester, {
  required Size size,
  required Locale locale,
  required double textScale,
  required Widget home,
  AuthController? auth,
}) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final lock = AppLockController();
  addTearDown(lock.dispose);
  await tester.pumpWidget(
    AuthScope(
      controller: auth ?? signedInAuth(),
      child: AppLockScope(
        controller: lock,
        child: AppSettingsScope(
          controller: AppSettingsController(store: MemorySettingsStore()),
          child: AppLocaleScope(
            controller: AppLocaleController(
              store: MemoryLocalePreferenceStore(),
            ),
            child: MaterialApp(
              theme: AppTheme.light(),
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocaleController.supportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(textScale)),
                child: child!,
              ),
              home: home,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// Scrolls every scrollable to its end so lazily built content is laid out
/// too, failing on any overflow or layout exception along the way.
void _expectNoLayoutError(WidgetTester tester) {
  final error = tester.takeException();
  if (error != null) {
    fail(error is FlutterError ? error.toStringDeep() : error.toString());
  }
}

Future<void> _scrollThrough(WidgetTester tester) async {
  _expectNoLayoutError(tester);
  final scrollables = find.byType(Scrollable);
  for (var i = 0; i < 12; i++) {
    if (scrollables.evaluate().isEmpty) break;
    await tester.drag(scrollables.first, const Offset(0, -500));
    await tester.pump(const Duration(milliseconds: 50));
    _expectNoLayoutError(tester);
  }
}

MyData _toolData() {
  final data = MyData(MemoryKeyValueStore());
  data.trip.save(['petra-demo', 'acropolis-athens', 'great-wall']);
  return data;
}

void main() {
  final caesarea = LocalDestinationRepository.instance.destinations.firstWhere(
    (destination) => destination.name == 'Caesarea',
  );
  final screens = <String, Widget Function()>{
    'Login': () => const LoginScreen(),
    'Home': () => HomeScreen(repository: LocalDestinationRepository.instance),
    'Discover': () =>
        DiscoverScreen(repository: LocalDestinationRepository.instance),
    'Site details': () => DestinationDetailsScreen(destination: caesarea),
    'Travel tools': () => const ToolboxScreen(),
    'Compare': () => const CompareScreen(),
    'Flashcards': () => const FlashcardsScreen(),
    'Trip': () => TripScreen(data: _toolData()),
    'Packing': () => PackingScreen(data: _toolData()),
    'Badges': () => BadgesScreen(data: _toolData()),
    'Backup': () => BackupScreen(data: _toolData()),
    'Settings': () => const SettingsScreen(),
    'Lock screen': () => const LockScreen(),
  };

  for (final MapEntry(key: name, value: build) in screens.entries) {
    for (final size in _phones) {
      for (final (locale, scale) in _variants) {
        final label =
            '$name fits ${size.width.toInt()}x${size.height.toInt()} '
            '${locale.languageCode} text ${scale}x';
        testWidgets(label, (tester) async {
          await _pumpScreen(
            tester,
            size: size,
            locale: locale,
            textScale: scale,
            home: build(),
            auth: name == 'Login' ? signedOutAuth() : null,
          );
          final anchor = name == 'Lock screen'
              ? find.byKey(const Key('lock-screen'))
              : find.byType(Scaffold).first;
          final direction = Directionality.of(tester.element(anchor));
          expect(
            direction,
            locale.languageCode == 'en' ? TextDirection.ltr : TextDirection.rtl,
          );
          if (name == 'Lock screen') {
            await tester.tap(find.byKey(const Key('lock-unlock')));
            await tester.pump();
          }
          await _scrollThrough(tester);
        });
      }
    }
  }
  // The Take Me Back experience (timeline, 360° viewer, narration, Ask
  // PastVoy) is covered at 430 px with 2x RTL text by timeline_ui_test.dart
  // and by the journeys in widget_test.dart.
}
