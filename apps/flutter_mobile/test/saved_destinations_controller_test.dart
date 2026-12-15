import 'package:flutter_mobile/features/discover/presentation/saved_destinations_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/memory_saved_destinations_store.dart';

void main() {
  test(
    'persists, deduplicates, preserves order and removes saved IDs',
    () async {
      final store = MemorySavedDestinationsStore()..ids = ['a', 'a', 'b'];
      final first = SavedDestinationsController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(first.ids, ['a', 'b']);
      expect(await first.setSaved('a', saved: true), isTrue);
      expect(store.writes, 0);
      final write = first.setSaved('c', saved: true);
      expect(await first.setSaved('c', saved: true), isFalse);
      expect(await write, isTrue);
      final restored = SavedDestinationsController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.ids, ['a', 'b', 'c']);
      expect(await restored.setSaved('b', saved: false), isTrue);
      expect(store.ids, ['a', 'c']);
    },
  );

  test(
    'failed reads never overwrite data and failed writes retain last state',
    () async {
      final store = MemorySavedDestinationsStore()
        ..ids = ['a']
        ..failRead = true;
      final controller = SavedDestinationsController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.status, SavedDestinationsStatus.unavailable);
      expect(await controller.setSaved('b', saved: true), isFalse);
      expect(store.ids, ['a']);
      store.failRead = false;
      await controller.load();
      expect(controller.status, SavedDestinationsStatus.ready);
      store.failWrite = true;
      expect(await controller.setSaved('a', saved: false), isFalse);
      expect(controller.ids, ['a']);
      expect(store.ids, ['a']);
      expect(controller.canChange, isTrue);
    },
  );
}
