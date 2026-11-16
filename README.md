# PastVoy

> **Commercial development paused — academic-only development continues.**
>
> PastVoy is preserved for courses, assignments, presentations,
> demonstrations, and required academic submissions. Commercial development,
> marketing, monetization, and launch work are paused as of 2026-11-16. See
> [docs/PROJECT_PAUSE.md](docs/PROJECT_PAUSE.md) before resuming work.

**Explore the Past. Experience History.**

PastVoy is a mobile-first historical exploration experience. The first pilot is intentionally narrow: a guest chooses one curated site, opens one historically reviewed 360-degree experience, listens to narration, reads captions, and can inspect sources and reconstruction uncertainty.

## Current status

The latest preserved academic baseline includes the Flutter Course MVP, the
offline Ask PastVoy demonstration, and complete 132-key engineering-draft UI
catalogs for English, Hebrew, Arabic, and French. Spanish, German, Italian, and
Portuguese retain the localization foundation and English fallback. All
non-English catalogs require human linguistic review; historical content,
captions, transcripts, and narration are not fully localized.

**M11 is preserved in local commit `cc7cf2f0578d83531e76cef2603bcc5011b9912d`; the controlled visual rebrand is preserved on `codex/pastvoy-rebrand`.** The active Flutter interface and native display names use PastVoy and the new tagline. The deterministic guide is now presented as Ask PastVoy and remains visibly labelled offline and not live AI. Technical identifiers stay unchanged to protect upgrades and native builds. Physical Android, native iOS, human assistive-technology testing, authentic historical content/rights, official AI grading compliance, live-AI readiness, verified domain control, and public production release remain **BLOCKED / NOT EXECUTED / UNVERIFIED** as applicable.

M13 adds a localization foundation on top of the preserved M12 work: device fallback, persistent language selection, Flutter ARBs for eight declared locales, RTL direction, and honest coverage warnings. Most UI and all real historical/narration content remain English; translations are draft and unreviewed. No alternate voice, account, billing, paid entitlement, or live AI service exists. Freemium prices and allowances are planning hypotheses only.

The earlier Expo M1 feasibility implementation remains preserved in `apps/mobile`; its historical hardware-gate status below is unchanged.

The bundled demonstration is an engineering fixture. It is not a depiction of Caesarea or any real historical place.

The M7 Historical Timeline is a functional engineering prototype using fictional dates and synthetic imagery only. It is not a historical reconstruction. Any future authentic content must remain source-mapped, rights-cleared, reviewed, uncertainty-labeled, and explicit about artistic interpretation; AI-generated visuals must never be presented as verified historical reality.

Android native compilation is verified for the internal arm64 release-evidence APK documented in [docs/M1_HARDWARE_TEST_MATRIX.md](docs/M1_HARDWARE_TEST_MATRIX.md). The artifact is debug-certificate signed and is not a production release. Installation, physical Android execution, native iOS execution, offline playback, runtime performance, stability, and accessibility remain **NOT EXECUTED**; M1 is still open.

## Architecture

- `apps/mobile`: Expo SDK 57 / React Native 0.86 application and lightweight Three.js panorama spike.
- `apps/flutter_mobile`: intended mobile direction; Material 3 browsing, interactive synthetic timeline panoramas, offline narration/captions/transcript, provenance validation, accessibility-oriented reflow, and opt-in profile instrumentation.
- `packages/contracts`: shared Zod schemas and TypeScript types for immutable content packs.
- `services/api`: FastAPI modular-monolith foundation with a fixture-backed read-only catalog.
- `content/fixtures`: non-production demonstration metadata and generated local assets.
- `docs`: product, architecture, risk, historical-integrity, testing, and roadmap records.

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) and [docs/DECISIONS.md](docs/DECISIONS.md).
The verified scope, results, limitations, and remaining hardware gate are recorded in [docs/M1_COMPLETION_REPORT.md](docs/M1_COMPLETION_REPORT.md).
Founder-ready Android/iOS build and evidence instructions are in [docs/M1_HARDWARE_GATE.md](docs/M1_HARDWARE_GATE.md).
The authoritative row-by-row device checklist and completion criteria are in [docs/M1_HARDWARE_TEST_MATRIX.md](docs/M1_HARDWARE_TEST_MATRIX.md).
Flutter M5 qualification results and remaining hardware checks are in [docs/M5_QUALIFICATION_REPORT.md](docs/M5_QUALIFICATION_REPORT.md) and [docs/M5_DEVICE_TEST_MATRIX.md](docs/M5_DEVICE_TEST_MATRIX.md).

M6 preparation is documented in [docs/IOS_READINESS_PLAN.md](docs/IOS_READINESS_PLAN.md), [docs/HISTORICAL_TIMELINE_UX.md](docs/HISTORICAL_TIMELINE_UX.md), and [docs/AI_HISTORICAL_GUIDE_ARCHITECTURE.md](docs/AI_HISTORICAL_GUIDE_ARCHITECTURE.md).

M7 implementation and verification are recorded in [docs/M7_VERIFICATION_REPORT.md](docs/M7_VERIFICATION_REPORT.md).

M8 emulator qualification and the conditional Pompeii Forum pilot assessment are recorded in [docs/M8_VERIFICATION_REPORT.md](docs/M8_VERIFICATION_REPORT.md), [docs/HISTORICAL_PILOT_RESEARCH.md](docs/HISTORICAL_PILOT_RESEARCH.md), and [docs/M8_ANDROID_DEVICE_TEST_PLAN.md](docs/M8_ANDROID_DEVICE_TEST_PLAN.md). No authentic reconstruction asset has been created or approved.

M9 tracing, measurements, claim governance, and rights blockers are documented in [docs/PERFORMANCE_INSTRUMENTATION.md](docs/PERFORMANCE_INSTRUMENTATION.md), [docs/M9_VERIFICATION_REPORT.md](docs/M9_VERIFICATION_REPORT.md), [docs/POMPEII_CLAIM_MATRIX.md](docs/POMPEII_CLAIM_MATRIX.md), and [docs/POMPEII_RIGHTS_REGISTER.md](docs/POMPEII_RIGHTS_REGISTER.md).

M10 course readiness is documented in [docs/M10_COURSE_MVP_VERIFICATION_REPORT.md](docs/M10_COURSE_MVP_VERIFICATION_REPORT.md), [docs/COURSE_MVP_RELEASE_CHECKLIST.md](docs/COURSE_MVP_RELEASE_CHECKLIST.md), [docs/COURSE_MVP_DEMO_SCRIPT.md](docs/COURSE_MVP_DEMO_SCRIPT.md), and [docs/COURSE_AI_REQUIREMENTS.md](docs/COURSE_AI_REQUIREMENTS.md).

M11 offline guide behavior, security boundary, evidence, and deferred live-service gates are documented in [docs/M11_AI_GUIDE_VERIFICATION_REPORT.md](docs/M11_AI_GUIDE_VERIFICATION_REPORT.md) and [docs/AI_INTEGRATION_READINESS.md](docs/AI_INTEGRATION_READINESS.md).

The PastVoy visual rebrand, preserved technical identifiers, and inactive `pastvoy.com` domain plan are documented in [docs/PASTVOY_REBRAND_PLAN.md](docs/PASTVOY_REBRAND_PLAN.md) and [docs/PASTVOY_REBRAND_VERIFICATION.md](docs/PASTVOY_REBRAND_VERIFICATION.md). The domain is not assumed to be registered, controlled, or configured.

M13 localization, voice, freemium, entitlement, economics, security, store, and global-readiness planning is indexed by [docs/M13_ACCEPTANCE_AND_VERIFICATION.md](docs/M13_ACCEPTANCE_AND_VERIFICATION.md), [docs/M13_LOCALIZATION_AND_VOICE_PLAN.md](docs/M13_LOCALIZATION_AND_VOICE_PLAN.md), and [docs/PASTVOY_GLOBAL_PRODUCT_ROADMAP.md](docs/PASTVOY_GLOBAL_PRODUCT_ROADMAP.md). These documents describe gated future architecture; they do not activate production services.

## Prerequisites

- Node.js 22.13 or newer
- pnpm 11
- Python 3.13 (3.11+ is expected to work)
- Xcode/Android Studio and physical devices for the renderer acceptance gate

## Setup and verification

```powershell
pnpm install
pnpm verify

python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r services/api/requirements-dev.txt
python -m pytest services/api/tests
```

Start the API:

```powershell
python -m uvicorn services.api.app.main:app --reload
```

Start the mobile development server:

```powershell
pnpm mobile
```

Check the local Android toolchain without launching an emulator:

```powershell
pnpm android:check
```

See the hardware-gate document before building or installing; emulator results do not satisfy M1.

Use an Expo development build for physical-device GL verification. Simulator results do not satisfy the M1 gate.

For the approved existing Android evidence candidate, use the single founder entry point; it verifies the pinned hash, refuses emulators or ambiguous devices, installs/launches, saves evidence, and opens the manual checklist:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass `
  -File scripts\android-install-release-evidence.ps1
```

## Safety and content rules

- Never present a reconstruction as authentic until its sources, uncertainties, reviewer, and redistribution rights are recorded and approved.
- Never add secrets or production data to the repository.
- Core use remains guest-first and manual site selection must work without location permission.
- RSTBIT is a separate project and must not be accessed or copied into this repository.

