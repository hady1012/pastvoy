import 'package:flutter/widgets.dart';

import '../data/saved_destinations_store.dart';

enum SavedDestinationsStatus { loading, ready, unavailable }

class SavedDestinationsController extends ChangeNotifier {
  SavedDestinationsController(this._store);

  final SavedDestinationsStore _store;
  List<String> _ids = const [];
  SavedDestinationsStatus _status = SavedDestinationsStatus.loading;
  bool _busy = false;
  bool _disposed = false;

  List<String> get ids => _ids;
  SavedDestinationsStatus get status => _status;
  bool get canChange => !_busy && _status == SavedDestinationsStatus.ready;
  bool contains(String id) => _ids.contains(id);

  Future<void> load() async {
    if (_busy || _disposed || _status == SavedDestinationsStatus.ready) return;
    _busy = true;
    _status = SavedDestinationsStatus.loading;
    notifyListeners();
    try {
      _ids = List.unmodifiable((await _store.read()).toSet());
      _status = SavedDestinationsStatus.ready;
    } on Exception {
      _status = SavedDestinationsStatus.unavailable;
    } finally {
      _busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<bool> setSaved(String id, {required bool saved}) async {
    if (!canChange || _disposed) return false;
    if (contains(id) == saved) return true;
    _busy = true;
    notifyListeners();
    final next = saved
        ? [..._ids, id]
        : _ids.where((value) => value != id).toList();
    try {
      await _store.write(next);
      _ids = List.unmodifiable(next);
      return true;
    } on Exception {
      return false;
    } finally {
      _busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class SavedDestinationsScope
    extends InheritedNotifier<SavedDestinationsController> {
  const SavedDestinationsScope({
    required SavedDestinationsController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static SavedDestinationsController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<SavedDestinationsScope>()
      ?.notifier;
}
