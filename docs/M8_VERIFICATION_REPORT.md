# M8 Quality, Performance and Historical Pilot Report

Date: 2026-11-09

## Git and scope

- M7 baseline: `32f7175a43ca665df53d35f2096206a617155f21`
- Branch: `codex/m8-quality-historical-pilot`
- M8 state: uncommitted for review
- Physical-phone scan/test: not performed; BLOCKED
- Expo, cloud, paid services, production AI, push, merge, and deployment: untouched/not used

## Test environment

- Android 15/API 35 TourGuy emulator, `sdk_gphone64_x86_64`, target `emulator-5554`
- Current profile APK: 73.3 MB; build passed in 355.9 seconds
- Package: `com.tourguy.flutter_mobile`
- One System UI ANR occurred after emulator startup. The TourGuy process remained responsive; it is recorded as emulator instability, not hidden as an app pass.

## Measurements

### Cold start

Five successful `am start -W -S` profile runs: 5,762, 4,856, 3,280, 3,250, and 3,730 ms.

- Median: **3,730 ms**
- Mean: **4,176 ms**
- Range: **3,250–5,762 ms**
- One preceding run timed out with `LaunchState: UNKNOWN`, `WaitTime: 12,984 ms`, during emulator instability.

These are emulator measurements, not a device launch target. No startup optimization was accepted without a trace isolating application work.

### Timeline switching and memory

| Settled point | Total PSS | Total RSS | Native heap |
|---|---:|---:|---:|
| Before switching | 135,149 KB | 243,164 KB | 33,618 KB |
| After 30 switches + 13 s | 143,742 KB | 252,000 KB | 35,116 KB |
| After 60 switches + 13 s | 144,427 KB | 252,888 KB | 35,517 KB |
| Later after audio cleanup | 139,572 KB | 246,792 KB | not separately recorded |

The first batch added 8,593 KB PSS; the second added only 685 KB over the first settled batch, and the later reading reclaimed 4,855 KB. This controlled run shows a plateau, not continuing linear growth. It does not prove leak-freedom under physical-device pressure.

- 60 paced alternating selections: PASS; app responsive.
- 20 additional rapid alternating taps: PASS; latest visible state responsive; no matching app crash/OOM error found.
- Camera-direction continuity across a dragged view and period swap: visual emulator PASS; exact yaw/pitch/FOV remains automated-test verified.
- Asset disposal: indirectly supported by controller tests and the memory plateau; decoded-object lifetime was not instrumented directly.

### Frame pacing and loading latency

- Android `gfxinfo`: returned zero Flutter-rendered frames for the SurfaceView.
- SurfaceFlinger latency attempt: no usable frame timestamps.
- Sustained FPS/jank: **NOT MEASURED**.
- Panorama decode/first-frame latency: **NOT MEASURED** because no in-app trace marker exists; fixed screenshot waits are not reported as load time.

No speculative optimization was made.

## Stability and behavior

- Offline journey with Wi-Fi and mobile data disabled: PASS; period B loaded from bundled assets.
- Background/foreground: PASS; selected period and panorama returned intact.
- Audio cleanup: PASS; ExoPlayer logged `Init` for period A and `Release` when switching to period B without narration.
- Startup/runtime TourGuy crash: none observed.
- Physical Android: BLOCKED.

## Accessibility

- Existing semantic labels, selected/loading/failure state, RTL, and 2x text widget coverage reran in the 34-test suite: PASS.
- Profile-emulator selector remained readable and operable during stress: PASS.
- Human TalkBack: NOT EXECUTED.
- Human VoiceOver/iOS: NOT EXECUTED.
- No genuine automated-coverage gap requiring a code change was identified in M8.

## iOS readiness

Static Windows review confirms the iOS 15.0 scaffold, Runner project/workspace, placeholder bundle IDs, automatic signing without a team, and generated `audio_session`/`just_audio` registration. Native compilation, dependency resolution, signing, runtime, audio routing, Instruments, VoiceOver, and device behavior remain NOT EXECUTED. The existing Mac/Xcode checklist remains authoritative.

## Historical pilot

The Pompeii Forum is a conditional candidate for late Samnite/Hellenistic and Augustan/early-imperial periods. Historical and survey evidence is promising, but the available Open Heritage 3D survey is CC BY-NC-SA and Park imagery/reproduction requires authorization. See `HISTORICAL_PILOT_RESEARCH.md`.

## Quality gates

- M7 freeze gate: formatting PASS, analyzer PASS, tests PASS 34/34, diff check PASS.
- Final M8 gate: formatting PASS (28 files, 0 changed), analyzer PASS, tests PASS 34/34, and `git diff --check` PASS.

## Decision

**GO** for M8 engineering review and a Pompeii source/rights discovery phase.

**NO-GO** for production performance qualification, physical-device release, iOS release, or authentic reconstruction generation. Frame pacing, physical memory/thermal behavior, human assistive technology, commercial rights, and expert historical approval remain open.
