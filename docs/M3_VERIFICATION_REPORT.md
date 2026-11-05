# M3 Flutter Verification Report

Verified 2026-11-05 on branch `codex/m3-interactive-panorama` from M2 baseline `bfd99c65b3d5c6d48410f0645445c8d5e2e78461`.

## Scope

M3 adds a synthetic offline panorama and accessibility/content-integrity foundation while preserving the verified M2 browse journey. The fixture is procedural engineering content and does not depict Petra, another destination, a historical period, or an archaeological reconstruction.

## Implemented

- Horizontally wrapped equirectangular panorama rendered with Flutter `CustomPainter`.
- Drag rotation, pinch/button zoom from 1.00× to 3.00×, reset, loading, and static fallback.
- Bundled WebVTT caption timeline and full transcript.
- Bundled narration WAV integrity validation; audible playback is not enabled.
- Manifest schema and required-kind checks, path traversal rejection, offline-license validation, byte-length checks, and SHA-256 verification of all five assets.
- Clear synthetic-fixture, provenance, confidence, review-status, attribution, and no-historical-claim disclosures.

## Automated results

- Formatting: 18 files, zero changes.
- Analyzer: no issues.
- Tests: 9/9 passed.
- Coverage includes M2 Home/Discover/search/empty/details regressions, the M3 route, fallback, transcript, WebVTT parsing, actual bundled-pack integrity, and unsafe-path rejection.

## Android emulator results

- Emulator: TourGuy API 35 Compact, Android 15/API 35, x86_64, 1080×1920.
- Existing M3 APK was newer than all runtime source/assets; no rebuild was required during resumed verification.
- Stabilized cold app launch: 6,874 ms total / 6,948 ms wait via `am start -W`.
- Coarse panorama semantic-ready observation: 3,029 ms from CTA tap. This includes 250 ms polling and Android UI-hierarchy capture overhead and is not a pure renderer benchmark.
- Drag: PASS; captured frame changed.
- Pinch zoom: PASS; on-screen state changed from 1.00× to 1.37×.
- Zoom button: PASS; advanced from 1.37× to 1.62×.
- Reset: PASS; returned to 1.00×.
- Static fallback: PASS; full fixture remained visible and motion controls were disabled.
- Captions: PASS; timeline advanced to the second WebVTT cue.
- Transcript: PASS; full three-cue transcript opened.
- Offline/provenance: PASS; five assets passed byte-length and SHA-256 checks before display.
- Startup crashes, fatal exceptions, Flutter exceptions, and ANRs in captured app logs: none.
- Major visible overflow/rendering defects: none observed.

## Performance evidence

- Panorama-state total PSS: 253,992 KB.
- Panorama-state total RSS: 338,548 KB.
- Swap PSS: 8,460 KB.
- Android `gfxinfo` reported zero captured frames for the Flutter SurfaceView; FPS and jank are therefore **NOT MEASURED**. No FPS is inferred from screenshot changes or Android View statistics.
- These are debug-build emulator observations and are not physical-device release targets.

## Evidence

Generated evidence is intentionally ignored by Git under `evidence/flutter-m3/`. It includes screenshots for panorama, pinch, drag, zoom, reset, fallback, captions, transcript, and provenance; matching Android UI hierarchies; analyzer/test logs; memory and graphics diagnostics; launch timing; and runtime logs.

## Decision

**GO** for the scoped M3 synthetic offline engineering milestone on the Android emulator.

**NO-GO** for production or physical-device release qualification until audible narration lifecycle/accessibility, physical-device performance, thermal/memory behavior, and licensed/reviewed historical content are completed.
