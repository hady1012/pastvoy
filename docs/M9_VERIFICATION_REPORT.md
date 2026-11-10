# M9 Performance Instrumentation and Pilot Governance Report

Date: 2026-11-10

## Baseline and scope

- M8 baseline: `9509c451d037a78b349b2aea47f42440fc300f0a`
- Branch: `codex/m9-performance-pilot-governance`
- M9 changes: uncommitted for review
- Android target: known TourGuy `emulator-5554`; no physical-device inventory performed
- Physical Android: BLOCKED; native iOS/iPhone: NOT EXECUTED
- Expo, cloud, paid APIs, production AI, external rights contact, push, merge, and deployment: untouched/not used

## Instrumentation result

Opt-in profile tracing now covers Flutter startup, content-pack and per-asset integrity validation, panorama bundle load, actual decode, controller publication, first usable painted frame, period transition, image disposal, audio initialization/cleanup, and 60-frame timing batches. Events use process-monotonic microseconds and process-scoped correlation IDs. Release mode always disables emission.

The first usable frame is a post-frame event correlated to the decoded image. It is not inferred from decode completion.

## Profile environment and method

- Android 15/API 35, `sdk_gphone64_x86_64`, `emulator-5554`
- Flutter profile APK built with `--dart-define=TOURGUY_PERF_TRACE=true`
- APK build: PASS, 89.9 MB, 187.1 seconds
- Measurements parsed from structured `TOURGUY_PERF` logcat events
- Repeated switches used the same process, APK, emulator, coordinates, and 2.5-second pacing

## Actual measurements

### Flutter startup

Five valid force-stop/start runs measured Dart `main` to first Flutter application frame:

- 65.322 ms
- 73.894 ms
- 106.163 ms
- 116.617 ms
- 123.811 ms

Median **106.163 ms**, mean **97.161 ms**, range **65.322–123.811 ms**. One attempted run emitted no completed startup event and is excluded rather than assigned a value. Android Activity Manager also timed out once while internal Flutter traces completed; this remains emulator-host instability.

### Initial panorama

- Content-pack validation: **175.169 ms** for six assets
- Initial panorama asset load: **20.413 ms**
- Initial 4096×2048 decode: **396.354 ms**
- Transition start to decode-ready: **417.411 ms**
- Transition start to first usable frame: **500.442 ms**
- Decode completion to first usable frame: **82.886 ms**
- Initial narration setup: **902.279 ms**

### Twenty warm period switches

| Metric | Minimum | Median | Mean | Maximum |
|---|---:|---:|---:|---:|
| Asset load | 1.409 ms | 3.122 ms | 3.863 ms | 8.888 ms |
| Panorama decode | 63.269 ms | 105.364 ms | 129.432 ms | 325.984 ms |
| Transition to decode-ready/disposal complete | 69.215 ms | 111.481 ms | 135.118 ms | 336.488 ms |
| Transition to first usable frame | 72.769 ms | 127.727 ms | 149.202 ms | 362.159 ms |
| Decode completion to first usable frame | 6.132 ms | 13.225 ms | 14.709 ms | 33.643 ms |
| Old image disposal | 0.005 ms | 0.010 ms | 0.016 ms | 0.100 ms |
| Audio initialization, 10 narrated selections | 69.507 ms | 121.775 ms | 132.026 ms | 221.819 ms |
| Audio cleanup, 10 exits | 8.291 ms | 19.797 ms | 22.614 ms | 41.691 ms |

### Memory

| Point | Total PSS | Total RSS |
|---|---:|---:|
| Before repeated switching | 136,380 KB | 221,332 KB |
| After 10 switches | 148,598 KB | 234,620 KB |
| After 20 switches + 10 s | 150,302 KB | 236,484 KB |
| Later idle | 149,398 KB | 235,584 KB |

The first 10 switches added 12,218 KB PSS; the second 10 added 1,704 KB; later idle reclaimed 904 KB. This run again approached a plateau rather than showing first-batch linear growth. Physical-device leak freedom is not established.

### Flutter frame timing

Across 14 batches/840 frames during navigation and period switching:

- Average build: **2.750 ms**
- Average raster: **15.250 ms**
- Average total span: **28.191 ms**
- Maximum total span: **379.712 ms**
- Frames over 16.667 ms: **714/840 (85.0%)**

This is real Flutter `FrameTiming` output from the traced profile emulator and demonstrates emulator jank. It is not an FPS claim and cannot qualify physical devices. Log emission and emulator/host contention contribute observer and environment effects.

## Automated verification

The instrumentation tests cover correlation, monotonic ordering, duration/outcome fields, and one-time first-usable-frame emission after a correlated image frame. Full final gate results are stored under `evidence/flutter-m9/`.

- `dart format .`: PASS, 30 files, 0 changed.
- `flutter analyze`: PASS, no issues.
- `flutter test`: PASS, 36/36.
- `git diff --check`: PASS.

## Historical governance

`POMPEII_CLAIM_MATRIX.md` records preliminary documented claims, interpretations, disputed chronology, visual implications, expert gates, and rights status. `POMPEII_RIGHTS_REGISTER.md` keeps LiDAR, photographs, plans, textures, derived models, renders, narration, commercial distribution, and offline redistribution independently BLOCKED until written clearance exists.

No authentic visual was generated and no rights holder or expert was contacted.

## Decision

**GO** for review of the opt-in M9 instrumentation and for continued source/rights due diligence.

**NO-GO** for physical-device performance qualification, authentic reconstruction production, commercial Pompeii use, or iOS release. Emulator jank, physical memory/thermal behavior, human assistive technology, commercial rights, and expert approval remain unresolved.
