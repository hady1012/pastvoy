import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Places the user has marked "I've been here", stored only on this device.
class VisitedPlacesController extends ChangeNotifier {
  VisitedPlacesController(this._store);

  static const storageKey = 'pastvoy.visited_places_v1';

  final KeyValueStore _store;
  Set<String> _ids = const {};
  bool _disposed = false;

  int get count => _ids.length;
  bool isVisited(String destinationId) => _ids.contains(destinationId);

  Future<void> load() async {
    try {
      final raw = await _store.read(storageKey);
      _ids = raw == null ? const {} : _decode(raw);
    } on Exception {
      _ids = const {};
    }
    if (!_disposed) notifyListeners();
  }

  /// Marks or unmarks [destinationId]. Returns `false` if saving failed, in
  /// which case nothing changes.
  Future<bool> setVisited(String destinationId, {required bool visited}) async {
    if (isVisited(destinationId) == visited) return true;
    final next = {..._ids};
    visited ? next.add(destinationId) : next.remove(destinationId);
    try {
      await _store.write(
        storageKey,
        next.isEmpty ? null : jsonEncode(next.toList()..sort()),
      );
    } on Exception {
      return false;
    }
    _ids = Set.unmodifiable(next);
    if (!_disposed) notifyListeners();
    return true;
  }

  static Set<String> _decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const {};
      return Set.unmodifiable(decoded.whereType<String>());
    } on FormatException {
      return const {};
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class VisitedPlacesScope extends InheritedNotifier<VisitedPlacesController> {
  const VisitedPlacesScope({
    required VisitedPlacesController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static VisitedPlacesController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<VisitedPlacesScope>()
      ?.notifier;
}
