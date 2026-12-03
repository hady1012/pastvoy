import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SavedDestinationsStore {
  Future<List<String>> read();
  Future<void> write(List<String> ids);
}

class PreferencesSavedDestinationsStore implements SavedDestinationsStore {
  PreferencesSavedDestinationsStore({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const storageKey = 'saved_destination_ids_v1';
  final SharedPreferencesAsync _preferences;

  @override
  Future<List<String>> read() async =>
      await _preferences.getStringList(storageKey) ?? const [];

  @override
  Future<void> write(List<String> ids) =>
      _preferences.setStringList(storageKey, ids);
}
