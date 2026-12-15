import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Personal visit notes per destination, stored only on this device.
class VisitNotesController extends ChangeNotifier {
  VisitNotesController(this._store);

  static const storageKey = 'pastvoy.visit_notes_v1';
  static const maxLength = 500;

  final KeyValueStore _store;
  Map<String, String> _notes = const {};
  bool _disposed = false;

  /// Destination ids that have a note, most recently edited last.
  List<String> get destinationIds => _notes.keys.toList();
  int get count => _notes.length;
  String? noteFor(String destinationId) => _notes[destinationId];

  Future<void> load() async {
    try {
      final raw = await _store.read(storageKey);
      _notes = raw == null ? const {} : _decode(raw);
    } on Exception {
      _notes = const {};
    }
    if (!_disposed) notifyListeners();
  }

  /// Saves the trimmed [text]; empty text deletes the note. Text longer than
  /// [maxLength] is rejected. Returns `false` if nothing was stored.
  Future<bool> save(String destinationId, String text) async {
    final trimmed = text.trim();
    if (trimmed.length > maxLength) return false;
    final next = {..._notes}..remove(destinationId);
    if (trimmed.isNotEmpty) next[destinationId] = trimmed;
    try {
      await _store.write(storageKey, next.isEmpty ? null : jsonEncode(next));
    } on Exception {
      return false;
    }
    _notes = Map.unmodifiable(next);
    if (!_disposed) notifyListeners();
    return true;
  }

  Future<bool> delete(String destinationId) => save(destinationId, '');

  static Map<String, String> _decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const {};
      return Map.unmodifiable({
        for (final entry in decoded.entries)
          if (entry.value is String && (entry.value as String).isNotEmpty)
            entry.key: entry.value as String,
      });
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

class VisitNotesScope extends InheritedNotifier<VisitNotesController> {
  const VisitNotesScope({
    required VisitNotesController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static VisitNotesController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<VisitNotesScope>()?.notifier;
}
