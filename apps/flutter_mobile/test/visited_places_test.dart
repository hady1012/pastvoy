import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/visited/presentation/visited_places_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/reveal.dart';

void main() {
  group('VisitedPlacesController', () {
    test('marks, restores and unmarks visited places', () async {
      final store = MemoryKeyValueStore();
      final first = VisitedPlacesController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(first.count, 0);
      expect(await first.setVisited('petra-demo', visited: true), isTrue);
      expect(await first.setVisited('stonehenge', visited: true), isTrue);

      final restored = VisitedPlacesController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.count, 2);
      expect(restored.isVisited('petra-demo'), isTrue);

      expect(await restored.setVisited('petra-demo', visited: false), isTrue);
      expect(await restored.setVisited('stonehenge', visited: false), isTrue);
      expect(
        store.values.containsKey(VisitedPlacesController.storageKey),
        isFalse,
      );
    });

    test('a failed save changes nothing; bad data starts empty', () async {
      final store = MemoryKeyValueStore({
        VisitedPlacesController.storageKey: '{"bad": true}',
      });
      final controller = VisitedPlacesController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.count, 0);
      store.failWrite = true;
      expect(await controller.setVisited('petra-demo', visited: true), isFalse);
      expect(controller.isVisited('petra-demo'), isFalse);
    });
  });

  testWidgets('marking a place visited updates the Home progress', (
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

    final caesarea = find.text('Caesarea').first;
    await reveal(tester, caesarea, delta: 260);
    await tester.tap(caesarea);
    await tester.pumpAndSettle();

    final toggle = find.byKey(const Key('toggle-visited'));
    await tester.ensureVisible(toggle);
    await tester.pumpAndSettle();
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text('Visited'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    final progress = find.byKey(const Key('visited-progress'));
    try {
      await reveal(tester, progress, delta: -260);
    } on StateError {
      await reveal(tester, progress, delta: 260);
    }
    expect(find.text('Visited 1 of 12 places'), findsOneWidget);
  });
}
