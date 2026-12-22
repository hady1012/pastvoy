import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/visit_notes/presentation/visit_notes_controller.dart';
import 'package:flutter_mobile/features/visit_notes/presentation/visit_notes_widgets.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/reveal.dart';

void main() {
  group('VisitNotesController', () {
    test('saves trimmed notes, deletes empty ones and restores', () async {
      final store = MemoryKeyValueStore();
      final first = VisitNotesController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(first.count, 0);

      expect(await first.save('petra-demo', '  Amazing Siq  '), isTrue);
      expect(first.noteFor('petra-demo'), 'Amazing Siq');
      expect(await first.save('caesarea-demo', 'Harbour'), isTrue);

      final restored = VisitNotesController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.count, 2);
      expect(restored.noteFor('caesarea-demo'), 'Harbour');

      expect(await restored.save('caesarea-demo', '   '), isTrue);
      expect(restored.noteFor('caesarea-demo'), isNull);
      expect(await restored.delete('petra-demo'), isTrue);
      expect(
        store.values.containsKey(VisitNotesController.storageKey),
        isFalse,
      );
    });

    test('rejects over-long notes and keeps state when writes fail', () async {
      final store = MemoryKeyValueStore();
      final controller = VisitNotesController(store);
      addTearDown(controller.dispose);
      await controller.load();
      final tooLong = 'x' * (VisitNotesController.maxLength + 1);
      expect(await controller.save('petra-demo', tooLong), isFalse);
      expect(controller.noteFor('petra-demo'), isNull);

      expect(await controller.save('petra-demo', 'kept'), isTrue);
      store.failWrite = true;
      expect(await controller.save('petra-demo', 'lost'), isFalse);
      expect(controller.noteFor('petra-demo'), 'kept');
    });

    test('corrupt or unreadable storage starts empty', () async {
      final store = MemoryKeyValueStore({
        VisitNotesController.storageKey: '[1, 2]',
      });
      final controller = VisitNotesController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.count, 0);
      store.failRead = true;
      await controller.load();
      expect(controller.count, 0);
    });
  });

  testWidgets('add, view and delete a visit note from the app', (tester) async {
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

    final edit = find.byKey(const Key('visit-note-edit'));
    await reveal(tester, edit, delta: 200);
    expect(
      find.text('You have not written anything about this place yet.'),
      findsOneWidget,
    );
    await tester.tap(edit);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('visit-note-field')),
      'Walked along the harbour at sunset.',
    );
    await tester.tap(find.byKey(const Key('visit-note-save')));
    await tester.pumpAndSettle();
    expect(find.text('Walked along the harbour at sunset.'), findsOneWidget);
    expect(find.text('Note saved'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    final openNotes = find.byKey(const Key('open-visit-notes'));
    await reveal(tester, openNotes, delta: 260);
    expect(find.text('My visit notes (1)'), findsOneWidget);
    await tester.tap(openNotes);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('note-caesarea-demo')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('note-caesarea-demo')));
    await tester.pumpAndSettle();
    await reveal(tester, edit, delta: 200);
    await tester.tap(edit);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('visit-note-delete')));
    await tester.pumpAndSettle();
    expect(find.text('Note deleted'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('visit-notes-empty')), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('search filters visit notes by place or text', (tester) async {
    final controller = VisitNotesController(MemoryKeyValueStore());
    addTearDown(controller.dispose);
    await controller.load();
    await controller.save('petra-demo', 'Walked the Siq at dawn');
    await controller.save('stonehenge', 'Windy and cold');
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: VisitNotesScreen(
          repository: LocalDestinationRepository.instance,
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('note-petra-demo')), findsOneWidget);
    expect(find.byKey(const ValueKey('note-stonehenge')), findsOneWidget);

    final search = find.byKey(const Key('visit-notes-search'));
    await tester.enterText(search, 'siq');
    await tester.pump();
    expect(find.byKey(const ValueKey('note-petra-demo')), findsOneWidget);
    expect(find.byKey(const ValueKey('note-stonehenge')), findsNothing);

    await tester.enterText(search, 'stoneh');
    await tester.pump();
    expect(find.byKey(const ValueKey('note-stonehenge')), findsOneWidget);
    expect(find.byKey(const ValueKey('note-petra-demo')), findsNothing);

    await tester.enterText(search, 'nothing like this');
    await tester.pump();
    expect(find.byKey(const Key('visit-notes-no-matches')), findsOneWidget);
  });
}
