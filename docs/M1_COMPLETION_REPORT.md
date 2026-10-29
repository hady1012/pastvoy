# Milestone M1 Completion Report

Date: 2026-10-29  
Status: **Implementation complete; Android APK compilation verified; physical-device gates remain open**

## Scope boundary

M1 preserves Tourguy's intended premium historical time-travel product while using a static equirectangular panorama only as a bounded renderer and interaction spike. The repository does not contain AI, payments, accounts, GPS matching, AR, Unity, production infrastructure, or authentic historical content.

Caesarea remains an unapproved investigation candidate. The included experience is visibly and audibly labeled as a synthetic engineering fixture that depicts no real place or period.

## Files changed

### Repository and automation

- `.editorconfig`, `.gitignore`
- `package.json`, `pnpm-workspace.yaml`, `pnpm-lock.yaml`, `tsconfig.base.json`
- `.github/workflows/ci.yml`
- `README.md`
- `apps/mobile/eas.json`
- `scripts/android-environment.ps1`, `scripts/android-build-development.ps1`, `scripts/android-install-release-evidence.ps1`, `scripts/android-collect-evidence.ps1`
- `docs/M1_HARDWARE_GATE.md`, `docs/M1_HARDWARE_TEST_MATRIX.md`

### Phase 0 documentation

- `docs/PRODUCT_REQUIREMENTS.md`
- `docs/ARCHITECTURE.md`
- `docs/ROADMAP.md`
- `docs/BACKLOG.md`
- `docs/HISTORICAL_CONTENT_POLICY.md`
- `docs/TEST_PLAN.md`
- `docs/DECISIONS.md`
- `docs/PROGRESS_LOG.md`
- `docs/RISKS.md`
- `docs/SITE_SELECTION.md`
- `docs/M1_COMPLETION_REPORT.md`

### Mobile feasibility prototype

- `apps/mobile/package.json`, `app.json`, Babel/Metro/TypeScript configuration, and entry point
- `apps/mobile/src/App.tsx`
- `apps/mobile/src/components/ErrorBoundary.tsx`
- `apps/mobile/src/components/NarrationControls.tsx`
- `apps/mobile/src/components/PanoramaViewer.tsx`
- `apps/mobile/src/domain/captions.ts`, `content.ts`
- `apps/mobile/test/captions.test.ts`

### Contracts and neutral content fixture

- `packages/contracts/src/index.ts` and manifest tests/configuration
- `content/fixtures/synthetic-panorama-v1/catalog.json`
- `content/fixtures/synthetic-panorama-v1/manifest.json`
- Generated 4K/8K procedural panoramas, English WAV narration, and WebVTT captions
- `scripts/generate-fixtures.mjs`, `scripts/generate-narration.ps1`

### Fixture API—not a production backend

- `services/api/app/main.py`, `models.py`, `repository.py`
- API dependency files and six tests

The API is an in-process, read-only fixture adapter used to validate contracts. It has no database, cloud storage, deployment, identity, production telemetry, or mutable endpoint.

## Architecture decisions

1. **React Native + lightweight renderer is provisional.** Expo SDK 57, React Native 0.86, Expo GL, Three.js, and React Three Fiber are compatible under package checks, TypeScript compilation, Expo Doctor, and Metro production exports. Physical-device evidence is still required before the renderer is locked.
2. **Unity is excluded from M1.** It can be reconsidered only if real-device evidence shows that lightweight/native alternatives cannot meet a confirmed product requirement.
3. **Static panorama is a stepping stone.** The canvas is isolated so future reconstructed 360 content, richer scene layers, or a replacement renderer do not own navigation, captions, provenance, accessibility, or offline policy.
4. **Content packs are immutable and validated.** Version, compatibility, safe paths, byte lengths, SHA-256 hashes, locale, confidence, rights, and review state are part of the contract.
5. **Historical integrity is a release gate.** Non-fixture content requires approved sources and a named reviewer. Documented, inferred, and artistic claims remain distinct.
6. **Backend scope is bounded.** FastAPI is only a fixture-backed contract surface. Persistence, PostGIS, object storage, CDN delivery, and production operations are deferred.

## Working functionality

- Guest launch without account creation.
- Manual selection of a synthetic demonstration site without location permission.
- Era/confidence disclosure and **Take Me Back** action.
- Local equirectangular panorama rendered on an inward-facing Three.js sphere.
- Touch drag, reset view, optional gyro input, and user-forced static fallback.
- Local English narration, live captions, restart/play/pause, and full transcript.
- Sources, rights, confidence, and fixture disclosure screen.
- Bundled local assets requiring no network connection.
- Runtime Zod manifest validation and matching Pydantic validation.
- SHA-256 and byte-length verification tests for every fixture asset.
- Read-only health, landmark search, experience, and manifest fixture endpoints.

## Verification evidence

| Check | Actual result |
|---|---|
| `pnpm verify` | Passed on 2026-10-29: mobile/contracts TypeScript passed; 7/7 Vitest tests passed |
| `.\.venv\Scripts\python.exe -m pytest services/api/tests` | Passed: 6/6 tests; one third-party Starlette/AnyIO deprecation warning |
| `pnpm dlx expo-doctor apps/mobile` | Passed: 21/21 checks |
| `pnpm --filter @tourguy/mobile exec expo install --check` | Passed: dependencies up to date |
| Android Expo export | Passed: 758 modules, 3.8 MB Hermes bundle, three local assets included |
| iOS Expo export | Passed: 760 modules, 3.8 MB Hermes bundle, three local assets included |
| PowerShell parser check | Passed for all five repository scripts, including the pnpm-independent safe installer |
| Secret preflight | Passed filename, staged-path, private-key, common credential-token, credential-bearing URL and personal-email scans before the baseline commit; Gitleaks remains configured in CI but was not executed locally because it is not installed and no remote/CI run exists |
| Native Android development build | **Passed in `C:\src\tourguy`:** arm64 debug APK assembled in 6m54s; artifact SHA-256 recorded below |
| Native Android release-evidence build | **Passed in `C:\src\tourguy`:** bundled arm64 release APK assembled in 11m33s; embedded JS and three media assets verified |
| Git-baseline Android release-evidence rebuild | **Passed from clean commit `59f2358ab212eaa8ba1d370c3d8088006c99040b`:** arm64 release APK assembled in 6m41s; exact artifact provenance and comparison evidence recorded below |
| Neutral panorama inspection | Passed; procedural sky/horizon/grid visual, no real or historical imagery |
| Scope scan | Passed; no AI, payments, accounts, GPS matching, AR, or Unity implementation found |

Production bundle export verifies JavaScript/asset bundling only. It is not equivalent to native compilation, signing, installation, launch, GL rendering, or physical-device performance.

## Local source baseline and APK traceability

- Initial local baseline commit: `0f50e2345ae9d597224ddde755756910b4869bf7` (`chore: establish TourGuy M1 verified source baseline`), created 2026-10-29 at 16:21:48 +02:00.
- Baseline contents: 62 files covering source, tests, scripts, documentation, safe configuration/lockfiles and three explicitly synthetic fixture media assets.
- Excluded by policy and verified absent from the commit: APK/AAB/IPA artifacts, native generated projects, `node_modules`, evidence, caches, local environment files, machine-local configuration, signing keys/certificates and credential files.
- Android candidate: 50,338,665 bytes; SHA-256 `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66`; built 2026-10-29 at 11:43:36 +02:00.
- The APK **predates the initial commit** by approximately 4 hours 38 minutes. It was built from the short-path working tree before any source commit existed. Therefore it must not be described as produced from, reproducible from, or cryptographically attributable to commit `0f50e23`.
- No deliberate mobile runtime source, dependency lockfile, content manifest or mobile configuration change was made between the recorded APK build and the baseline operation. Documentation, release-management scripts and repository hygiene files did change afterward. Because no independent pre-build source snapshot exists and the generated Android native tree is ignored, the complete APK/source equivalence cannot be independently established.
- Toolchain recorded for the candidate: Node 22.19.0, pnpm 11.25.0 with hoisted workspace layout, Temurin Java 21.0.9, Expo SDK 57 / React Native 0.86.3, compile/target SDK 36, minimum SDK 29, NDK 27.1.12297006, Kotlin 2.1.20 and Gradle 9.3.1.
- Repository is local-only. No remote was created and no push or publication occurred.

### Git-baseline Android candidate (current installer target)

- Source identity was verified before the build: clean `master` at commit `59f2358ab212eaa8ba1d370c3d8088006c99040b`, tree `2155853f61cb151d508f89efd1d5a4f5f7faeb64`, with no configured remote.
- The previous candidate was copied before rebuilding to ignored audit evidence as `evidence/android-build-reproducibility/59f2358ab212eaa8ba1d370c3d8088006c99040b/previous-candidate/app-release-prebaseline-9654d02a.apk`. Its 50,338,665-byte size and SHA-256 `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66` were reverified after the copy.
- Pre-build checks passed: TypeScript compilation, 7/7 Vitest tests, 6/6 Python tests with one third-party deprecation warning, Expo Doctor 21/21, Expo dependency alignment, and all five PowerShell parsers.
- Exact build command: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/android-build-development.ps1 -ReleaseEvidenceBuild -Arm64Only`. It regenerated the ignored native Android project using the repository's documented clean-prebuild path and completed successfully in 6m41s (415.262 seconds total wrapper time; Gradle reported 547 tasks, 515 executed and 32 up-to-date).
- Current internal candidate: `apps/mobile/android/app/build/outputs/apk/release/app-release.apk`, completed 2026-10-29 at 16:33:41 +02:00, 50,338,665 bytes, SHA-256 `1356f31d3d477a260081babb85c85423b0be10ad1c5ded9e29e5c1f0ab0500b8`.
- APK metadata: package `com.tourguy.app`, version `0.1.0` / code 1, compile/target SDK 36, minimum SDK 29, and native ABI `arm64-v8a`. Zip alignment passed. APK Signature Scheme v2 verification passed with one generated Android debug signer; certificate SHA-256 is `fac61745dc0903786fb9ede62a962b399f7348f0bb6f899b8332667591033b9c`. This is not production signing.
- Comparison with the pre-baseline candidate found identical size and 1,332 matching ZIP entry names. All uncompressed entry hashes, compressed lengths, and entry timestamps match. The APK-level SHA-256 differs at the container/signing layer; no embedded runtime payload difference was detected. Byte identity is neither expected nor claimed.
- Ignored evidence includes the preserved old/new APK copies, full build log, AAPT badging, signing verification, zip-alignment result, and content-comparison summary under `evidence/android-build-reproducibility/59f2358ab212eaa8ba1d370c3d8088006c99040b/`.
- Toolchain: Node 22.19.0, pnpm 11.25.0 with the committed hoisted layout, Temurin Java 21.0.9, Expo SDK package 57.0.31 (Expo CLI 57.0.32), React Native 0.86.3, Gradle 9.3.1, Android build tools 36.0.0, compile/target SDK 36, minimum SDK 29, NDK 27.1.12297006, Kotlin 2.1.20 and KSP 2.1.20-2.0.1.
- The installer now pins the current candidate hash and records its source commit. The previous candidate remains separately preserved for audit but is no longer an approved install target.
- No APK was installed or launched. Every physical Android and iOS row remains `NOT EXECUTED`; M1 remains open.

## Device benchmark evidence

**No physical-device benchmark was performed. Startup, FPS, memory, thermal, 4K/8K rendering, lifecycle recovery, gyro, audio, captions, accessibility, fallback, and airplane-mode results are all NOT EXECUTED.**

- Android: ADB is installed and working, but `adb devices -l` reported no attached device on 2026-10-29.
- iOS: native device tooling is unavailable on this Windows host.
- Simulator/emulator output is not accepted as a substitute by the M1 gate.

### Hardware-gate preparation and build findings (2026-10-29)

- Android SDK platforms 35/36, build-tools 35/36, command-line tools, emulator tooling, and ADB are installed at the default user SDK path.
- Java/Javac 21.0.9 are available; `ANDROID_HOME`, `ANDROID_SDK_ROOT`, and `JAVA_HOME` were initially unset, so repository scripts now discover/configure the SDK process-locally.
- ADB 1.0.41 / platform-tools 37.0.1 runs, but reports no connected physical device.
- Expo prebuild generated the Android native project. The resolved configuration is application ID `com.tourguy.app`, version `0.1.0` / code 1, compile/target SDK 36, minimum SDK 29, NDK 27.1.12297006, Kotlin 2.1.20, and Gradle 9.3.1.
- The source was copied to the isolated short-path build workspace `C:\src\tourguy`. A 200-file SHA-256/size comparison found zero copy differences; generated dependency/native/build directories were excluded. The original OneDrive workspace was not changed.
- The first short-path build still failed in Expo Modules Core with `manifest 'build.ninja' still dirty after 100 tries` because pnpm's isolated layout retained long peer-variant native paths. A forced install did not remove stale app-level junctions and failed identically.
- `pnpm-workspace.yaml` now uses Expo's documented `nodeLinker: hoisted` fallback. After preserving the old generated dependency trees under ignored evidence storage and performing a clean frozen install, Expo autolinking resolved native modules directly under `C:\src\tourguy\node_modules` with no `.pnpm` source paths.
- The fresh arm64-only, non-parallel development build passed: `app-debug.apk`, 102,002,433 bytes, SHA-256 `9fb4bb8feaa32ce75f38a2c629af69309d5c757ea7779e36a1949dcc29fef72f`, package `com.tourguy.app`, version `0.1.0` / code 1, minimum SDK 29, target SDK 36, ABI `arm64-v8a`.
- The arm64-only release-evidence build also passed: `app-release.apk`, 50,338,665 bytes, SHA-256 `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66`. APK Signature Scheme v2 verification passed using the generated Android debug certificate. This is a test artifact, not a production-signed release.
- The release APK contains `assets/index.android.bundle` (3,018,104-byte generated bundle) plus the synthetic 4K panorama (337,080 bytes), synthetic 8K panorama (950,364 bytes), and synthetic WAV narration (668,250 bytes). The manifest and WebVTT data are bundled through application code. This establishes artifact-level self-containment only; airplane-mode behavior is not device-verified.
- Full logs are `evidence/android-build-recovery/development-build-clean-hoisted-arm64.log` and `evidence/android-build-recovery/release-evidence-build-clean-hoisted-arm64.log`. Because each build regenerates `apps/mobile/android` with `expo prebuild --clean`, the later release run removed the earlier debug output; its hash, size, and successful Gradle result remain preserved in the development log. The release APK is the current on-disk installable artifact.
- ADB still reports no attached device. Neither APK was installed or launched, and no physical Android measurement was executed.
- Normal PowerShell originally could not resolve `pnpm` because the persisted PATH contained Node/Corepack and the user npm-bin directory but that directory had no pnpm shim. Codex worked only through a process-private fallback path. Corepack was used to create pnpm/pnpx shims in the already-present user PATH directory `C:\Users\user\AppData\Roaming\npm`; no PATH entry was added, removed, or replaced. A fresh `powershell.exe -NoProfile` process using only persisted machine and user PATH resolved the project-declared pnpm 11.25.0 and completed `pnpm android:check`.
- `scripts/android-install-release-evidence.ps1` provides a pnpm-independent, hash-pinned install path. It verifies SDK/ADB/APK integrity, refuses emulators and ambiguous/multiple devices, diagnoses unauthorized devices, verifies API/ABI compatibility, installs to one selected physical serial, launches the app, captures package/launch/logcat/window/UI/screenshot evidence, and leaves all visual/manual M1 checks explicitly `NOT EXECUTED`.
- The script's no-device safety test passed: it verified the current APK and Android tools, created `evidence/android-install/20261029-115323`, refused to install because no device was visible, and exited nonzero with the required founder action.
- A second live installation attempt at 2026-10-29 11:58 local time produced `evidence/android-install/20261029-115818` and was also safely blocked before installation. `pnpm android:check` and `adb devices -l` both reported no device. Windows reported no present Android/ADB/MTP/WPD device, no unknown or failing USB device, and no relevant Android OEM/WinUSB driver-store text match. The ADB server was running and responsive, so the immediate blocker is physical USB enumeration, phone USB mode/debugging, or a device-specific driver that cannot be selected until Windows sees the phone.
- A bounded connection-recovery audit at 2026-10-29 12:09 confirmed the same root condition. `adb server-status` reported healthy LIBADBUSB/LIBADBMDNS backends with no device or offline state, so restarting the server was not justified. Windows had no phone instance or recent relevant PnP/USB arrival event. The standard Microsoft MTP driver is active, but the SDK Google USB driver and recognizable OEM Android ADB drivers are absent; no driver can be selected safely until a phone hardware ID and manufacturer are visible. ADB supports secure wireless pairing, but no known-host record or mDNS pairing/connect service exists. The final safe installer attempt reverified the APK and stopped at `evidence/android-install/20261029-120908` without installation.
- No iOS tooling is available on this Windows host. No Expo/EAS or Apple account action was taken.
- See `docs/M1_HARDWARE_GATE.md` for exact founder steps and evidence fields.

## Known limitations

- The panorama is static and synthetic; it does not demonstrate final reconstruction quality, animated historical life, navigable 3D, or premium art direction.
- Renderer viability remains provisional until physical-device testing.
- Offline playback currently means bundled local assets, not resumable downloadable packs.
- The audio/caption timeline is fixed to the English fixture and is not yet a general WebVTT parser.
- Accessibility semantics exist around the canvas, but VoiceOver/TalkBack, large text, RTL, and reduced-motion behavior require device/manual audits.
- The 8K asset is included for later benchmarking but the prototype deliberately renders the 4K tier by default.
- Android debug and release-evidence APK compilation now succeeds only in the short-path, clean-hoisted build workspace. No installation, launch, device validation, iOS native build, production signing, store packaging, crash monitoring, or field test has been completed.
- The release-evidence APK is signed with the generated debug certificate and is strictly for controlled M1 verification, not publication.
- The fixture API is not integrated into the mobile journey and is not production-ready.

## Risks and blockers

- **Critical:** no rights-cleared historical reconstruction, approved pilot site, source inventory, or named qualified reviewer.
- **Medium:** Windows native builds depend on a short workspace and clean hoisted dependency layout; stale isolated pnpm junctions reproduce the CMake/Ninja failure.
- **High:** unknown GL performance, decoded texture memory, thermal impact, lifecycle recovery, and gyro behavior on representative phones.
- **High:** accessibility and motion-sensitivity behavior is not device-verified.
- **High:** final content-production time and partner approval path are unknown.
- **Medium:** Expo/Three ecosystem upgrades may affect renderer compatibility; versions must remain locked until benchmark evidence supports change.

## Exact next milestone recommendation

Do not begin M2 implementation yet. First close the remaining **M1 hardware gate** using `docs/M1_HARDWARE_GATE.md`:

1. Connect and authorize a representative physical arm64 Android 10+ phone, install the already-built release-evidence APK identified above, and record the device/build identity before testing.
2. Run the documented 10-minute/20-lifecycle protocol on that Android phone and on one iPhone (iOS 16.4+).
3. Record scene-interactive time, sustained FPS, peak memory, thermal state, lifecycle failures, 4K versus 8K behavior, gyro usability, airplane-mode playback, VoiceOver/TalkBack, larger text, reduced motion, and RTL results.
4. Apply at most one bounded renderer optimization pass if a threshold fails.
5. Hold an architecture go/no-go review. Retain the lightweight renderer if gates pass; evaluate a native component next if they do not. Unity remains the final evidence-driven contingency.

After that gate and separate founder approval, recommended **M2** scope is one licensed, expert-reviewed pilot content pack plus a resumable download/verification state machine. It must not add AI, payments, accounts, AR, or automatic GPS matching.

The professional handoff source of truth is `docs/M1_HARDWARE_TEST_MATRIX.md`. It records the immutable internal Android candidate, Android/iOS execution rows, evidence requirements, completion criteria and founder acceptance gate. Every device row remains `NOT EXECUTED` as of this report.

