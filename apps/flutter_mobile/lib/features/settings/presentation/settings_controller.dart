import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Text size choices offered by the Settings screen.
enum TextSizeOption {
  standard(1.0),
  large(1.25),
  extraLarge(1.5);

  const TextSizeOption(this.scale);
  final double scale;

  static TextSizeOption fromName(String? name) => TextSizeOption.values
      .firstWhere((option) => option.name == name, orElse: () => standard);
}

/// Owns the user's display preferences (text size and reduced motion) and
/// persists them locally. A failed read keeps safe defaults; a failed write
/// keeps the last saved value and reports `false` so the UI can explain it.
class SettingsController extends ChangeNotifier {
  SettingsController(this._store);

  static const textSizeKey = 'pastvoy.settings.text_size';
  static const reduceMotionKey = 'pastvoy.settings.reduce_motion';

  final KeyValueStore _store;
  TextSizeOption _textSize = TextSizeOption.standard;
  bool _reduceMotion = false;
  bool _loaded = false;
  bool _disposed = false;

  TextSizeOption get textSize => _textSize;
  bool get reduceMotion => _reduceMotion;
  bool get loaded => _loaded;

  Future<void> load() async {
    try {
      _textSize = TextSizeOption.fromName(await _store.read(textSizeKey));
      _reduceMotion = await _store.read(reduceMotionKey) == 'true';
    } on Exception {
      _textSize = TextSizeOption.standard;
      _reduceMotion = false;
    }
    _loaded = true;
    if (!_disposed) notifyListeners();
  }

  Future<bool> setTextSize(TextSizeOption option) async {
    if (option == _textSize) return true;
    try {
      await _store.write(textSizeKey, option.name);
    } on Exception {
      return false;
    }
    _textSize = option;
    if (!_disposed) notifyListeners();
    return true;
  }

  Future<bool> setReduceMotion(bool value) async {
    if (value == _reduceMotion) return true;
    try {
      await _store.write(reduceMotionKey, value.toString());
    } on Exception {
      return false;
    }
    _reduceMotion = value;
    if (!_disposed) notifyListeners();
    return true;
  }

  /// Applies the stored preferences on top of the device [MediaQuery].
  /// Device accessibility settings are never weakened: reduced motion stays
  /// on if the device requests it, and the text size multiplies the device
  /// scale instead of replacing it.
  MediaQueryData apply(MediaQueryData device) => device.copyWith(
    textScaler: _textSize == TextSizeOption.standard
        ? device.textScaler
        : TextScaler.linear(device.textScaler.scale(1) * _textSize.scale),
    disableAnimations: device.disableAnimations || _reduceMotion,
  );

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class SettingsScope extends InheritedNotifier<SettingsController> {
  const SettingsScope({
    required SettingsController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static SettingsController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SettingsScope>()?.notifier;
}
