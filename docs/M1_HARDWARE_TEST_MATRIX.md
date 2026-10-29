# M1 Hardware Verification Matrix

Date prepared: 2026-10-29  
Milestone status: **OPEN — all device rows are NOT EXECUTED**  
Scope: physical-device verification of the synthetic M1 feasibility slice only

This matrix is the authoritative execution checklist for the M1 hardware gate. A successful APK build or JavaScript bundle export does not satisfy any device row. The synthetic scene is an engineering fixture, not an authentic historical reconstruction.

## Internal Android test candidate

| Field | Approved value |
|---|---|
| Artifact | `apps/mobile/android/app/build/outputs/apk/release/app-release.apk` |
| Package / version | `com.tourguy.app` / `0.1.0` (`versionCode` 1) |
| Source commit | `59f2358ab212eaa8ba1d370c3d8088006c99040b` |
| SHA-256 | `1356f31d3d477a260081babb85c85423b0be10ad1c5ded9e29e5c1f0ab0500b8` |
| Size | 50,338,665 bytes |
| ABI | `arm64-v8a` only |
| Android compatibility | Minimum API 29 (Android 10); target API 36 |
| Signing | APK Signature Scheme v2; generated Android debug certificate; certificate SHA-256 `fac61745dc0903786fb9ede62a962b399f7348f0bb6f899b8332667591033b9c` |
| Build provenance | Clean committed source; `scripts/android-build-development.ps1 -ReleaseEvidenceBuild -Arm64Only`; build completed 2026-10-29 16:33:41 +02:00 |
| Intended use | Internal M1 hardware verification only; not production-signed or publishable |

The superseded pre-baseline candidate is retained only as ignored audit evidence at `evidence/android-build-reproducibility/59f2358ab212eaa8ba1d370c3d8088006c99040b/previous-candidate/app-release-prebaseline-9654d02a.apk`. Its SHA-256 is `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66`; it is no longer the installer default and must not be substituted for the approved candidate above.

## Required run identifiers

Every Android and iOS run must record:

- Date/time, tester, platform, manufacturer/model, RAM where known, OS/API version, build fingerprint/device identifier, case state, charge level, and ambient conditions.
- Android APK path, package/version, SHA-256, ABI and signing certificate digest; or iOS bundle identifier, native build identifier, signing team/profile type and source snapshot identifier.
- Fixture pack ID/version, exact commands, status, measurements, and evidence-file paths.
- Defect ID and reproduction steps for every failure. Never overwrite a failed run; create a new dated run.

Allowed statuses are `PASS`, `FAIL`, `BLOCKED`, and `NOT EXECUTED`. `PASS` requires the evidence named in the row. All rows below remain `NOT EXECUTED` until a tester updates a dated evidence copy; this source matrix remains the template.

## Android matrix

Required hardware: one physical arm64 Android 10+ phone. Prefer a representative mid-range device with 4 GB RAM. Emulator evidence does not count.

| ID | Test | Preconditions | Exact steps | Expected result | Required evidence | Status |
|---|---|---|---|---|---|---|
| A-00 | Device and candidate identity | Phone unlocked; USB debugging authorized or secure wireless pairing complete; exactly one physical serial visible | Run `scripts/android-install-release-evidence.ps1`; compare API/ABI and APK hash with the candidate table | Physical non-emulator, API >=29, `arm64-v8a`, exact candidate hash | `device-and-apk.json`, `adb-devices.txt`, installation report | NOT EXECUTED |
| A-01 | Install, cold launch and first screen | A-00 passes | Let the installer install/launch; inspect the phone and `first-screen.png`; record `launch.txt` timing | Package installs, process remains alive, expected Tourguy guest screen appears, no immediate crash/ANR | Install/launch logs, screenshot, UI XML, crash scan, visual confirmation | NOT EXECUTED |
| A-02 | Guest navigation | A-01 passes; network state recorded | From cold launch, proceed without account creation | Guest can continue without authentication, payment or permission prompt | Screen recording or timestamped screenshots plus manual result | NOT EXECUTED |
| A-03 | Manual site selection and disclosure | A-02 passes | Select the synthetic demonstration site manually; inspect era, confidence and fixture disclosure | Site is selectable without GPS and clearly labeled synthetic/non-historical | Screen recording/screenshots and tester note | NOT EXECUTED |
| A-04 | Take Me Back and cached 4K first frame | A-03 passes; 4K selected; assets already packaged | Tap **Take Me Back**; record in-app first-frame time until interactive panorama | Scene renders without blank canvas or corruption; provisional target <=2.5 s | In-app timing value, screen recording and logcat | NOT EXECUTED |
| A-05 | 4K touch and sustained rendering | A-04 passes | Drag continuously in varied directions for 10 minutes; collect at least ten in-app FPS samples | Responsive motion, no crash/blank canvas; provisional interaction target >=45 FPS | FPS sample table, `gfxinfo` support data, video, crash log | NOT EXECUTED |
| A-06 | 8K rendering | A-05 completes | Switch to 8K; record first-frame time/FPS; inspect seams, corruption and memory pressure; return to 4K | Result is recorded even if unsuitable; app recovers safely to 4K | Timing/FPS samples, screenshots/video, memory/logcat evidence | NOT EXECUTED |
| A-07 | Touch, gyro, reset and static fallback | Panorama is running; device has usable motion sensors | Verify touch-only operation; enable/disable gyro; rotate device; reset orientation; force static fallback | Correct direction, tolerable drift, reset works, motion can be disabled, fallback remains usable | Video and manual observations for each control | NOT EXECUTED |
| A-08 | Narration, subtitles and transcript | Scene loaded; audio audible or headphones recorded | Play, pause, restart narration; compare captions with audio; open full transcript | Audio controls work; captions are synchronized/readable; transcript is complete | Video/audio recording, caption timing notes, screenshots | NOT EXECUTED |
| A-09 | Airplane-mode launch and playback | Release-evidence APK installed; scene previously opened; current online run complete | Force-stop app; enable airplane mode manually; cold launch; repeat selection, scene, audio, captions, transcript and sources | Entire bundled M1 journey works without network; no hidden Metro dependency | Video showing airplane mode and relaunch, launch log, manual checklist | NOT EXECUTED |
| A-10 | Twenty lifecycle cycles | Scene active and audio state recorded | Perform 20 home/app-return cycles using the evidence script; after each return inspect canvas/audio/state | No crash, ANR, unrecovered blank canvas or broken controls/audio | Cycle log/count, final screenshot, logcat and manual anomalies | NOT EXECUTED |
| A-11 | Memory and thermal behavior | A-05/A-06/A-10 run under recorded ambient/case conditions | Capture memory before, during peak where available and after; capture thermal/battery state after 10 minutes | No OS memory warning, forced termination or unacceptable thermal behavior; raw measurements retained | `memory-*.txt`, peak trace if available, `thermal.txt`, battery and surface observation | NOT EXECUTED |
| A-12 | TalkBack accessibility | TalkBack enabled; screen unlocked | Traverse every control outside the panorama; activate guest, selection, Take Me Back, audio, transcript, sources, reset/fallback controls | Controls have meaningful labels/order and are operable; canvas limitations are explained by accessible fallback | Screen recording with spoken feedback or detailed audit notes | NOT EXECUTED |
| A-13 | Text scaling, contrast and reduced motion | Accessibility settings available | Test large text, high contrast/dark conditions and reduced-motion preference; inspect all screens and fallback | No clipped critical controls; readable contrast; motion can be avoided/disabled | Settings screenshots plus UI screenshots and audit notes | NOT EXECUTED |
| A-14 | Final stability review | A-01 through A-13 evidence collected | Review logcat/crash scan, all failures and screenshots; repeat any ambiguous defect once | No unresolved critical crash, data-integrity, accessibility-blocking or renderer defect | Signed result summary and linked defect records | NOT EXECUTED |

## iOS matrix

Required hardware: one physical iPhone running iOS 16.4 or later. Simulator and JavaScript export evidence do not count as native build or device verification.

| ID | Test | Preconditions | Exact steps | Expected result | Required evidence | Status |
|---|---|---|---|---|---|---|
| I-00 | Native build, signing and device identity | Route A or B below approved; physical iPhone registered/connected; source snapshot identified | Build a native iOS development artifact, sign it, install on the named iPhone and record identifiers | Native app installs/launches on physical hardware with traceable signing/build identity | Xcode/EAS build log, signing/profile type, device model/iOS, build identifier | NOT EXECUTED |
| I-01 | Launch, guest and manual selection | I-00 passes | Cold launch; continue as guest; select synthetic site; inspect disclosure | Guest/manual journey works without account or GPS and fixture labeling is clear | Screen recording/screenshots and launch diagnostics | NOT EXECUTED |
| I-02 | Take Me Back, 4K/8K and performance | I-01 passes | Run the equivalent A-04 to A-06 protocol; capture first-frame/FPS/memory evidence with appropriate Apple tools plus in-app samples | Stable renderer; measured 4K result meets provisional gates; 8K result recorded | In-app samples, Instruments/Xcode evidence where available, video | NOT EXECUTED |
| I-03 | Touch, motion, reset and fallback | Panorama active | Drag, enable/disable motion, rotate, reset and force static fallback | Correct and controllable behavior with usable fallback | Video and manual result | NOT EXECUTED |
| I-04 | Narration, subtitles, transcript and sources | Scene active; audio route recorded | Play/pause/restart; inspect synchronization, transcript and provenance screens | Complete, readable and synchronized local experience | Video/audio capture and screenshots | NOT EXECUTED |
| I-05 | Airplane-mode playback | Native artifact installed and online baseline complete | Force-quit; enable airplane mode; cold launch and repeat full bundled journey | No network/Metro dependency; local scene/audio/text/sources work | Video showing airplane mode, launch logs and manual result | NOT EXECUTED |
| I-06 | Lifecycle, memory, thermal and stability | Scene active; ambient/case conditions recorded | Perform 20 background/foreground cycles and a 10-minute interaction run; collect memory/thermal/crash diagnostics | No crash, termination, unrecovered canvas or unacceptable thermal behavior | Cycle count, Xcode/Instruments logs, device observation and crash reports | NOT EXECUTED |
| I-07 | VoiceOver and accessibility | VoiceOver and accessibility settings available | Traverse all non-canvas controls; test larger text, contrast, reduced motion and static fallback | Logical labels/order, operable controls, no critical clipping, usable no-motion path | VoiceOver recording or detailed audit notes and screenshots | NOT EXECUTED |
| I-08 | Final stability review | I-00 through I-07 evidence collected | Review crashes, warnings, failures and accessibility blockers; repeat ambiguous defects | No unresolved critical defect; results trace to device/build | Signed result summary and linked defects | NOT EXECUTED |

## iOS build routes

### Route A — existing Mac, Xcode and physical iPhone

Use an existing Mac and Apple Account/Personal Team or existing development team. Install the project dependencies, run `pnpm exec expo run:ios --device` from `apps/mobile`, select the intended signing team in Xcode, install on the named iPhone and record the native build/signing identifiers. Free Personal Team provisioning is temporary and is suitable only for this internal gate.

### Route B — EAS physical-device build after separate approval

Before any action, separately approve the Expo account, Apple Developer team/credential access, device registration, expected quota/cost and cloud upload. Only then configure EAS, register the physical device and request an iOS development build. No login, credential creation, registration or build is authorized by this matrix.

An Expo/Metro JavaScript export proves bundling only. It does not prove Xcode compilation, native signing, installation, Metal/GL rendering, offline behavior, lifecycle stability or VoiceOver operation.

## M1 completion checklist

M1 remains open until every item has evidence or an explicit founder-approved exception:

- [ ] Android native candidate installed and run on the approved physical device.
- [ ] iOS native build installed and run on the approved physical iPhone.
- [ ] 360 viewer, touch/motion/reset and fallback validated on both platforms.
- [ ] Bundled airplane-mode launch and playback validated on both platforms.
- [ ] Startup, scene loading, FPS, memory, thermal and lifecycle evidence recorded.
- [ ] Narration, subtitles, transcript and provenance journey validated.
- [ ] TalkBack/VoiceOver and other required accessibility checks documented.
- [ ] All critical defects resolved and regression evidence attached.
- [ ] Device/build identifiers and evidence paths are complete.
- [ ] Founder records explicit M1 acceptance and separately decides whether any later milestone may begin.

