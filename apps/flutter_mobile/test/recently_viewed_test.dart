import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/recently_viewed/presentation/recently_viewed_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RecentlyViewedController', () {
    test('keeps newest first, removes duplicates and caps the list', () async {
      final store = MemoryKeyValueStore();
      final controller = RecentlyViewedController(store);
      addTearDown(controller.dispose);
      await controller.load();
      for (final id in ['a', 'b', 'c', 'd', 'e', 'f']) {
        await controller.record(id);
      }
      expect(controller.ids, ['f', 'e', 'd', 'c', 'b']);
      await controller.record('d');
      expect(controller.ids, ['d', 'f', 'e', 'c', 'b']);
      final writes = store.writes;
      await controller.record('d');
      expect(store.writes, writes, reason: 'same first item is a no-op');

      final restored = RecentlyViewedController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.ids, ['d', 'f', 'e', 'c', 'b']);
    });

    test('clear empties storage; failures are handled', () async {
      final store = MemoryKeyValueStore();
      final controller = RecentlyViewedController(store);
      addTearDown(controller.dispose);
      await controller.load();
      await controller.record('a');
      expect(await controller.clear(), isTrue);
      expect(controller.ids, isEmpty);
      expect(store.values, isEmpty);

      store.failWrite = true;
      await controller.record('b');
      expect(controller.ids, ['b'], reason: 'session still shows the visit');
      expect(await controller.clear(), isFalse);
      expect(controller.ids, ['b']);
    });

    test('corrupt storage starts with an empty history', () async {
      final store = MemoryKeyValueStore({
        RecentlyViewedController.storageKey: '{"oops": true}',
      });
      final controller = RecentlyViewedController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.ids, isEmpty);
    });
  });

  testWidgets('opening a destination adds it to Recently viewed on Home', (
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

    final empty = find.byKey(const Key('recently-viewed-empty'));
    await tester.scrollUntilVisible(
      empty,
      260,
      scrollable: find.byType(Scrollable).first,
    );
    expect(empty, findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Petra').first,
      -260,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Petra').first);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    final chip = find.byKey(const ValueKey('recent-petra-demo'));
    await tester.scrollUntilVisible(
      chip,
      260,
      scrollable: find.byType(Scrollable).first,
    );
    expect(chip, findsOneWidget);
    expect(store.values[RecentlyViewedController.storageKey], contains('petra'));

    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.text('Petra'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();

    final clear = find.byKey(const Key('clear-recently-viewed'));
    await tester.scrollUntilVisible(
      clear,
      260,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(clear);
    await tester.pumpAndSettle();
    expect(chip, findsNothing);
    expect(find.byKey(const Key('recently-viewed-empty')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
