import 'package:flutter/material.dart';

import 'app/tourguy_app.dart';
import 'core/performance/performance_trace.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final startup = PerformanceTrace.startSpan('application_startup');
  PerformanceTrace.installFrameTimingObserver();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    startup.finish(fields: const {'milestone': 'first_application_frame'});
  });
  runApp(const TourGuyApp());
}
