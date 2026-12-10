import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/memory_saved_destinations_store.dart';

void main() {
  for (final language in ['he', 'ar', 'en']) {
    testWidgets('Home cards fit in $language at narrow and wide widths', (
      tester,
    ) async {
      final controller = AppLocaleController(
        store: MemoryLocalePreferenceStore(language),
      );
      addTearDown(controller.dispose);
      await controller.load();
      addTearDown(() => tester.binding.setSurfaceSize(null));
      for (final (width, factor) in [
        (320.0, 2.0),
        (800.0, 1.0),
        (1024.0, 2.0),
      ]) {
        await tester.binding.setSurfaceSize(Size(width, 900));
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(
              size: Size(width, 900),
              textScaler: TextScaler.linear(factor),
            ),
            child: TourGuyApp(
              localeController: controller,
              savedDestinationsStore: MemorySavedDestinationsStore(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final card = find.text('Caesarea');
        await tester.scrollUntilVisible(
          card,
          240,
          scrollable: find.byType(Scrollable).first,
        );
        expect(card, findsOneWidget);
        expect(
          MediaQuery.textScalerOf(tester.element(card)).scale(10),
          10 * factor,
        );
        expect(
          tester.takeException(),
          isNull,
          reason: '$language / $width / $factor',
        );
      }
    });
  }

  const open = Key('open-saved-destinations');
  const toggle = Key('toggle-saved-destination');
  const row = Key('saved-caesarea-demo');

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('home, details, restore, local content and removal journey', (
    tester,
  ) async {
    final store = MemorySavedDestinationsStore()..ids = ['obsolete-id'];
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(TourGuyApp(savedDestinationsStore: store));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Saved destinations'), findsOneWidget);
    await tap(tester, find.byKey(open));
    expect(find.textContaining('No saved destinations yet'), findsOneWidget);
    await tap(tester, find.byTooltip('Back'));
    final caesarea = find.text('Caesarea').first;
    await tester.scrollUntilVisible(
      caesarea,
      260,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tap(tester, caesarea);
    expect(find.byTooltip('Save destination'), findsOneWidget);
    await tap(tester, find.byKey(toggle));
    expect(find.byTooltip('Remove saved destination'), findsOneWidget);
    expect(store.ids, ['obsolete-id', 'caesarea-demo']);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(TourGuyApp(savedDestinationsStore: store));
    await tester.pumpAndSettle();
    await tap(tester, find.byKey(open));
    expect(find.byKey(row), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
    await tap(tester, find.byKey(row));
    expect(find.textContaining('PastVoy coastal journey'), findsOneWidget);
    expect(find.byKey(const Key('take-me-back-cta')), findsOneWidget);
    await tap(tester, find.byKey(toggle));
    await tap(tester, find.byTooltip('Back'));
    expect(find.byKey(row), findsNothing);
    expect(find.textContaining('No saved destinations yet'), findsOneWidget);
  });

  testWidgets('localized accessible labels and storage recovery', (
    tester,
  ) async {
    final store = MemorySavedDestinationsStore()
      ..ids = ['caesarea-demo']
      ..failRead = true
      ..failWrite = true;
    final locale = AppLocaleController(store: MemoryLocalePreferenceStore());
    addTearDown(locale.dispose);
    await locale.selectLocale(const Locale('he'));
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, savedDestinationsStore: store),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('יעדים שמורים'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byKey(open))),
      TextDirection.rtl,
    );
    await tap(tester, find.byKey(open));
    expect(find.text('לא ניתן לטעון את היעדים השמורים.'), findsOneWidget);
    store.failRead = false;
    await tap(tester, find.byType(TextButton));
    await tap(tester, find.byKey(row));
    expect(find.byTooltip('הסרת יעד שמור'), findsOneWidget);
    await tap(tester, find.byKey(toggle));
    expect(find.text('השינוי לא נשמר. אפשר לנסות שוב.'), findsOneWidget);
    expect(find.byTooltip('הסרת יעד שמור'), findsOneWidget);
  });
}
