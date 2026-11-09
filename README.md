# Tourguy

Tourguy is a mobile-first historical time-travel experience. The first pilot is intentionally narrow: a guest chooses one curated site, opens one historically reviewed 360-degree experience, listens to narration, reads captions, and can inspect sources and reconstruction uncertainty.

## Current status

**Flutter M6 source, tests, iOS scaffold, and documentation are preserved together in a focused local baseline before M7 work.** The M2–M5 offline journey remains intact. M6 adds an additive iOS scaffold (not built or tested on Windows), pure-Dart Historical Timeline domain/controller contracts, validation tests, and future AI-guide architecture. No timeline UI, authentic reconstruction, AI provider, cloud service, or production API was added. Physical Android remains **BLOCKED** after the single M5 device inventory; it was not repeated.

The earlier Expo M1 feasibility implementation remains preserved in `apps/mobile`; its historical hardware-gate status below is unchanged.

The bundled demonstration is an engineering fixture. It is not a depiction of Caesarea or any real historical place.

A future Historical Timeline experience is documented in the roadmap and architecture only. It is not implemented. Any period-specific reconstruction must remain source-mapped, rights-cleared, reviewed, uncertainty-labeled, and explicit about artistic interpretation; AI-generated visuals must never be presented as verified historical reality.

Android native compilation is verified for the internal arm64 release-evidence APK documented in [docs/M1_HARDWARE_TEST_MATRIX.md](docs/M1_HARDWARE_TEST_MATRIX.md). The artifact is debug-certificate signed and is not a production release. Installation, physical Android execution, native iOS execution, offline playback, runtime performance, stability, and accessibility remain **NOT EXECUTED**; M1 is still open.

## Architecture

- `apps/mobile`: Expo SDK 57 / React Native 0.86 application and lightweight Three.js panorama spike.
- `apps/flutter_mobile`: intended mobile direction; Material 3 Flutter M2 browsing baseline, synthetic offline M3 panorama, and M4 audible narration/accessibility foundation.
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

