import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class LocalePreferenceStore {
  Future<String?> readLanguageCode();
  Future<void> writeLanguageCode(String? languageCode);
}

class SharedPreferencesLocaleStore implements LocalePreferenceStore {
  SharedPreferencesLocaleStore({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _key = 'pastvoy.language_code';
  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> readLanguageCode() => _preferences.getString(_key);

  @override
  Future<void> writeLanguageCode(String? languageCode) async {
    if (languageCode == null) {
      await _preferences.remove(_key);
    } else {
      await _preferences.setString(_key, languageCode);
    }
  }
}

class MemoryLocalePreferenceStore implements LocalePreferenceStore {
  MemoryLocalePreferenceStore([this.languageCode]);

  String? languageCode;

  @override
  Future<String?> readLanguageCode() async => languageCode;

  @override
  Future<void> writeLanguageCode(String? languageCode) async {
    this.languageCode = languageCode;
  }
}

class AppLocaleController extends ChangeNotifier {
  AppLocaleController({LocalePreferenceStore? store})
    : _store = store ?? SharedPreferencesLocaleStore();

  static const supportedLocales = <Locale>[
    Locale('en'),
    Locale('he'),
    Locale('ar'),
    Locale('fr'),
    Locale('es'),
    Locale('de'),
    Locale('it'),
    Locale('pt'),
  ];

  final LocalePreferenceStore _store;
  Locale? _locale;

  Locale? get locale => _locale;

  Future<void> load() async {
    final languageCode = await _store.readLanguageCode();
    _locale = _supportedLocale(languageCode);
  }

  Future<void> selectLocale(Locale? locale) async {
    final supported = locale == null
        ? null
        : _supportedLocale(locale.languageCode);
    if (locale != null && supported == null) {
      throw ArgumentError.value(locale, 'locale', 'Unsupported locale');
    }
    if (_locale == supported) return;
    _locale = supported;
    notifyListeners();
    await _store.writeLanguageCode(supported?.languageCode);
  }

  static Locale? _supportedLocale(String? languageCode) {
    if (languageCode == null) return null;
    for (final locale in supportedLocales) {
      if (locale.languageCode == languageCode) return locale;
    }
    return null;
  }
}

class AppLocaleScope extends InheritedNotifier<AppLocaleController> {
  const AppLocaleScope({
    required AppLocaleController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AppLocaleController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppLocaleScope>();
    assert(scope != null, 'AppLocaleScope is missing from the widget tree.');
    return scope!.notifier!;
  }

  static AppLocaleController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLocaleScope>()?.notifier;
}
