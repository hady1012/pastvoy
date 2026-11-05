# M4 Flutter Verification Report

Verified 2026-11-05 on branch `codex/m4-audible-narration` from M3 baseline `e5a8cfac40b5163fa60bdcfbeedc32abebdc2ece`. The verified source, tests, and documentation were preserved together in a focused local M4 baseline commit before M5 work began.

## Implemented

- Bundled offline narration with play, pause, resume, slider and ±5-second seek, completion, replay, loading, and clear failure feedback.
- `just_audio` 0.10.6 platform playback and `audio_session` 0.2.4 speech focus/interruption handling.
- Lifecycle pause and conditional resume, plus noisy-route pause.
- WebVTT captions selected from the player's actual position and a transcript available independently of playback.
- Playback abstraction with deterministic fake-controller widget tests.
- Existing M2 browsing, M3 panorama/fallback, offline manifest validation, and synthetic/provenance disclosures preserved.

The bundled narration and panorama are synthetic engineering fixtures. They describe and depict no real place, period, or archaeological reconstruction.

## Automated verification

- Format: 21 files checked, zero changes.
- Analyzer: no issues.
- Tests: 15/15 passed.
- Narration-specific tests: 6/6 passed, covering play/pause/resume, actual-position cue selection, seek, completion/replay, error accessibility, lifecycle intent, 1.5× text scale, and RTL.

## Android emulator verification

- Device: Android 15/API 35 x86_64 emulator, 1080×1920.
- Real bundled audio initialized with a 15-second duration.
- The final installed profile build separately advanced the real asset to 0:03 and paused with the Resume control exposed.
- Android reported speech audio focus and a 22,050 Hz mono AudioTrack routed to the emulator speaker.
- Position advanced from 0:03 to 0:06 across pause/resume; the active caption changed at the real cue boundary.
- Backgrounding paused playback. Foregrounding resumed only the prior playing session; the observed position advanced to 0:10 and was then paused.
- Seeking reached 0:15 and selected the final cue. Natural completion displayed `Narration complete` and `Replay narration`.
- Full transcript opened independently after completion.
- No matching fatal Flutter/Android runtime crash entry was found in the captured scan.
- Subjective audibility/volume quality was not assessed by an instrumented microphone and is **NOT MEASURED**; platform focus, AudioTrack state, and advancing player position prove real playback execution.

## Performance observations

These are debug-build emulator diagnostics, not physical-device release targets:

- Cold `am start -W`: 8,205 ms total.
- Cold-home memory: 241,121 KB PSS / 333,732 KB RSS.
- Panorama-state memory: 302,750 KB PSS / 399,916 KB RSS.
- Coarse CTA-to-panorama semantic-ready observation: 4,311 ms, including Android UIAutomator capture overhead.
- Android View sample: 13 frames, 9 reported janky (69.23%), 50th percentile 17 ms, 90th percentile 61 ms. The sample is too small and debug/emulator-biased for an FPS or release-quality claim.
- Sustained FPS, thermal behavior, energy use, and release/profile physical-device performance: **NOT MEASURED**.

One profile-mode emulator build was also installed and measured. It built successfully as a 31.2 MB debug-signed profile APK. Cold start improved to 2,793 ms; home memory was 119,995 KB PSS / 212,596 KB RSS; panorama memory was 141,750 KB PSS / 239,252 KB RSS; and coarse semantic-ready detection was 3,072 ms. The post-reset Android View sample contained only two frames, so its jank percentage is not a valid sustained-frame metric. Profile cold start still logged 69 skipped frames on this emulator and remains a performance concern for physical-device investigation.

The first audio-plugin build identified an NDK requirement mismatch. NDK 28.2.13676358 was already installed by the Android tooling, so the app is now pinned to that plugin-required version; no SDK reinstall or unrelated dependency change was performed.

## Accessibility and platform status

- Automated: semantic labels/live caption region, independently readable transcript, loading/error state, large text, RTL, and no tested overflow.
- Emulator-observed: play/pause/resume/replay and transcript controls exposed through Android accessibility hierarchy.
- TalkBack/manual screen-reader flow: **NOT TESTED**.
- Physical Android: **BLOCKED** because ADB listed only `emulator-5554`.
- iOS build and runtime: **NOT TESTED**; no iOS claim is made.

## Evidence and decision

Evidence is intentionally ignored by Git under `evidence/flutter-m4/` and includes test/analyzer logs, screenshots, Android hierarchies, audio focus/track diagnostics, lifecycle state, memory/frame diagnostics, startup timing, device inventory, disk space, and runtime logs.

**GO** for scoped M4 implementation and Android-emulator demonstration. **NO-GO** for physical-device or production release qualification until physical Android audio/performance/accessibility checks and a separately authorized iOS path are completed.
