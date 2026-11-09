# M5 Physical-Device Readiness and Performance Qualification

Report resumed: 2026-11-09
Branch: `codex/m5-physical-readiness`
Preserved M4 baseline: `e4842ffe6170e4845d656fb46e5bb12207dc1383`
M5 source, tests, and documentation: preserved together in a focused local baseline commit before M6 work began

## Executive decision

**M5 is NO-GO for physical-device and release qualification.** The one authorized device inventory listed only `emulator-5554`; physical Android is BLOCKED. Native iOS is NOT EXECUTED and the Flutter project currently has no `ios/` directory. Available emulator, automated, documentation, and readiness work is complete.

## Environment and method

- Android 15/API 35 x86_64 emulator, 1080×1920, density 3, 60 Hz.
- Reused profile APK: 76,631,987 bytes; SHA-256 `5D20A9C7CEF3A505E78D893FD0134D695C6783672AB0214E1B64249D2AD2AE68`.
- The measured artifact represents the committed M4 source. The later M5 accessibility correction was tested separately and is not claimed as part of the measured APK.
- Repeated comparisons use the same profile artifact and emulator configuration. Debug/profile differences are not presented as code-optimization evidence.
- Coarse panorama-ready timing starts at the CTA tap and stops at the first Android hierarchy containing the panorama semantic label; it includes UIAutomator overhead.

## Performance results

| Measurement | Runs / sample | Result | Status |
|---|---:|---|---|
| Cold launch `TotalTime` | 3 | 2,531–2,871 ms; mean 2,690 ms | PASS (measured) |
| Cold-home PSS | 3 | 109,076–116,829 KB; mean 111,940.7 KB | PASS (measured) |
| Cold-home RSS | 3 | 201,812–209,216 KB; mean 204,534.7 KB | PASS (measured) |
| Startup skipped frames | 3 | one event/run; 61–70 frames, mean 65 | FAIL (performance concern) |
| Flutter time to first frame | 1 trace | 1,449.795 ms | PASS (measured) |
| First rasterized frame | 1 trace | 3,341.584 ms | FAIL (performance concern) |
| Coarse panorama semantic-ready | 3 | 2,720–3,382 ms; mean 3,036 ms | PASS (measurement completed; not a pure renderer benchmark) |
| Panorama PSS | 3 | 132,763–133,519 KB; mean 133,019.7 KB | PASS (measured) |
| Panorama RSS | 3 | 229,640–230,456 KB; mean 229,934.7 KB | PASS (measured) |
| Flutter UI work | 170 frames retained | mean 2.29 ms; p95 4.23 ms; max 6.92 ms; 0 over 16.667 ms | PASS (emulator sample) |
| Flutter raster work | 170 frames retained | mean 6.41 ms; p95 16.91 ms; max 46.22 ms; 10 over 16.667 ms; 1 over 33.333 ms | FAIL (marginal emulator jank signal) |
| Sustained physical FPS / thermal | none | No physical device | BLOCKED |

The 20-second scripted interaction overflowed the VM ring buffer; the retained timeline covers the final 4.082 seconds. Shell-injected swipe gaps distort frame-start intervals, so no sustained FPS is invented. UI/raster work durations remain useful. No renderer code was changed because the signal is emulator-only and a safe remedy cannot be selected without physical profile evidence.

## Reliability

| Check | Result | Status |
|---|---|---|
| Offline cold launch and navigation | Airplane mode; local Home → Petra → panorama loaded | PASS (emulator) |
| Offline narration/captions | Real player reached 0:03; synchronized first cue; pause/resume exposed | PASS (emulator) |
| Offline fatal crash scan | zero matching fatal/Flutter/ANR entries | PASS (emulator) |
| Lifecycle recovery | three cycles; positions 0:06, 0:09, 0:12; resume intent preserved | PASS (emulator) |
| Play/pause/resume/seek/completion | real M4 emulator evidence plus automated coverage | PASS (emulator/automated) |
| Interruption recovery | handler exists; no real call/alarm interruption performed | NOT EXECUTED |
| Speaker/headphones/Bluetooth routes | no physical route hardware | BLOCKED |
| Physical offline/lifecycle/thermal stability | no physical phone | BLOCKED |

## Accessibility

- Android hierarchy exposed meaningful panorama, playback, seek, caption, transcript, and provenance labels.
- All observed actionable bounds were at least 144×144 physical pixels, equal to 48×48 dp at density 3.
- Existing automated coverage verifies 1.5× text, RTL, captions, transcript, errors, and static fallback without a captured overflow.
- UIAutomator serialized `Full transcript` before `Forward 5 seconds`, identifying a potential traversal-order risk but not proving TalkBack order. M5 adds explicit ordinal semantics keys in visual order—play, back, forward, transcript—and a focused regression test. The XML serialization order remained unchanged, so only human TalkBack traversal can close this check.
- TalkBack spoken traversal and human usability are **NOT EXECUTED**. Automated semantics cannot substitute for that test.

## Quality gates

- `dart format --output=none --set-exit-if-changed .`: PASS, 21 files and zero changes.
- `flutter analyze`: PASS, no issues.
- `flutter test --concurrency=1 --reporter expanded`: PASS, 16/16 tests.
- Incremental Android profile build and install after the M5 accessibility hardening: PASS. The final M5 profile APK is 42,749,417 bytes with SHA-256 `A3B57D87D9929D555D0A475EDD0D0229D54D95C0673CFD18046AE98D3238611C`. The SDK emitted a command-line-tools/XML-version compatibility warning, but Gradle completed and the app launched with Impeller/OpenGLES.
- `git diff --check`: PASS.

## iOS readiness

The Flutter project contains only the Android platform; `apps/flutter_mobile/ios/` is absent. Windows cannot run Xcode, CocoaPods, iOS Simulator, native signing, or physical iPhone tests. iOS is therefore NOT EXECUTED, not passed.

Future authorized Mac procedure:

1. Use a Mac with the reviewed source commit, Flutter 3.47.9 stable, current supported Xcode, CocoaPods, and an authorized Apple development team/device.
2. From `apps/flutter_mobile`, run `flutter create --platforms=ios .`; review the complete diff and preserve the custom Dart/assets configuration.
3. Configure a unique bundle identifier, signing team, deployment target of at least iOS 12 (the current audio plugins' declared minimum), orientations, and app metadata. Do not enable background audio unless product behavior explicitly requires and tests it.
4. Run `flutter pub get`, `dart format --output=none --set-exit-if-changed .`, `flutter analyze`, and `flutter test`.
5. Run `flutter build ios --profile --no-codesign` for a native compiler gate, then open `ios/Runner.xcworkspace` in Xcode and resolve signing on the named device.
6. Execute cold-start, Instruments Time Profiler/Core Animation/memory, panorama interaction, audio focus/interruption/routes, airplane mode, lifecycle, VoiceOver, larger text, captions/transcript, and static fallback checks. Record build/device/signing IDs and evidence.

## Historical Timeline direction

The product journey and future model are recorded in `docs/ROADMAP.md` and `docs/ARCHITECTURE.md`. The design connects sites, site-specific periods, aligned panorama assets, source mappings, confidence/review, rights, narration/captions, and immutable offline packs. Normalized camera state and orientation anchors preserve viewing direction; a bounded current-plus-next loading policy avoids retaining all decoded panoramas. No Historical Timeline code, AI API, or dependency was added.

Every future reconstruction must be source-mapped, rights-cleared, reviewed, uncertainty-labeled, and explicit about artistic interpretation. AI-generated material is never verified historical reality.

## Evidence

Evidence is ignored by Git under `evidence/flutter-m5/`. See its `VERIFICATION.md` for paths and method notes. Previous M4 evidence remains preserved under `evidence/flutter-m4/`.

## Remaining gate

Connect one authorized compatible physical Android phone and run the physical rows in `docs/M5_DEVICE_TEST_MATRIX.md`. Resolve startup/raster concerns using same-device repeated profile measurements before making renderer changes. Afterward, use the separately authorized Mac/Xcode procedure for iOS.
