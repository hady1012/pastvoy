import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/settings/presentation/settings_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SettingsController', () {
    test('uses safe defaults and restores persisted choices', () async {
      final store = MemoryKeyValueStore();
      final first = SettingsController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(first.textSize, TextSizeOption.standard);
      expect(first.reduceMotion, isFalse);

      expect(await first.setTextSize(TextSizeOption.large), isTrue);
      expect(await first.setReduceMotion(true), isTrue);

      final restored = SettingsController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.textSize, TextSizeOption.large);
      expect(restored.reduceMotion, isTrue);
    });

    test(
      'unknown stored values and failed reads fall back to defaults',
      () async {
        final store = MemoryKeyValueStore({
          SettingsController.textSizeKey: 'huge',
        });
        final controller = SettingsController(store);
        addTearDown(controller.dispose);
        await controller.load();
        expect(controller.textSize, TextSizeOption.standard);

        store.failRead = true;
        final failing = SettingsController(store);
        addTearDown(failing.dispose);
        await failing.load();
        expect(failing.loaded, isTrue);
        expect(failing.textSize, TextSizeOption.standard);
      },
    );

    test('failed writes keep the previous value', () async {
      final store = MemoryKeyValueStore()..failWrite = true;
      final controller = SettingsController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(await controller.setTextSize(TextSizeOption.extraLarge), isFalse);
      expect(await controller.setReduceMotion(true), isFalse);
      expect(controller.textSize, TextSizeOption.standard);
      expect(controller.reduceMotion, isFalse);
    });

    test('apply never weakens device accessibility settings', () async {
      final controller = SettingsController(MemoryKeyValueStore());
      addTearDown(controller.dispose);
      await controller.load();
      const device = MediaQueryData(
        textScaler: TextScaler.linear(2),
        disableAnimations: true,
      );
      final standard = controller.apply(device);
      expect(standard.textScaler.scale(10), 20);
      expect(standard.disableAnimations, isTrue);

      await controller.setTextSize(TextSizeOption.large);
      final large = controller.apply(device);
      expect(large.textScaler.scale(10), 25);
      expect(large.disableAnimations, isTrue);
    });
  });

  testWidgets('Settings screen changes text size and reduced motion', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final store = MemoryKeyValueStore();
    final locale = AppLocaleController(store: MemoryLocalePreferenceStore());
    addTearDown(locale.dispose);
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, preferences: store),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Use device language'), findsOneWidget);

    final preview = find.byKey(const Key('settings-text-preview'));
    final before = MediaQuery.textScalerOf(tester.element(preview)).scale(10);
    await tester.tap(find.byKey(const Key('text-size-large')));
    await tester.pumpAndSettle();
    final after = MediaQuery.textScalerOf(tester.element(preview)).scale(10);
    expect(after, closeTo(before * 1.25, 0.001));
    expect(store.values[SettingsController.textSizeKey], 'large');

    final reduceMotion = find.byKey(const Key('settings-reduce-motion'));
    await tester.scrollUntilVisible(
      reduceMotion,
      120,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(reduceMotion);
    await tester.pumpAndSettle();
    expect(store.values[SettingsController.reduceMotionKey], 'true');
    expect(MediaQuery.disableAnimationsOf(tester.element(preview)), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Settings language tile opens the shared language picker', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final locale = AppLocaleController(store: MemoryLocalePreferenceStore());
    addTearDown(locale.dispose);
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, preferences: MemoryKeyValueStore()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('settings-language')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('language-he')));
    await tester.pumpAndSettle();
    expect(locale.locale, const Locale('he'));
    expect(find.text('הגדרות'), findsOneWidget);
  });
}
