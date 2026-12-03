import 'package:flutter/widgets.dart';

import '../../timeline/domain/timeline_selection_controller.dart';
import '../domain/narration_playback.dart';

class ExperienceDependencies extends InheritedWidget {
  const ExperienceDependencies({
    required this.panoramaLoader,
    required this.createNarration,
    required super.child,
    super.key,
  });

  final PanoramaTransitionLoader panoramaLoader;
  final NarrationPlaybackController Function() createNarration;

  static ExperienceDependencies? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ExperienceDependencies>();

  @override
  bool updateShouldNotify(ExperienceDependencies oldWidget) =>
      panoramaLoader != oldWidget.panoramaLoader ||
      createNarration != oldWidget.createNarration;
}
