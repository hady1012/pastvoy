# PastVoy Device Test Matrix

Verified: 2026-11-12
Baseline: `4a707cc82e48dbffe491ba9588a32be7944a6ca7`

## Target inventory

| Target | Required diversity | Current identity | Status |
| --- | --- | --- | --- |
| Android Phone A | Owner's primary phone; record manufacturer/model/API/ABI/RAM/display/refresh | Not connected in M12 | BLOCKED |
| Android Phone B | Different vendor, GPU tier, Android/API and memory class | Not identified or authorized | BLOCKED |
| iPhone | Authorized physical iPhone supporting app minimum | Not available on Windows | NOT EXECUTED |
| Android emulator | Android 15/API 35 x86_64 | `emulator-5554` | PASS for prior emulator scope only |
| iOS Simulator | Small iPhone, large iPhone and iPad profiles | Requires Mac/Xcode | NOT EXECUTED |

Wireless manual APK installation may produce owner observations, but it does not supply ADB traces, automated logs, repeatable metrics, or complete physical qualification.

## Required execution matrix

| Check | Phone A | Phone B | iPhone | Android emulator | iOS Simulator |
| --- | --- | --- | --- | --- | --- |
| Install and non-destructive update/signature compatibility | BLOCKED | BLOCKED | NOT EXECUTED | Previously PASS | NOT EXECUTED |
| Five cold and five warm starts | BLOCKED | BLOCKED | NOT EXECUTED | Emulator data exists | NOT EXECUTED |
| First usable panorama and period-switch trace | BLOCKED | BLOCKED | NOT EXECUTED | M9 trace exists | NOT EXECUTED |
| Drag, pinch, buttons, reset and fallback | BLOCKED | BLOCKED | NOT EXECUTED | PASS | NOT EXECUTED |
| 60 paced + 20 rapid switches; memory after idle | BLOCKED | BLOCKED | NOT EXECUTED | M8 PASS with limits | NOT EXECUTED |
| 15-minute frame/jank/thermal/battery session | BLOCKED | BLOCKED | NOT EXECUTED | Not a hardware substitute | NOT EXECUTED |
| Full airplane-mode journey and restored connectivity | BLOCKED | BLOCKED | NOT EXECUTED | M10 PASS | NOT EXECUTED |
| Narration play/pause/seek/completion/captions | BLOCKED | BLOCKED | NOT EXECUTED | PASS | NOT EXECUTED |
| Speaker/wired/Bluetooth/interruption/audio focus | BLOCKED | BLOCKED | NOT EXECUTED | Partial emulator only | NOT EXECUTED |
| 20 lifecycle cycles, lock/unlock and process recreation | BLOCKED | BLOCKED | NOT EXECUTED | Partial PASS | NOT EXECUTED |
| 200% text, RTL, touch targets and rotation | BLOCKED | BLOCKED | NOT EXECUTED | Automated partial PASS | NOT EXECUTED |
| Human TalkBack / VoiceOver | NOT EXECUTED | NOT EXECUTED | NOT EXECUTED | NOT EXECUTED | NOT EXECUTED |
| Crash/ANR and native exception collection | BLOCKED | BLOCKED | NOT EXECUTED | Prior log scan PASS | NOT EXECUTED |

## Execution protocol

Use one immutable candidate hash per comparison. Record OS/build, device state, refresh rate, battery/thermal state, free storage, build mode, package/version, signing certificate, and test operator. Do not compare debug against profile/release as optimization evidence.

Before installation, compare the installed certificate. Never uninstall or clear data to resolve a conflict without explicit approval. Restore any changed connectivity or accessibility setting and record restoration.

## Automation plan

- Keep widget/unit tests for deterministic domain and semantics behavior.
- Add `integration_test` only after physical targets are available; cover launch, navigation, content validation, period switch, transcript, and guide abstention.
- Gestures, audio quality/routes, TalkBack/VoiceOver, thermals, and motion comfort require human observation even when scripted inputs exist.
- Store device evidence outside Git; commit only sanitized summaries.

## Acceptance gate

| Priority | Requirement | Impact | Effort | Dependencies | Risk | Acceptance criteria | Verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P0 | Phone A qualification | Minimum Android credibility | 1–2 days | Authorized ADB phone | Signing conflict | All critical rows PASS or triaged | Logs, traces, screenshots, signed checklist |
| P1 | Phone B low/different tier | Exposes GPU/memory/vendor issues | 1–2 days | Second authorized phone | Device availability | No critical crash/OOM; acceptable fallback | Same-candidate comparison |
| P0 | Mac/iPhone qualification | Required for iOS claim/store | 3–7 days | Mac/Xcode/team/iPhone | Plugin/signing defects | Build/install/journey/VoiceOver complete | Xcode/Instruments evidence |
