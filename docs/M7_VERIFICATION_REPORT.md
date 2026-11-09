# M7 Historical Timeline Verification Report

Date: 2026-11-09

## Baseline and scope

- M6 baseline: `35261fef443cfa86740aca235797e47610161cb3`
- Branch: `codex/m7-interactive-historical-timeline`
- M7 state: uncommitted for review
- Expo, RSTBIT, cloud services, paid APIs, production AI, push, and deployment: untouched/not used

M7 is a functional synthetic engineering prototype. It does not contain an authentic reconstruction or archaeological claim.

## Implemented

- Integrated period selector inside Take Me Back with selected/loading/failure semantics.
- Exact BCE plus uncertain cross-era BCE/CE display and named fictional periods.
- Controlled yaw/pitch/FOV shared across panorama swaps.
- Cancellable latest-request-wins transition, current-plus-one-pending decode policy, stale/replaced image disposal, failure retention, and retry.
- Existing drag, pinch/button zoom, reset, and static fallback preserved.
- Period A retains bundled narration, captions, and transcript. Transition removes old playback; period B explicitly reports narration unavailable.
- Versioned timeline manifest and two local panorama states with consistent equirectangular orientation anchors.

## Synthetic fixture integrity

| Asset | Size | SHA-256 | Classification |
|---|---:|---|---|
| `panorama-4k.png` | 337,080 bytes | `05f4b57acb8ba803960a8fed1f3e38c8ba215fb521cf889253a0eff134a72ac4` | Unreviewed synthetic demonstration |
| `panorama-period-b.png` | 1,306,343 bytes | `2e29ae174d9dc49a51dd5b3fae2efdb4128257082da65b6a98d7c53dc95bf924` | AI-generated synthetic/speculative engineering fixture |

The manifest declares offline redistribution, attribution, dimensions, byte length, confidence, review status, and uncertainty. No historical source is claimed because the content is fictional.

## Automated verification

- Formatting: PASS.
- Flutter analyzer: PASS.
- Flutter tests: PASS, 34/34.
- `git diff --check`: PASS.
- Focused M7 widget coverage: selector rendering, selection, BCE/CE/uncertain formatting, exact camera preservation, rapid switching, load failure retention, fallback availability, semantics, RTL, and 2× text scaling.
- Existing M2–M6 regression suite remains included.

## Android emulator verification

- Device: `sdk_gphone64_x86_64`, `emulator-5554`.
- Android 15, API 35.
- Build mode: debug; incremental APK build/install passed.
- Disk headroom before build: 32,250,843,136 bytes.
- Journey: PASS — Home → Discover → Petra → Site Details → Take Me Back → Select fictional period → Explore panorama.
- Period A and B rendering: PASS.
- Drag before switch and camera preservation after switch: PASS by observation, with exact yaw/pitch/FOV equality additionally asserted in widget tests.
- Zoom/reset controls: present and retained from verified viewer; automated regression PASS.
- Static fallback on period B: PASS by emulator observation.
- Period B confidence/uncertainty and narration-unavailable state: PASS.
- Startup/runtime Flutter exception: none observed. Debug/IME emulator logs contain frame-skip/jank warnings and are not a performance qualification.
- Failed-load retention and rapid race: automated injection PASS; packaged-emulator fault injection NOT EXECUTED.

## Accessibility

- Semantic period labels, selected/loading values, live announcements, touch controls, RTL, and large text: automated PASS.
- Visual selected state and readable date labels: emulator PASS.
- Human TalkBack traversal: NOT EXECUTED.
- Physical-device screen reader, motion, and memory-pressure behavior: BLOCKED.
- VoiceOver/iOS: NOT EXECUTED on Windows.

## Evidence

- `evidence/flutter-m7/VERIFICATION.md`
- `evidence/flutter-m7/dart-format.txt`
- `evidence/flutter-m7/flutter-analyze.txt`
- `evidence/flutter-m7/flutter-test.txt`
- `evidence/flutter-m7/git-diff-check.txt`
- `evidence/flutter-m7/04-period-selector.png`
- `evidence/flutter-m7/05-period-a-panorama.png`
- `evidence/flutter-m7/06-period-a-rotated.png`
- `evidence/flutter-m7/07-period-b-selected.png`
- `evidence/flutter-m7/08-period-b-panorama.png`
- `evidence/flutter-m7/09-period-b-static-fallback.png`
- `evidence/flutter-m7/10-period-b-audio-unavailable.png`
- `evidence/flutter-m7/11-period-loading.png`
- `evidence/flutter-m7/runtime-logcat.txt`
- `evidence/flutter-m7/emulator-details.txt`

Screenshot `11-period-loading.png` records the pending/disabled period-selection state. The explicit loading-progress semantics are additionally covered by automated widget testing because the local asset transition completed too quickly for a dependable progress-indicator capture.

## Decision

**GO** for review of the synthetic M7 prototype and for physical-device/iOS qualification work.

**NO-GO** for authentic historical release, production content, physical-device qualification, or iOS distribution. Those gates require sourced and rights-cleared content, qualified review, physical Android testing, Mac/iPhone verification, and human screen-reader testing.
