import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'key_value_store.dart';

/// One value saved as JSON on the device.
///
/// Missing or damaged data gives [empty], so a bad entry never crashes a
/// screen. [decode] receives the decoded JSON and may throw on bad types.
class JsonValue<T> extends ChangeNotifier {
  JsonValue(
    this._store, {
    required this.storageName,
    required this.empty,
    required this.decode,
    required this.encode,
  }) : _value = empty;

  final KeyValueStore _store;
  final String storageName;
  final T empty;
  final T Function(Object? json) decode;
  final Object? Function(T value) encode;
  T _value;
  bool _disposed = false;

  /// The current value. Change it with [save], not directly.
  T get value => _value;

  /// Reads the value from storage and tells the screens that use it.
  Future<void> load() async {
    try {
      final raw = await _store.read(storageName);
      _value = raw == null ? empty : decode(jsonDecode(raw));
    } on Object catch (error) {
      debugPrint('$storageName: $error');
      _value = empty;
    }
    // Notifying after dispose is an error, and the app may close while the
    // storage is still being read.
    if (!_disposed) notifyListeners();
  }

  /// Saves [next] first and only then shows it.
  ///
  /// Returns `false`, and keeps the old value, if saving failed.
  Future<bool> save(T next) async {
    try {
      await _store.write(storageName, jsonEncode(encode(next)));
    } on Exception {
      return false;
    }
    _value = next;
    if (!_disposed) notifyListeners();
    return true;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
