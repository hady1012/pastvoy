# M10 Course MVP Verification Report

Date: 2026-11-10
Workspace: `C:\src\tourguy`
Branch: `codex/m10-course-mvp-release-candidate`
M9 baseline commit: `d6e4309f1d853c52304b7a2a6e55c90e96d6042a`

## Decision

**GO for a Course MVP demonstration on the verified Android 15/API 35 emulator. NO-GO for public production distribution.**

The integrated offline journey, synthetic panorama timeline, narration/captions/transcript, accessibility-oriented reflow, automated gates, final profile APK, and evidence package are complete. Physical Android, native iOS, human assistive-technology testing, authentic historical review/rights, and live AI remain outside this approval.

## Implemented M10 corrections

- Changed Android and iOS display names from the starter name to **TourGuy**.
- Added an exposed search label and shortened hint; UIAutomator now receives a meaningful field label.
- Made the country selector expanded so it does not overflow at 2× text in RTL.
- Replaced the horizontally clipped category row with a wrapping filter group.
- Made destination-card height and actions adapt to large text; removed duplicate image/badge semantics.
- Updated obsolete M2/offline copy to describe the current bundled panorama, audio, captions, transcript, provenance, and future-feature boundary accurately.
- Isolated camera gesture updates inside `PanoramaViewer`; the full experience tree now commits once at interaction end rather than rebuilding for every gesture delta.
- Made narration cleanup tolerate platform-cleanup failure without emitting an unhandled asynchronous exception.
- Added a deterministic validated-pack test seam and an integrated Home → Discover → Petra → Details → Take Me Back → Transcript → Switch Period widget test.

## Automated verification

| Gate | Result |
|---|---|
| `dart format .` | PASS — 30 files, 0 changed |
| `flutter analyze` | PASS — no issues |
| `flutter test` | PASS — 38/38 |
| `git diff --check` | PASS |

Coverage includes local search and empty recovery, destination navigation, complete course journey, pack/hash/path validation, BCE/CE and uncertainty rules, camera/zoom preservation, rapid-switch cancellation, failed-load retention, static fallback, timeline semantics, 2× text/RTL, narration play/pause/resume/seek/completion/lifecycle, synchronized captions, transcript, and screen-reader action order.

## Emulator verification

Device: TourGuy Android emulator, Android 15 / API 35, `emulator-5554`.
Flutter: 3.47.9 stable. Dart: 3.13.7.
Execution: profile mode, manual ADB interaction plus Flutter widget tests.

Observed PASS:

- No-login Home → Discover → Petra → Details → Take Me Back journey.
- Integrity-validated synthetic panorama renders.
- Horizontal drag rotates the rendered view.
- Zoom buttons reached 1.50×; Reset returned to 1.00×.
- Static fallback retained the complete fixture and disabled motion controls.
- Fictional Dusk Grid replaced the panorama and exposed its AI-generated synthetic disclosure.
- Selected-period semantics changed to **Selected**; exact camera preservation is additionally covered by the focused widget test.
- Dusk period displayed an explicit narration-unavailable offline state.
- Early period played bundled audio; at 0:04 the synchronized first cue was displayed and the control changed to Pause.
- Transcript opened and remained selectable/readable.
- Wi-Fi and mobile data were disabled, the app was cold-launched, and the Petra bundled panorama loaded; network settings were restored.
- Final APK run produced zero matching `FATAL EXCEPTION`, `ANR in`, or `E/flutter` lines.

Human TalkBack/VoiceOver behavior and physical-device gestures are not inferred from these results.

## Performance comparison

The pre-change and after-change runs used the same Android 15/API 35 AVD, profile mode, `TOURGUY_PERF_TRACE=true`, visible panorama state, and 40 alternating 160 ms horizontal shell swipes.

| Run | Frames | Avg build | Avg raster | Avg total | Frames >16.667 ms |
|---|---:|---:|---:|---:|---:|
| Before | 360 | 2.757 ms | 4.833 ms | 12.838 ms | 55 (15.3%) |
| After 1 | 360 | 2.220 ms | 6.922 ms | 15.372 ms | 113 (31.4%) |
| After 2 | 420 | 2.640 ms | 7.464 ms | 16.626 ms | 167 (39.8%) |

The first exactly matched run reduced average Flutter build work by 19.5%, consistent with removing parent-tree rebuilds. The repeat still showed lower build work than baseline, but raster time varied upward after the emulator restart. End-to-end frame time and jank did not improve. Therefore M10 claims the rebuild isolation and measured build-phase reduction only; it makes **no FPS, total-frame, raster, or physical-device performance improvement claim**. Emulator raster variability and instrumentation/input overhead remain material limits.

## APK

- Command: `flutter build apk --profile`
- Package: `com.tourguy.flutter_mobile`
- Version: `1.0.0` (`versionCode` 1)
- Size: 94,245,037 bytes / 89.879 MiB
- SHA-256: `0190ecb1d9c7d672898abddba70bc69747d38fdf3a4f0239f6b14741e0b4b3dd`
- Install: PASS — streamed install returned `Success`
- Runtime performance tracing: disabled by default; zero `TOURGUY_PERF` events after final APK launch

This is an internal profile artifact for class demonstration, not a signed public release candidate.

## AI requirement result

No official course rubric or explicit live-AI MVP requirement was found in the authorized repository. Status is **UNVERIFIED**. The app has no live AI guide; only the second abstract fixture has documented AI-generated provenance. Future source-grounded architecture and a safe offline retrieval option are documented in `COURSE_AI_REQUIREMENTS.md`.

## Evidence

- UI audit and after screenshots: `evidence/flutter-m10/audit/`
- Offline run: `evidence/flutter-m10/offline/`
- Before/after traces: `evidence/flutter-m10/performance/`
- Quality logs: `evidence/flutter-m10/quality/`
- Final APK and metadata: `evidence/flutter-m10/apk/`
- Final runtime/crash check: `evidence/flutter-m10/runtime/`
- Evidence index: `evidence/flutter-m10/VERIFICATION.md`

## Remaining gates

- Physical Android: BLOCKED / not requested in M10.
- Native iOS: NOT EXECUTED on Windows.
- Human TalkBack and VoiceOver: NOT EXECUTED.
- Authentic Pompeii/Petra reconstruction: BLOCKED by expert review, evidence mapping, alignment work, and rights clearance.
- Official AI grading requirement: UNVERIFIED.
- Public signing, privacy/legal/store readiness, production monitoring, and distribution: NOT EXECUTED.
