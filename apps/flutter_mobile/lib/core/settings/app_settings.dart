import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// User preferences promised by the PastVoy proposal. Language is kept by
/// [AppLocaleController]; everything else lives here.
@immutable
class AppSettings {
  const AppSettings({
    this.captionsEnabled = true,
    this.narrationAutoplay = false,
    this.transcriptByDefault = false,
    this.reducedMotion = false,
    this.themeMode = ThemeMode.system,
    this.autoLockSeconds = defaultAutoLockSeconds,
    this.narrationSpeed = defaultNarrationSpeed,
  });

  /// Narration speed choices, in percent of the normal speaking rate.
  static const narrationSpeedOptions = [75, 100, 125];
  static const defaultNarrationSpeed = 100;

  /// Auto-lock choices offered in Settings. 0 means auto-lock is off, which
  /// is the default; people who want it can choose a delay in Settings.
  static const autoLockOptions = [0, 10, 30, 60, 300];
  static const defaultAutoLockSeconds = 0;

  final bool captionsEnabled;
  final bool narrationAutoplay;
  final bool transcriptByDefault;
  final bool reducedMotion;
  final ThemeMode themeMode;
  final int autoLockSeconds;
  final int narrationSpeed;

  /// The speaking rate as a multiplier (1.0 is normal).
  double get narrationRate => narrationSpeed / 100;

  bool get autoLockEnabled => autoLockSeconds > 0;

  Duration get autoLockTimeout => Duration(seconds: autoLockSeconds);

  AppSettings copyWith({
    bool? captionsEnabled,
    bool? narrationAutoplay,
    bool? transcriptByDefault,
    bool? reducedMotion,
    ThemeMode? themeMode,
    int? autoLockSeconds,
    int? narrationSpeed,
  }) => AppSettings(
    captionsEnabled: captionsEnabled ?? this.captionsEnabled,
    narrationAutoplay: narrationAutoplay ?? this.narrationAutoplay,
    transcriptByDefault: transcriptByDefault ?? this.transcriptByDefault,
    reducedMotion: reducedMotion ?? this.reducedMotion,
    themeMode: themeMode ?? this.themeMode,
    autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
    narrationSpeed: narrationSpeed ?? this.narrationSpeed,
  );

  static const _captionsKey = 'captions';
  static const _autoplayKey = 'narration_autoplay';
  static const _transcriptKey = 'transcript_default';
  static const _reducedMotionKey = 'reduced_motion';
  static const _themeKey = 'theme_mode';
  static const _autoLockKey = 'auto_lock_seconds';
  static const _narrationSpeedKey = 'narration_speed';

  Map<String, Object> toMap() => {
    _captionsKey: captionsEnabled,
    _autoplayKey: narrationAutoplay,
    _transcriptKey: transcriptByDefault,
    _reducedMotionKey: reducedMotion,
    _themeKey: themeMode.name,
    _autoLockKey: autoLockSeconds,
    _narrationSpeedKey: narrationSpeed,
  };

  /// Unknown or malformed values fall back to defaults instead of failing.
  factory AppSettings.fromMap(Map<String, Object?> map) {
    const defaults = AppSettings();
    bool readBool(String key, bool fallback) {
      final value = map[key];
      return value is bool ? value : fallback;
    }

    final themeName = map[_themeKey];
    final themeMode = ThemeMode.values
        .where((mode) => mode.name == themeName)
        .firstOrNull;
    final autoLock = map[_autoLockKey];
    final speed = map[_narrationSpeedKey];
    return AppSettings(
      captionsEnabled: readBool(_captionsKey, defaults.captionsEnabled),
      narrationAutoplay: readBool(_autoplayKey, defaults.narrationAutoplay),
      transcriptByDefault: readBool(
        _transcriptKey,
        defaults.transcriptByDefault,
      ),
      reducedMotion: readBool(_reducedMotionKey, defaults.reducedMotion),
      themeMode: themeMode ?? defaults.themeMode,
      autoLockSeconds: autoLock is int && autoLockOptions.contains(autoLock)
          ? autoLock
          : defaults.autoLockSeconds,
      narrationSpeed: speed is int && narrationSpeedOptions.contains(speed)
          ? speed
          : defaults.narrationSpeed,
    );
  }

  static Iterable<String> get storageKeys => const [
    _captionsKey,
    _autoplayKey,
    _transcriptKey,
    _reducedMotionKey,
    _themeKey,
    _autoLockKey,
    _narrationSpeedKey,
  ];

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.captionsEnabled == captionsEnabled &&
      other.narrationAutoplay == narrationAutoplay &&
      other.transcriptByDefault == transcriptByDefault &&
      other.reducedMotion == reducedMotion &&
      other.themeMode == themeMode &&
      other.autoLockSeconds == autoLockSeconds &&
      other.narrationSpeed == narrationSpeed;

  @override
  int get hashCode => Object.hash(
    captionsEnabled,
    narrationAutoplay,
    transcriptByDefault,
    reducedMotion,
    themeMode,
    autoLockSeconds,
    narrationSpeed,
  );
}

abstract interface class AppSettingsStore {
  Future<AppSettings> read();
  Future<void> write(AppSettings settings);
}

/// Persists preferences with the shared_preferences package that PastVoy
/// already uses for the language choice. Preferences are not secrets.
class SharedPreferencesSettingsStore implements AppSettingsStore {
  SharedPreferencesSettingsStore({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _prefix = 'pastvoy.settings.';
  final SharedPreferencesAsync _preferences;

  @override
  Future<AppSettings> read() async {
    final values = <String, Object?>{};
    for (final key in AppSettings.storageKeys) {
      final Object? stored = switch (key) {
        'theme_mode' => await _preferences.getString('$_prefix$key'),
        'auto_lock_seconds' ||
        'narration_speed' => await _preferences.getInt('$_prefix$key'),
        _ => await _preferences.getBool('$_prefix$key'),
      };
      if (stored != null) values[key] = stored;
    }
    return AppSettings.fromMap(values);
  }

  @override
  Future<void> write(AppSettings settings) async {
    for (final entry in settings.toMap().entries) {
      final value = entry.value;
      if (value is bool) {
        await _preferences.setBool('$_prefix${entry.key}', value);
      } else if (value is int) {
        await _preferences.setInt('$_prefix${entry.key}', value);
      } else if (value is String) {
        await _preferences.setString('$_prefix${entry.key}', value);
      }
    }
  }
}

class MemorySettingsStore implements AppSettingsStore {
  MemorySettingsStore([this.stored]);

  Map<String, Object>? stored;
  int writes = 0;

  @override
  Future<AppSettings> read() async =>
      stored == null ? const AppSettings() : AppSettings.fromMap(stored!);

  @override
  Future<void> write(AppSettings settings) async {
    writes += 1;
    stored = settings.toMap();
  }
}

class AppSettingsController extends ChangeNotifier {
  AppSettingsController({AppSettingsStore? store, AppSettings? initial})
    : _store = store ?? SharedPreferencesSettingsStore(),
      _settings = initial ?? const AppSettings();

  final AppSettingsStore _store;
  AppSettings _settings;

  AppSettings get settings => _settings;

  Future<void> load() async {
    try {
      _settings = await _store.read();
    } catch (_) {
      _settings = const AppSettings();
    }
    notifyListeners();
  }

  Future<void> update(AppSettings next) async {
    if (next == _settings) return;
    _settings = next;
    notifyListeners();
    try {
      await _store.write(next);
    } catch (_) {
      // The choice still applies for this session; storage failure is not fatal.
    }
  }

  Future<void> setCaptionsEnabled(bool value) =>
      update(_settings.copyWith(captionsEnabled: value));
  Future<void> setNarrationAutoplay(bool value) =>
      update(_settings.copyWith(narrationAutoplay: value));
  Future<void> setTranscriptByDefault(bool value) =>
      update(_settings.copyWith(transcriptByDefault: value));
  Future<void> setReducedMotion(bool value) =>
      update(_settings.copyWith(reducedMotion: value));
  Future<void> setThemeMode(ThemeMode value) =>
      update(_settings.copyWith(themeMode: value));
  Future<void> setAutoLockSeconds(int value) {
    if (!AppSettings.autoLockOptions.contains(value)) {
      throw ArgumentError.value(value, 'value', 'Unsupported auto-lock time');
    }
    return update(_settings.copyWith(autoLockSeconds: value));
  }

  Future<void> setNarrationSpeed(int value) {
    if (!AppSettings.narrationSpeedOptions.contains(value)) {
      throw ArgumentError.value(value, 'value', 'Unsupported narration speed');
    }
    return update(_settings.copyWith(narrationSpeed: value));
  }
}

class AppSettingsScope extends InheritedNotifier<AppSettingsController> {
  const AppSettingsScope({
    required AppSettingsController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AppSettingsController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppSettingsScope>()?.notifier;

  /// Settings for widgets that may be shown without the app shell (tests,
  /// previews): defaults apply when no scope is present.
  static AppSettings settingsOf(BuildContext context) =>
      maybeOf(context)?.settings ?? const AppSettings();
}
