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

  List<JsonValue<Object?>> get _values => [
    quizHistory,
    visitDates,
    ratings,
    trip,
    packing,
  ];

  Future<void> load() =>
      Future.wait([for (final value in _values) value.load()]);

  void dispose() {
    for (final value in _values) {
      value.dispose();
    }
  }

  Future<bool> addQuizAttempt(QuizAttempt attempt) => quizHistory.save(
    [attempt, ...quizHistory.value].take(maxQuizHistory).toList(),
  );

  /// Sets the visit date, or removes it when [date] is null.
  Future<bool> setVisitDate(String destinationId, DateTime? date) {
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

  /// Everything a backup contains.
  Set<String> get backupKeys => {
    for (final value in _values) value.storageName,
    QuizProgressController.storageKey,
    VisitNotesController.storageKey,
    VisitedPlacesController.storageKey,
    RecentlyViewedController.storageKey,
  };

  Future<String> createBackup() async {
    final data = <String, String>{};
    for (final key in backupKeys) {
      final value = await _store.read(key);
      if (value != null) data[key] = value;
    }
    return jsonEncode({'app': 'PastVoy', 'version': 1, 'data': data});
  }

  /// Replaces the saved data with [backup]. Returns `false`, leaving the data
  /// as it was, when the text is not a backup or could not be saved.
  Future<bool> restoreBackup(String backup) async {
    final Map<String, String> data;
    try {
      final json = jsonDecode(backup) as Map<String, dynamic>;
      if (json['app'] != 'PastVoy' || json['version'] != 1) return false;
      data = (json['data'] as Map<String, dynamic>).cast<String, String>();
      // Reading every entry finds damaged ones before anything is replaced.
      for (final entry in data.entries) {
        if (!backupKeys.contains(entry.key)) return false;
        final decoded = jsonDecode(entry.value);
        for (final value in _values) {
          if (value.storageName == entry.key) value.decode(decoded);
        }
      }
    } on Object {
      return false;
    }
    final previous = <String, String?>{};
    try {
      for (final key in backupKeys) {
        previous[key] = await _store.read(key);
      }
      for (final key in backupKeys) {
        await _store.write(key, data[key]);
      }
    } on Exception {
      for (final entry in previous.entries) {
        try {
          await _store.write(entry.key, entry.value);
        } on Exception catch (error) {
          debugPrint('${entry.key}: $error');
        }
      }
      return false;
    }
    await load();
    await onRestored?.call();
    return true;
  }
}

class MyDataScope extends InheritedWidget {
  const MyDataScope({required this.data, required super.child, super.key});

  final MyData data;

  static MyData? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MyDataScope>()?.data;

  @override
  bool updateShouldNotify(MyDataScope oldWidget) => oldWidget.data != data;
}
