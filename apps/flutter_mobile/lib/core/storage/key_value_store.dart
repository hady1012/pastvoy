import 'package:shared_preferences/shared_preferences.dart';

/// Small persistence boundary shared by the Sprint 01 features.
///
/// Features depend on this interface instead of SharedPreferences directly so
/// controllers can be unit-tested with [MemoryKeyValueStore] and failures can
/// be simulated without a device.
abstract interface class KeyValueStore {
  Future<String?> read(String key);

  /// Writes [value] for [key]. A `null` value removes the key.
  Future<void> write(String key, String? value);
}

class PreferencesKeyValueStore implements KeyValueStore {
  PreferencesKeyValueStore({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> read(String key) => _preferences.getString(key);

  @override
  Future<void> write(String key, String? value) async {
    if (value == null) {
      await _preferences.remove(key);
    } else {
      await _preferences.setString(key, value);
    }
  }
}

class MemoryKeyValueStore implements KeyValueStore {
  MemoryKeyValueStore([Map<String, String>? initial])
    : values = {...?initial};

  final Map<String, String> values;
  bool failRead = false;
  bool failWrite = false;
  int writes = 0;

  @override
  Future<String?> read(String key) async {
    if (failRead) throw Exception('Read failed');
    return values[key];
  }

  @override
  Future<void> write(String key, String? value) async {
    if (failWrite) throw Exception('Write failed');
    writes++;
    if (value == null) {
      values.remove(key);
    } else {
      values[key] = value;
    }
  }
}
