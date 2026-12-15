import 'package:flutter/widgets.dart';

import '../../../core/storage/key_value_store.dart';

/// Remembers whether the first-launch introduction was completed.
///
/// If storage cannot be read the introduction is shown again, which is the
/// safe choice: it never blocks the app and can always be skipped.
class OnboardingController extends ChangeNotifier {
  OnboardingController(this._store);

  static const storageKey = 'pastvoy.onboarding.completed_v1';

  final KeyValueStore _store;
  bool _loaded = false;
  bool _completed = false;
  bool _disposed = false;

  bool get loaded => _loaded;
  bool get completed => _completed;

  Future<void> load() async {
    try {
      _completed = await _store.read(storageKey) == 'true';
    } on Exception {
      _completed = false;
    }
    _loaded = true;
    if (!_disposed) notifyListeners();
  }

  /// Marks the introduction as done. The app continues even if saving fails;
  /// the only effect is that the introduction appears again next launch.
  Future<void> complete() async {
    _completed = true;
    if (!_disposed) notifyListeners();
    try {
      await _store.write(storageKey, 'true');
    } on Exception {
      // Intentionally ignored: see the method documentation.
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Shows the introduction on first launch, otherwise the [home] screen.
class OnboardingGate extends StatelessWidget {
  const OnboardingGate({
    required this.controller,
    required this.home,
    required this.introduction,
    super.key,
  });

  final OnboardingController controller;
  final Widget home;
  final Widget introduction;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      if (!controller.loaded) return const SizedBox.shrink();
      return controller.completed ? home : introduction;
    },
  );
}
