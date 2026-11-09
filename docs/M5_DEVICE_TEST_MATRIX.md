# Flutter M5 Device Qualification Matrix

Prepared: 2026-11-09
Baseline: M4 commit `e4842ffe6170e4845d656fb46e5bb12207dc1383`
M5 branch: `codex/m5-physical-readiness`
Overall status: **NO-GO — physical Android BLOCKED; iOS NOT EXECUTED**

Allowed statuses are `PASS`, `FAIL`, `BLOCKED`, and `NOT EXECUTED`. A PASS records that the named check executed on the stated environment; emulator PASS never satisfies a physical row.

## Available emulator evidence

| ID | Check | Device / build | Method | Status | Evidence |
|---|---|---|---|---|---|
| E-01 | Repeat cold start and home memory | Android 15/API 35 x86_64 emulator, 1080×1920 @ 60 Hz; profile APK | Three `am force-stop` + `am start -W` runs; `dumpsys meminfo`; logcat | PASS | `evidence/flutter-m5/cold-start-profile-*` |
| E-02 | Flutter startup trace | Same emulator/profile APK | `flutter run --profile --trace-startup --use-application-binary` | PASS | `startup-trace/`, `flutter-trace-startup.txt` |
| E-03 | Panorama ready latency and memory | Same emulator/profile APK | Three identical navigation runs; first UIAutomator semantic observation; `dumpsys meminfo` | PASS | `panorama-profile-*` |
| E-04 | Panorama frame work | Same emulator/profile APK | Flutter VM timeline, scripted horizontal interaction, 170 paired UI/raster frames | PASS | `sustained-panorama-timeline.json`, `sustained-panorama-frame-stats.csv` |
| E-05 | Offline recovery | Same emulator/profile APK; airplane mode | Cold launch and full local route; panorama screenshot; real narration to 0:03; crash scan; restore network | PASS | `offline-*` |
| E-06 | Audio controls/captions/completion | Emulator/profile plus preserved M4 evidence | Real player position, pause/resume/seek/completion, focus/AudioTrack, synchronized captions | PASS | `evidence/flutter-m4/`, `offline-*` |
| E-07 | Lifecycle recovery | Same emulator/profile APK | Three home/foreground cycles while narration active | PASS | `lifecycle-profile-*` |
| E-08 | Automated accessibility | Flutter widget tests | Semantics, action order, 1.5× text, RTL, captions, transcript, fallback | PASS | `accessibility-focused-test.txt`, final test log |
| E-09 | TalkBack human traversal | Emulator | Spoken traversal and manual operation | NOT EXECUTED | Requires human auditory confirmation |

## Required physical Android evidence

| ID | Check | Required method | Status |
|---|---|---|---|
| P-01 | Device/build identity and install | One authorized compatible physical Android; record model/API/ABI/build hash/signing | BLOCKED |
| P-02 | Cold start, panorama latency, memory, 10-minute sustained frame pacing, thermal | Profile/release candidate on the same named device across repeated runs | BLOCKED |
| P-03 | Audio controls, completion, interruption recovery, calls/alarms where safe, speaker/headphones/Bluetooth route changes | Manual hardware observation plus logs/video | BLOCKED |
| P-04 | Offline recovery and 20 lifecycle cycles | Airplane mode, cold launch, repeated home/return, crash/ANR scan | BLOCKED |
| P-05 | TalkBack, navigation order, text scaling, RTL, captions, transcript, static fallback, touch targets | Human TalkBack traversal and screenshots/video | BLOCKED |

The single authorized inventory listed only `emulator-5554`; no further physical-device discovery was performed.

## iOS readiness and future device checks

| ID | Check | Required method | Status |
|---|---|---|---|
| I-01 | Flutter iOS platform scaffold | Generate/review `ios/` on an authorized Mac; configure bundle ID, signing, and minimum iOS compatible with plugins | FAIL |
| I-02 | Native compile without signing | Matching Flutter SDK on macOS; `flutter build ios --profile --no-codesign` | NOT EXECUTED |
| I-03 | Physical iPhone install and launch | Xcode signing plus named iPhone/build identity | NOT EXECUTED |
| I-04 | Performance/audio/offline/lifecycle | Instruments/Xcode metrics plus repeated physical-device protocol | NOT EXECUTED |
| I-05 | VoiceOver and accessibility | Human VoiceOver traversal, larger text, RTL, captions/transcript/fallback | NOT EXECUTED |

Windows cannot build or validate a native iOS application. No iOS pass is inferred from Android, Dart tests, or package metadata.
