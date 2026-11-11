# PastVoy Rebrand Verification

Date: 2026-11-12
M11 baseline: `cc7cf2f0578d83531e76cef2603bcc5011b9912d`
Branch: `codex/pastvoy-rebrand`

## Scope

This verification covers the controlled visual rebrand from TourGuy to PastVoy. The M11 offline guide implementation remains the preceding committed behavioral baseline. Historical milestone reports and evidence retain the name that was accurate when they were created.

## Implemented branding

- Flutter application title and Home wordmark: PastVoy.
- Home tagline: `Explore the Past. Experience History.`
- Supporting Home copy names PastVoy.
- Embedded historical guide: Ask PastVoy.
- Guide input accessibility label names the offline PastVoy demonstration.
- Android application display label: PastVoy.
- iOS `CFBundleDisplayName` and `CFBundleName`: PastVoy.
- README, current architecture/roadmap/AI readiness, course demo, release checklist, and progress documentation updated.

The `OFFLINE DEMO · NOT LIVE AI` disclosure remains unchanged and visible. No historical claim, model, provider, key, network call, dependency, or production service was added.

## Identifier preservation

Android `applicationId` and namespace, iOS bundle identifier, Kotlin package, Flutter directory/package, content-pack identifiers, performance schema, stable internal Dart/test symbols, Expo source, and Git history remain unchanged. See `PASTVOY_REBRAND_PLAN.md` for the migration assessment.

## Verification status

### Automated quality

- `dart format .`: PASS — 34 files checked, 0 changed in the final gate.
- `flutter analyze --no-pub`: PASS — no issues.
- `flutter test --no-pub`: PASS — 46/46.
- `git diff --check`: PASS.
- Content-manifest validation: PASS after the PastVoy owner/attribution copy update; asset identifiers, bytes, and SHA-256 values are unchanged.
- Automated coverage includes PastVoy application title/wordmark/tagline, wordmark semantics, Ask PastVoy copy, guide accessibility, context invalidation, RTL/2× text, and the complete Course MVP journey.

### Android emulator

Device: existing `TourGuy_API_35` AVD, Android 15 / API 35, `emulator-5554`.

- PASS — profile APK built, installed, and launched under the preserved package `com.tourguy.flutter_mobile`.
- PASS — APK application label is `PastVoy`; version remains `1.0.0` (1), minimum SDK 24, target SDK 36.
- PASS — Home renders the PastVoy wordmark, supplied tagline, PastVoy supporting copy, and existing accessible Material 3 layout without visible overflow.
- PASS — Home → Discover → Petra → Details → Take Me Back → panorama → Ask PastVoy completed on the emulator.
- PASS — Ask PastVoy displayed `OFFLINE DEMO · NOT LIVE AI`, suggested questions, safe empty state, and a deterministic source-linked answer.
- PASS — interactive panorama and fictional period controls rendered; existing automated coverage continues to verify camera preservation and context invalidation.
- PASS — captured app-process log contains no fatal Android/Flutter exception match.

The emulator displayed one `System UI isn't responding` dialog immediately after its cold boot/profile install. Selecting **Wait** recovered the emulator, and the complete app journey then passed. This is retained as emulator-infrastructure instability; it is not treated as an app crash or hidden from the result.

Profile APK: 43,011,811 bytes; SHA-256 `5837435814C021557A632F6F0BA0CC5839EFA4FA7563B779B17420EA17CA4DE8`. The APK is an internal profile artifact, not production signed or approved for distribution.

### iOS and hardware boundary

iOS source inspection confirms `CFBundleDisplayName` and `CFBundleName` are PastVoy. Native iOS compilation, signing, Simulator, and iPhone testing were not executed on Windows. Physical Android, TalkBack, and VoiceOver testing were not executed.

## Domain status

`pastvoy.com` is documented as an intended future website/policy/support/backend/deep-link domain only. Registration, ownership, DNS, TLS, hosting, email, and platform association are **UNVERIFIED / NOT CONFIGURED**. No external domain action occurred.

## Decision boundary

**GO for the internal Flutter Android-emulator/course demonstration. NO-GO for public release, technical-identifier migration, domain activation, authentic historical publication, physical-device qualification, native iOS qualification, or live AI.**

## Evidence

- `evidence/pastvoy-rebrand/screenshots/pastvoy-home-clean.png`
- `evidence/pastvoy-rebrand/screenshots/pastvoy-discover.png`
- `evidence/pastvoy-rebrand/screenshots/pastvoy-panorama.png`
- `evidence/pastvoy-rebrand/screenshots/ask-pastvoy.png`
- `evidence/pastvoy-rebrand/screenshots/ask-pastvoy-answer.png`
- `evidence/pastvoy-rebrand/logs/runtime-logcat.txt`
- `evidence/pastvoy-rebrand/logs/apk-metadata.txt`
- `evidence/pastvoy-rebrand/logs/apk-badging.txt`
- `evidence/pastvoy-rebrand/logs/package-details.txt`
- `evidence/pastvoy-rebrand/logs/screenshot-hashes.txt`

Evidence and generated build output are ignored and remain outside the reviewable source diff.
