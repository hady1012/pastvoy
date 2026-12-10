import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/onboarding/presentation/onboarding_controller.dart';
import 'package:flutter_test/flutter_test.dart';

Future<AppLocaleController> _english(WidgetTester tester) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final locale = AppLocaleController(store: MemoryLocalePreferenceStore('en'));
  addTearDown(locale.dispose);
  await locale.load();
  return locale;
}

void main() {
  group('OnboardingController', () {
    test('first launch is not completed and completion persists', () async {
      final store = MemoryKeyValueStore();
      final first = OnboardingController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(first.loaded, isTrue);
      expect(first.completed, isFalse);
      await first.complete();

      final second = OnboardingController(store);
      addTearDown(second.dispose);
      await second.load();
      expect(second.completed, isTrue);
    });

    test('storage failures never block the app', () async {
      final store = MemoryKeyValueStore()
        ..failRead = true
        ..failWrite = true;
      final controller = OnboardingController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.loaded, isTrue);
      expect(controller.completed, isFalse);
      await controller.complete();
      expect(controller.completed, isTrue);
    });
  });

  testWidgets('first launch walks through the introduction to Home', (
    tester,
  ) async {
    final locale = await _english(tester);
    final store = MemoryKeyValueStore();
    await tester.pumpWidget(
      TourGuyApp(
        localeController: locale,
        preferences: store,
        enableOnboarding: true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Discover historical places'), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboarding-next')));
    await tester.pumpAndSettle();
    expect(find.text('Take Me Back'), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboarding-next')));
    await tester.pumpAndSettle();
    expect(find.text('Get started'), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboarding-next')));
    await tester.pumpAndSettle();

    expect(find.text('Featured destinations'), findsOneWidget);
    expect(store.values[OnboardingController.storageKey], 'true');
    expect(tester.takeException(), isNull);
  });

  testWidgets('Skip goes to Home and the intro is not shown again', (
    tester,
  ) async {
    final locale = await _english(tester);
    final store = MemoryKeyValueStore();
    await tester.pumpWidget(
      TourGuyApp(
        localeController: locale,
        preferences: store,
        enableOnboarding: true,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('onboarding-skip')));
    await tester.pumpAndSettle();
    expect(find.text('Featured destinations'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      TourGuyApp(
        localeController: locale,
        preferences: store,
        enableOnboarding: true,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('onboarding-skip')), findsNothing);
    expect(find.text('Featured destinations'), findsOneWidget);
  });

  testWidgets('Settings can replay the introduction', (tester) async {
    final locale = await _english(tester);
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, preferences: MemoryKeyValueStore()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    final tile = find.byKey(const Key('settings-show-intro'));
    await tester.scrollUntilVisible(
      tile,
      120,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(tile);
    await tester.pumpAndSettle();
    expect(find.text('Discover historical places'), findsOneWidget);
    await tester.tap(find.byKey(const Key('onboarding-skip')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
  });
}
