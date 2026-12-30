import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../../core/storage/json_value.dart';
import '../../core/storage/key_value_store.dart';
import '../quiz/presentation/quiz_progress_controller.dart';
import '../recently_viewed/presentation/recently_viewed_controller.dart';
import '../visit_notes/presentation/visit_notes_controller.dart';
import '../visited/presentation/visited_places_controller.dart';

/// One finished quiz. [quizId] is a destination id or [mixedQuizId].
class QuizAttempt {
  const QuizAttempt({
    required this.quizId,
    required this.score,
    required this.total,
    required this.finishedAt,
  });

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
    quizId: json['quiz'] as String,
    score: json['score'] as int,
    total: json['total'] as int,
    finishedAt: DateTime.parse(json['at'] as String),
  );

  static const mixedQuizId = 'mixed';

  final String quizId;
  final int score;
  final int total;
  final DateTime finishedAt;

  Map<String, Object> toJson() => {
    'quiz': quizId,
    'score': score,
    'total': total,
    'at': finishedAt.toIso8601String(),
  };
}

/// The packing list: which items are packed and which ones the user added.
class PackingState {
  const PackingState({this.packed = const {}, this.custom = const []});

  final Set<String> packed;
  final List<String> custom;
}

/// Personal data of the travel tools, saved only on this device.
///
/// Each kind of data is one [JsonValue]. `decode` turns the saved JSON into
/// Dart objects and `encode` does the opposite.
class MyData {
  MyData(this._store, {this.onRestored})
    : quizHistory = JsonValue(
        _store,
        storageName: 'pastvoy.quiz_history_v1',
        empty: const [],
        decode: (json) => [
          for (final item in json! as List<dynamic>)
            QuizAttempt.fromJson(item as Map<String, dynamic>),
        ],
        encode: (value) => [for (final attempt in value) attempt.toJson()],
      ),
      visitDates = JsonValue(
        _store,
        storageName: 'pastvoy.visit_dates_v1',
        empty: const {},
        decode: (json) => (json! as Map<String, dynamic>).map(
          (id, date) => MapEntry(id, DateTime.parse(date as String)),
        ),
        encode: (value) =>
            value.map((id, date) => MapEntry(id, date.toIso8601String())),
      ),
      ratings = JsonValue(
        _store,
        storageName: 'pastvoy.ratings_v1',
        empty: const {},
        decode: (json) => {
          for (final entry in (json! as Map<String, dynamic>).entries)
            entry.key: (entry.value as int).clamp(1, 5),
        },
        encode: (value) => value,
      ),
      trip = JsonValue(
        _store,
        storageName: 'pastvoy.trip_v1',
        empty: const [],
        decode: (json) => (json! as List<dynamic>).cast<String>().toList(),
        encode: (value) => value,
      ),
      packing = JsonValue(
        _store,
        storageName: 'pastvoy.packing_v1',
        empty: const PackingState(),
        decode: (json) {
          final map = json! as Map<String, dynamic>;
          return PackingState(
            packed: {...(map['packed'] as List<dynamic>).cast<String>()},
            custom: [...(map['custom'] as List<dynamic>).cast<String>()],
          );
        },
        encode: (value) => {
          'packed': value.packed.toList(),
          'custom': value.custom,
        },
      );

  static const maxQuizHistory = 50;

  final KeyValueStore _store;

  /// Reloads the other controllers after a backup was restored.
  final Future<void> Function()? onRestored;

  /// Newest first.
  final JsonValue<List<QuizAttempt>> quizHistory;
  final JsonValue<Map<String, DateTime>> visitDates;

  /// One to five stars per destination.
  final JsonValue<Map<String, int>> ratings;

  /// Destination ids in travel order.
  final JsonValue<List<String>> trip;
  final JsonValue<PackingState> packing;

  /// All values in one list, for actions that apply to every one of them.
  List<JsonValue<Object?>> get _values => [
    quizHistory,
    visitDates,
    ratings,
    trip,
    packing,
  ];

  /// Reads everything from storage when the app starts.
  Future<void> load() =>
      Future.wait([for (final value in _values) value.load()]);

  void dispose() {
    for (final value in _values) {
      value.dispose();
    }
  }

  /// Adds a quiz at the top of the history and drops the oldest ones.
  Future<bool> addQuizAttempt(QuizAttempt attempt) => quizHistory.save(
    [attempt, ...quizHistory.value].take(maxQuizHistory).toList(),
  );

  /// Sets the visit date, or removes it when [date] is null.
  Future<bool> setVisitDate(String destinationId, DateTime? date) {
    // Change a copy: the saved value must stay as it is if saving fails.
    final next = {...visitDates.value}..remove(destinationId);
    if (date != null) next[destinationId] = date;
    return visitDates.save(next);
  }

  /// Sets one to five [stars]; choosing the current rating removes it.
  Future<bool> rate(String destinationId, int stars) {
    final next = {...ratings.value};
    if (next[destinationId] == stars) {
      next.remove(destinationId);
    } else {
      next[destinationId] = stars.clamp(1, 5);
    }
    return ratings.save(next);
  }

  /// The storage names of everything a backup contains.
  Set<String> get backupKeys => {
    for (final value in _values) value.storageName,
    QuizProgressController.storageKey,
    VisitNotesController.storageKey,
    VisitedPlacesController.storageKey,
    RecentlyViewedController.storageKey,
  };

  /// Returns all saved data as one JSON text that the user can copy.
  Future<String> createBackup() async {
    final saved = await _readAll();
    // Names without a value have nothing to back up.
    saved.removeWhere((name, value) => value == null);
    return jsonEncode({'app': 'PastVoy', 'version': 1, 'data': saved});
  }

  /// Replaces the saved data with [backup].
  ///
  /// The text is checked completely before anything is replaced, and the old
  /// data is put back if saving fails. In both cases this returns `false`.
  Future<bool> restoreBackup(String backup) async {
    final data = _parseBackup(backup);
    if (data == null) return false;
    Map<String, String?>? old;
    try {
      old = await _readAll();
      await _writeAll(data);
    } on Exception {
      if (old != null) await _putBack(old);
      return false;
    }
    // The screens still show the old values until everything is read again.
    await load();
    await onRestored?.call();
    return true;
  }

  Future<Map<String, String?>> _readAll() async => {
    for (final key in backupKeys) key: await _store.read(key),
  };

  /// Saves every value; a name that is missing from [data] is cleared.
  Future<void> _writeAll(Map<String, String?> data) async {
    for (final key in backupKeys) {
      await _store.write(key, data[key]);
    }
  }

  Future<void> _putBack(Map<String, String?> old) async {
    try {
      await _writeAll(old);
    } on Exception catch (error) {
      debugPrint('Old data could not be put back: $error');
    }
  }

  /// Checks the backup text and returns its data, or null when it is wrong.
  Map<String, String>? _parseBackup(String backup) {
    try {
      final json = jsonDecode(backup) as Map<String, dynamic>;
      if (json['app'] != 'PastVoy' || json['version'] != 1) return null;
      final data = {
        for (final entry in (json['data'] as Map<String, dynamic>).entries)
          entry.key: entry.value as String,
      };
      if (!backupKeys.containsAll(data.keys)) return null;
      // Decoding throws when a value is damaged.
      for (final value in _values) {
        final text = data[value.storageName];
        if (text != null) value.decode(jsonDecode(text));
      }
      return data;
    } on Object {
      return null;
    }
  }
}

/// Gives every screen below it access to [MyData].
class MyDataScope extends InheritedWidget {
  const MyDataScope({required this.data, required super.child, super.key});

  final MyData data;

  static MyData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MyDataScope>()?.data;

  @override
  bool updateShouldNotify(MyDataScope oldWidget) => oldWidget.data != data;
}
