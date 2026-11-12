# M12 Physical Android Qualification Report

Date: 2026-11-12
Baseline: `4a707cc82e48dbffe491ba9588a32be7944a6ca7`
Branch: `codex/m12-physical-android`

## Decision

**NO-GO / BLOCKED for physical Android qualification.** The single authorized ADB inventory found zero physical phones and one Android emulator. Per the M12 safety gate, no install, launch, property query, connectivity change, or emulator substitution was performed.

The previously verified Android-emulator Course MVP status is preserved, but it is not physical-device evidence.

A fresh private-test APK was subsequently built for optional owner-operated wireless sideloading. Its verified metadata and the inactive GitHub Release plan are documented in `PRIVATE_ANDROID_DISTRIBUTION.md`. Building the APK does not change the BLOCKED physical-device decision, and no APK was uploaded or installed.

## Repository and environment

| Check | Status | Evidence |
| --- | --- | --- |
| Git root | PASS | `C:/src/tourguy` |
| Starting baseline | PASS | `4a707cc82e48dbffe491ba9588a32be7944a6ca7` |
| M12 branch | PASS | `codex/m12-physical-android` |
| Starting working tree | PASS | Clean |
| Flutter | PASS | 3.47.9 stable |
| Dart | PASS | 3.13.7 |
| Android toolchain | PASS | SDK/platform/build-tools 36; licenses accepted |
| Java | PASS | Temurin 21.0.9 LTS |
| ADB | PASS | 1.0.41, platform-tools 37.0.1 |
| Free system-drive space | PASS | 19.33 GB at entry |
| Windows desktop toolchain | NOT REQUIRED | Visual Studio desktop workload is absent; it is unrelated to Android qualification. |

## Device detection

Command executed once: `adb devices -l`.

Observed:

```text
List of devices attached
emulator-5554          device product:sdk_gphone64_x86_64 model:sdk_gphone64_x86_64 device:emu64xa transport_id:1
```

| Check | Status | Result |
| --- | --- | --- |
| Exactly one authorized physical Android phone | BLOCKED | Zero physical phones detected. |
| Emulator separation | PASS | `emulator-5554` was identified as an emulator and was not used for M12. |
| Manufacturer/model/Android/API/ABI/display capture | BLOCKED | Cannot query an absent phone. |
| Existing app compatibility | BLOCKED | Cannot validate against absent hardware. Baseline Android requirements remain minimum SDK 24 and target SDK 36. |

## Installation and functional qualification

| Area | Status | Reason |
| --- | --- | --- |
| APK selection, identity, and SHA-256 for this device run | NOT EXECUTED | Device gate failed before build/install preparation. |
| Existing-package/signing compatibility | NOT EXECUTED | No physical target. |
| Install without uninstall/data wipe | NOT EXECUTED | No physical target. |
| Launch and startup | NOT EXECUTED | No physical target. |
| Home → Discover → Details → Take Me Back | BLOCKED | Requires physical phone. |
| Panorama drag, pinch, buttons, and reset | BLOCKED | Requires physical touch hardware. |
| Timeline switching and camera preservation | BLOCKED | Requires physical phone observation and traces. |
| Narration, captions, transcript, and Ask PastVoy | BLOCKED | Requires physical phone. Ask PastVoy remains an offline demonstration, not live AI. |
| Historical/synthetic disclosures | BLOCKED | Physical presentation not observed. |
| Background/foreground recovery | BLOCKED | Requires physical phone. |
| Offline/airplane-mode recovery | BLOCKED | Connectivity was not modified because no phone was available. |

## Performance, audio, accessibility, and stability

No physical-device values are reported. M8/M10 emulator values are not substituted.

| Check | Status |
| --- | --- |
| Cold startup and first usable frame | BLOCKED |
| Panorama load and period-switch latency | BLOCKED |
| Memory, repeated switching, and disposal | BLOCKED |
| Frame pacing and jank | BLOCKED |
| Battery and thermals | BLOCKED |
| Crash/ANR collection | BLOCKED |
| Speaker, pause/resume, seek, captions, and completion | BLOCKED |
| Headphone/Bluetooth routes and interruptions | NOT EXECUTED — hardware availability unknown |
| Text scaling, RTL, and touch targets on phone | BLOCKED |
| Human TalkBack traversal | NOT EXECUTED — requires the owner and explicit settings handling |

Automated regression coverage for navigation, offline fixtures, panorama/timeline behavior, narration, captions, transcript, Ask PastVoy, semantics, RTL, and 2× text remains PASS in the 46-test suite. Automated results do not qualify physical gestures, audio routes, or human accessibility.

## Repository quality gates

| Gate | Result |
| --- | --- |
| `dart format --output=none --set-exit-if-changed .` | PASS — 34 files, 0 changed |
| `flutter analyze --no-pub` | PASS — no issues |
| `flutter test --no-pub` | PASS — 46/46 |
| `git diff --check` | PASS — no whitespace errors after documentation completion |

## Required owner action

For a later M12 continuation:

1. Connect the authorized Android phone by USB and unlock it.
2. Enable USB debugging for that phone if it is not already enabled.
3. Approve the computer's RSA debugging prompt on the phone.
4. Confirm the phone remains unlocked and that its USB mode permits debugging.
5. Resume M12 so a new authorized inventory can confirm one non-emulator serial in `device` state.

Do not uninstall the existing app or clear its data. If installation later reports a signing-certificate conflict, stop for explicit approval before any destructive remedy.

## Evidence

- `evidence/pastvoy-m12-android/device-inventory.txt`
- `evidence/pastvoy-m12-android/quality-gates.txt`
- `evidence/pastvoy-m12-android/wireless-apk-metadata.txt`
- `evidence/pastvoy-m12-android/VERIFICATION.md`

No personal phone data, screenshots, contacts, messages, photos, coordinates, or location information were collected.
