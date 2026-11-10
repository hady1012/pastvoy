# Performance Instrumentation

Date: 2026-11-10

## Purpose and control

TourGuy uses a small opt-in tracing layer in `lib/core/performance/performance_trace.dart`. It combines Dart/Flutter `TimelineTask` and `Timeline.instantSync` events with structured `TOURGUY_PERF` log lines so the same operation can be inspected in a Flutter timeline and parsed from profile-mode Android logs.

Tracing is disabled by default. Enable it only for a non-release build:

```powershell
flutter build apk --profile --dart-define=TOURGUY_PERF_TRACE=true
```

`PerformanceTrace.enabled` requires the dart define and also rejects `kReleaseMode`, so a production release cannot emit these events even if the define is accidentally supplied. Tests can attach an in-memory sink without enabling runtime logging.

## Event schema

Every structured event uses schema `tourguy.performance.v1` and contains:

- `event`: stable operation name.
- `phase`: `start`, `end`, or `instant`.
- `monotonic_us`: microseconds from the process-local monotonic stopwatch.
- `correlation_id`: process-scoped identifier shared by related async stages.
- `duration_us` and `outcome` on completed spans.
- Operation-safe fields such as asset ID, period ID, byte length, decoded dimensions, or frame aggregates.

Correlation IDs are process-scoped. Logcat PID or the captured process session separates app restarts. Durations must be calculated only between events from the same process and correlation ID.

The instrumentation never records user-entered search text, coordinates, account data, file contents, captions, narration text, credentials, tokens, or device identifiers.

## Instrumented boundaries

| Event | Starts | Completes / meaning |
|---|---|---|
| `application_startup` | Dart `main` after binding initialization | First Flutter application frame has completed |
| `content_pack_validation` | Bundled manifest validation begins | All assets, captions, and timeline metadata accepted or validation failed |
| `asset_integrity_validation` | One bundled asset load/hash begins | Byte-length and SHA-256 validation completed |
| `historical_period_transition` | A period request becomes current | New decoded image is published and previous image disposal has completed |
| `panorama_asset_load` | Asset-bundle read begins | Compressed bytes are available |
| `panorama_decode` | Codec creation/decode begins | `ui.Image` is decoded; this is not yet a visible frame |
| `historical_period_decode_ready` | — | Instant marker when controller state publishes the decoded image |
| `first_usable_panorama_frame` | — | Post-frame marker after that correlated image participates in Flutter paint |
| `panorama_resource_disposal` | Previous/stale image release begins | `ui.Image.dispose()` returned |
| `audio_initialization` | Audio session/player asset setup begins | Player is ready or initialization failed/interrupted |
| `audio_cleanup` | Owned audio controller disposal begins | Subscriptions, player, and stream controller are closed |
| `frame_timing_batch` | — | Aggregate of 60 Flutter `FrameTiming` records |

Decode completion and first visible frame are deliberately separate. Panorama readiness is calculated from `historical_period_transition.start` to the matching `first_usable_panorama_frame`; post-decode presentation delay is calculated from `panorama_decode.end` to that first-frame event.

## Frame timing and overhead

When tracing is enabled, a single process-lifetime `SchedulerBinding.addTimingsCallback` accumulates integer counters and emits one event per 60 frames. It does not retain individual frame objects. No observer is installed when tracing is disabled. Other events are limited to real lifecycle boundaries.

Structured profile logging adds observer effect and must not be used as a production benchmark. Compare only the same build mode, trace configuration, emulator/device, and interaction script.

## M9 verification

Automated tests verify span correlation, monotonic ordering, single completion, and that the first usable panorama event is emitted once after a correlated image frame. Actual M9 profile traces are indexed under `evidence/flutter-m9/` and summarized in `M9_VERIFICATION_REPORT.md`.
