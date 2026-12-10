import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Remembers the best quiz score per destination on the device.
class QuizProgressController extends ChangeNotifier {
  QuizProgressController(this._store);

  static const storageKey = 'pastvoy.quiz.best_scores_v1';

  final KeyValueStore _store;
  Map<String, int> _best = const {};
  bool _disposed = false;

  int? bestScore(String destinationId) => _best[destinationId];

  Future<void> load() async {
    try {
      final raw = await _store.read(storageKey);
      _best = raw == null ? const {} : _decode(raw);
    } on Exception {
      _best = const {};
    }
    if (!_disposed) notifyListeners();
  }

  /// Saves [score] if it beats the stored best. Returns `true` when the score
  /// is a new personal best that was stored successfully.
  Future<bool> recordScore(String destinationId, int score) async {
    final previous = _best[destinationId];
    if (previous != null && previous >= score) return false;
    final next = {..._best, destinationId: score};
    try {
      await _store.write(storageKey, jsonEncode(next));
    } on Exception {
      return false;
    }
    _best = Map.unmodifiable(next);
    if (!_disposed) notifyListeners();
    return true;
  }

  static Map<String, int> _decode(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const {};
      return Map.unmodifiable({
        for (final entry in decoded.entries)
          if (entry.value is int) entry.key: entry.value as int,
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

class QuizProgressScope extends InheritedNotifier<QuizProgressController> {
  const QuizProgressScope({
    required QuizProgressController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static QuizProgressController? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<QuizProgressScope>()
      ?.notifier;
}
