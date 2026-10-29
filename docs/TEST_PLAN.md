# Test Plan

## Automated

- Contracts: valid manifest parsing, unsupported schema version, invalid checksum, unsafe path, duplicate IDs, locale and confidence validation.
- Mobile logic: locale fallback, narration/subtitle timing, offline state transitions, and source disclosure selectors.
- API: health, search, missing resources, experience lookup, and manifest response validation.
- CI: TypeScript compilation, unit tests, Python tests, dependency review, and secret scanning.

## M1 physical-device protocol

The authoritative row-by-row procedure is [M1_HARDWARE_TEST_MATRIX.md](M1_HARDWARE_TEST_MATRIX.md). It defines preconditions, exact steps, expected results, evidence and status for Android and iOS. All device rows currently remain `NOT EXECUTED`.

Run on one physical iPhone with iOS 16.4+ and one physical arm64 Android device with Android 10+. Prefer a representative 4 GB mid-range Android phone. Simulator/emulator results do not satisfy this gate.

1. Cold launch and navigate to the synthetic scene.
2. Record time from **Take Me Back** to interactive scene; provisional target <= 2.5 seconds from cached assets.
3. Use touch continuously for 10 minutes; provisional target >= 45 FPS during interaction.
4. Enable/disable gyro and reset orientation.
5. Background/foreground the app 20 times.
6. Record peak memory, thermal state, app size, and crashes/blank canvases.
7. Repeat with airplane mode.
8. Force the static fallback and confirm the transcript and controls remain usable.
9. Run VoiceOver/TalkBack through all controls outside the canvas.
10. Exercise larger text, reduced motion, high contrast, and RTL layout.

The protocol is complete only when the matrix evidence and founder acceptance criteria are satisfied. An APK build, Metro export, screenshot, or process launch alone is insufficient.

## Later integration and field coverage

- Interrupted/resumed downloads, low storage, checksum failure, oversized assets, and pack deletion.
- Denied, approximate, stale, disabled, and unavailable location.
- Weak signal, bright sunlight, device heading noise, background audio, and headphones.
- Claim-level historical audit and license/attribution audit.

## Acceptance evidence

Record device model/OS, hardware/build identifiers, build SHA, pack version, commands, raw measurements, failures, screenshots where useful, reviewer, and date in a dated ignored `evidence/` run. Summarize the decision in `docs/PROGRESS_LOG.md`; never replace a failed run with a later pass.

