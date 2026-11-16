# PastVoy Project Pause and Academic Continuation

**Commercial development paused — academic-only development continues.**

Pause date: 2026-11-16  
Preservation branch: `codex/project-pause-academic-preservation`  
Repository history: TourGuy → PastVoy  
Proposed domain: `pastvoy.com`

## Decision and permitted scope

Commercial development, launch preparation, marketing, monetization, paid
services, production AI, and store-release work are paused while RSTBIT and
Structake are prioritized. PastVoy remains active only for courses,
assignments, presentations, demonstrations, and required academic submissions.
Course-related fixes and features may continue when separately requested.

This pause does not authorize work in RSTBIT or Structake, does not cancel
academic deliverables, and does not delete or abandon PastVoy. Commercial work
must not resume without explicit owner authorization.

The product began as TourGuy and was later visually rebranded as PastVoy. Git
history, the `C:\src\tourguy` workspace, Android/iOS identifiers, Dart package
name, internal automation keys, performance schema, content-pack identifiers,
and earlier historical records intentionally retain TourGuy identifiers where
changing them would break traceability or compatibility. `pastvoy.com` is the
proposed product domain, but repository evidence does not verify registration,
ownership, DNS, TLS, hosting, mail, or application-association configuration.

## Preserved milestone and localization status

- M2–M11 Flutter milestones are preserved as dedicated local branches and
  commits, including navigation, offline content, interactive panorama,
  narration, timeline, instrumentation, course readiness, and the offline Ask
  PastVoy guide demonstration.
- The PastVoy rebrand is preserved at
  `4a707cc82e48dbffe491ba9588a32be7944a6ca7`.
- M13 localization/startup planning is preserved through
  `1bf9f36e5bdaae4681275fb3510a9369ee8739ce`.
- The English UI catalog has 132 keys at
  `d27daa3abe94ff24193e309332d3b688d2e50f71`.
- Hebrew, Arabic, and French each have complete 132-key engineering drafts.
  Their baseline commits are `475ee0097ce1e108e3a38dc9369f22177cf85925`,
  `baf99386c17ffad9282251e6359e2b1f13e4e031`, and
  `899cbbabd13e8d603a3de48f9853f4cfdd9b783a` respectively.
- Spanish, German, Italian, and Portuguese declare supported locales but still
  use the documented foundation/English fallback. The interrupted Spanish task
  did not change the catalog.
- The French baseline passed formatting, analysis, `57/57` Flutter tests, and
  `git diff --check`. All translations remain **DRAFT / HUMAN REVIEW
  REQUIRED**.

## Implemented academic demonstration capabilities

- Material 3 Flutter navigation: Home → Discover → destination details → Take
  Me Back.
- Local destination search and reusable responsive UI components.
- Offline synthetic 360-degree panorama with drag, pinch/zoom buttons, reset,
  loading state, integrity validation, and a static fallback.
- A two-period fictional timeline that preserves camera orientation and zoom.
- Bundled English engineering narration, WebVTT captions, transcript, playback
  controls, and lifecycle handling.
- Offline deterministic Ask PastVoy answers linked to allowlisted local source
  metadata. This is explicitly **not live AI inference**.
- Accessibility-oriented semantics, RTL support, 2× text reflow tests, and
  language persistence/continuity tests.
- Opt-in profile tracing for startup, panorama loading, period transitions,
  resource disposal, and audio lifecycle.

These are academic/demo capabilities. The panorama and dates are synthetic,
the demonstration destinations are not claim-level historically approved, and
the app is not production-ready.

## Missing production capabilities and blockers

- No authentic, expert-approved, rights-cleared historical reconstruction.
- Pompeii Forum research is preliminary; every production asset/use class in
  `POMPEII_RIGHTS_REGISTER.md` remains blocked pending written clearance.
- No production backend, account system, live AI service, payments,
  subscriptions, analytics, crash reporting, cloud content delivery, GPS flow,
  or store release.
- No production signing, Play/App Store credentials, privacy/terms deployment,
  support channel, DNS, deep links, or verified domain control.
- No native-speaker approval for Hebrew, Arabic, or French; the remaining four
  non-English catalogs are incomplete.
- Historical content, search aliases, captions, transcripts, and narration are
  not comprehensively localized.
- Human TalkBack and VoiceOver qualification remains not executed.

## Android and iOS evidence

- Android emulator execution has verified the Course MVP journey, offline
  synthetic panorama, fictional period switching, narration/captions,
  transcript, and Ask PastVoy demonstration. M10 documented a successful
  profile APK build and emulator install.
- M12 physical Android qualification is **BLOCKED**. The authorized inventory
  found only `emulator-5554`; no physical phone was installed to or tested.
- Physical gesture, audio-route, battery/thermal, TalkBack, crash/ANR, and
  profile performance qualification remain blocked or not executed.
- The Flutter iOS scaffold is preserved. Native iOS compilation, signing,
  Simulator execution, physical iPhone testing, and VoiceOver qualification
  were not executed on Windows.
- Evidence directories are intentionally ignored by Git. Reports under `docs/`
  are preserved, while binary evidence remains local unless separately backed
  up.

## Offline content, provenance, and licensing

The Git-tracked academic pack `synthetic-panorama-v1` contains:

- `panorama-4k.png` — synthetic 4096×2048 panorama;
- `panorama-8k.png` — synthetic 8192×4096 panorama;
- `panorama-period-b.png` — AI-generated abstract timeline test image;
- `narration-en.wav` — English engineering narration;
- `subtitles-en.vtt` — matching engineering captions;
- manifest and timeline manifest with byte lengths, SHA-256 hashes, review
  status, and offline rights declarations.

The pack makes no historical claim. Its manifest labels it an internal
synthetic engineering fixture, permits offline redistribution, and disallows
commercial use. No authentic Pompeii geometry, photograph, plan, texture,
model, panorama, or narration was downloaded into the repository. Public
availability must never be treated as commercial/offline redistribution
permission.

The largest tracked file is about 1.3 MB, well below GitHub's ordinary
large-file limit. Git LFS is not configured or required for the preserved
source. No LFS quota or paid storage was activated.

## Environment variables and local-only configuration

The repository does not require application secrets for the offline Course
MVP. Known environment/configuration names are listed without values:

- `TOURGUY_PERF_TRACE` — optional Flutter compile-time trace flag; disabled by
  default and must not be enabled for a normal release build.
- `ANDROID_HOME` / `ANDROID_SDK_ROOT` — optional Android SDK discovery inputs.
- `JAVA_HOME` — optional JDK discovery input.
- `FLUTTER_ROOT` — used by generated iOS project build phases.
- `LOCALAPPDATA` and `PATH` — standard Windows tool-discovery inputs.

`.env`, local Android configuration, signing files, IDE state, generated native
output, builds, APK/AAB/IPA files, evidence, dependencies, and caches are
ignored. Never commit values, credentials, private keys, production customer
data, or signing material.

## Assets not preserved by ordinary Git

- `C:\src\tourguy\evidence\` contains 56,422 ignored files totaling about
  1.48 GB: screenshots, traces, logs, emulator captures, dependency-layout
  backups, and APK copies. It is local evidence storage, not a verified
  off-machine backup.
- `C:\src\tourguy\apps\flutter_mobile\build\` contains 5,823 ignored files
  totaling about 2.47 GB of generated Flutter/Gradle output. The current local
  release APK is 56,704,926 bytes with SHA-256
  `0BF5EC974CA43D8A73EEE2D81CB9AA1D8EAE8330AA59F81C25DFBD9E48DBEDC2`;
  it is not uploaded to GitHub and is not production-signed.
- The local M10 profile evidence APK at
  `evidence\flutter-m10\apk\TourGuy-course-mvp-profile.apk` is 94,245,037
  bytes with SHA-256
  `0190ECB1D9C7D672898ABDDBA70BC69747D38FDF3A4F0239F6B14741E0B4B3DD`.
  The traced copy has a different container hash recorded in local evidence.
- The ignored Expo `apps\mobile\android` generated tree contains 1,015 files
  totaling about 633 MB. It is not source-of-truth history and can be regenerated
  from tracked Expo source and lockfiles. No ignored Expo iOS tree exists.
- The ignored Expo development keystore at
  `apps\mobile\android\app\debug.keystore` is a debug-only local artifact and
  is not a production signing identity.
- No production keystore, Apple certificate, provisioning profile, private key,
  or store credential was found or preserved in Git.
- Git LFS has no tracked objects. Dependency directories and generated native
  outputs are intentionally excluded and must be restored from lockfiles and
  supported toolchains.
- The private GitHub repository is the verified off-machine backup for tracked
  Git history only. Large ignored evidence/builds and signing material still
  need a separately approved encrypted backup if long-term retention is
  required.

## Automation pause

GitHub Actions is disabled at repository level before preservation pushes so
branch uploads do not start nonessential CI or consume private-repository
minutes. The workflow remains versioned in `.github/workflows/ci.yml` for
future academic verification. No domain, account, subscription, service, or
data was deleted or cancelled.

## Exact setup and resume procedure

Use only the private repository and an authorized workspace:

```powershell
git clone https://github.com/hady1012/pastvoy.git C:\src\tourguy
Set-Location C:\src\tourguy
git fetch --all --prune
git switch codex/project-pause-academic-preservation

# Flutter academic Course MVP
Set-Location apps\flutter_mobile
flutter pub get
flutter gen-l10n
dart run tool\normalize_arabic_l10n_bidi.dart
dart format --output=none --set-exit-if-changed .
flutter analyze --no-pub
flutter test --no-pub
git diff --check

# Optional legacy/API academic checks from repository root
Set-Location C:\src\tourguy
pnpm install --frozen-lockfile
pnpm verify
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r services\api\requirements-dev.txt
python -m pytest services\api\tests
```

Before changing code, read this file, the relevant milestone verification
report, `README.md`, `docs/ARCHITECTURE.md`, and `docs/ROADMAP.md`. Create a new
`codex/` branch from the preservation baseline for each academic task. Keep
demo/synthetic labels visible, preserve content hashes, and rerun the relevant
quality gates. Re-enable GitHub Actions only when an academic task explicitly
needs CI and available quota/cost has been reviewed.

Commercial development may resume only after explicit authorization plus a
fresh review of rights, historical evidence, privacy/security, production
signing, physical devices, domain control, infrastructure, costs, and release
governance.
