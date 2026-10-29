# M1 Hardware Gate: Build and Physical-Device Verification

Date prepared: 2026-10-29  
Milestone status: **OPEN — NO-GO pending physical-device evidence**

This procedure is verification work only. It does not authorize M2 or add production scope.

Use [M1_HARDWARE_TEST_MATRIX.md](M1_HARDWARE_TEST_MATRIX.md) as the authoritative checklist and completion gate. Every device row is currently `NOT EXECUTED`.

## Environment readiness recorded on 2026-10-28

| Requirement | Actual finding |
|---|---|
| Repository implementation/docs/tests | Present and re-audited |
| Node / pnpm / Python | Node 22.19.0; pnpm 11.25.0; Python 3.13.7 |
| Normal PowerShell pnpm | **Ready:** Corepack user shim verified from a fresh process using persisted PATH |
| Java | Temurin OpenJDK 21.0.9 and `javac` available; `JAVA_HOME` unset |
| Android SDK | Found at `C:\Users\user\AppData\Local\Android\Sdk` |
| SDK platforms/build tools | Android 35 and 36; build-tools 35.0.0 and 36.0.0 |
| ADB / command-line tools / emulator tooling | Installed; ADB 1.0.41 / platform-tools 37.0.1 |
| Physical Android device | **Not connected** |
| iOS local build tooling | **Unavailable on this Windows host** |
| Native APK build | **Passed in `C:\src\tourguy`; debug and release-evidence arm64 APKs produced** |

An unrelated existing Android virtual device was not launched or modified. Emulator results do not satisfy this gate.

## Windows Android workflow

Expo documents `expo run:android`/prebuild as the supported local compilation path. The repository uses the same Continuous Native Generation path but separates build, installation, and evidence collection so no emulator is selected accidentally. See [Expo local app development](https://docs.expo.dev/guides/local-app-development/).

### Normal PowerShell pnpm resolution

The Windows Node installation includes Corepack, but it initially had no pnpm shim reachable from an ordinary PowerShell session. Codex's pnpm command came from a private runtime PATH and was not evidence that the user's persisted environment was configured. The user PATH already contained `C:\Users\user\AppData\Roaming\npm`, so the smallest safe correction was:

```powershell
& 'C:\Program Files\nodejs\corepack.cmd' enable pnpm `
  --install-directory "$env:APPDATA\npm"
```

This created user-scoped pnpm/pnpx shims without changing any PATH entry, installing a different global package, upgrading dependencies, or changing the lockfile. From `C:\src\tourguy`, Corepack honors `package.json` and resolves pnpm 11.25.0. The fix was verified in a fresh `powershell.exe -NoProfile` process using only the persisted machine and user PATH.

### 1. Founder device preparation

Use a physical Android 10+ phone, ideally a representative 4 GB mid-range device.

1. Charge above 50%; record whether a case is fitted and keep ambient conditions stable.
2. Enable Developer options and USB debugging.
3. Connect by a data-capable USB cable, unlock the phone, and accept the computer's RSA debugging prompt.
4. Do not connect an emulator for this protocol.

If `adb devices -l` is empty and Windows also shows no Android, MTP/WPD, unknown, or failing USB device, the phone has not enumerated at the operating-system level. In that state:

1. Keep the phone unlocked and reconnect it with a known data-capable cable; charge-only cables cannot expose ADB.
2. Try a different direct USB port, avoiding a hub or dock.
3. On the phone, change the USB connection from charging-only to **File transfer / Android Auto (MTP)** where available.
4. Confirm Developer options and USB debugging are enabled, then revoke USB debugging authorizations and reconnect only if the RSA prompt still does not appear.
5. Rerun `adb devices -l`. If the serial appears as `unauthorized`, accept the RSA fingerprint prompt on the unlocked phone.
6. If Windows now shows an unknown/Android device but ADB remains empty, identify the phone manufacturer and install only its official Windows USB/ADB driver after explicit approval. Do not install a generic third-party driver bundle.

On the 2026-10-29 11:58 attempt, ADB was healthy but both ADB and Windows Plug-and-Play showed no phone at all; installation was therefore not attempted. Evidence is under `evidence/android-install/20261029-115818`.

### Wireless debugging fallback

The installed ADB supports secure pairing and mDNS, but the 2026-10-29 recovery audit found no already-paired host or discoverable phone service. Do not guess addresses or scan the network. On an Android 11+ phone connected to the same trusted network:

1. Open **Developer options > Wireless debugging** and enable it.
2. Select **Pair device with pairing code** and keep that screen open.
3. In PowerShell, use the exact pairing address/port and code displayed by the phone:

   ```powershell
   & "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" `
     pair PHONE_IP:PAIRING_PORT PAIRING_CODE
   ```

4. Use the exact connection address/port shown on the main Wireless debugging screen:

   ```powershell
   & "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" `
     connect PHONE_IP:CONNECTION_PORT
   & "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" devices -l
   ```

5. Run `scripts\android-install-release-evidence.ps1 -DeviceSerial EXACT_SERIAL` only after ADB reports the physical device in state `device`.

Pairing codes are temporary authorization secrets: enter them locally and do not record them in project documentation or evidence.

### 2. Repository setup and readiness

Native CMake compilation failed from the original OneDrive workspace because pnpm dependency paths produced 234-235-character object directories. A `SUBST` drive did not help because dependency paths were canonicalized. The build has since passed from `C:\src\tourguy` after a clean frozen install using the repository's hoisted pnpm layout. Continue using this short, non-synced build workspace; do not build native Android artifacts from the original OneDrive path.

The short-path repository now has a local verified source baseline. Initial baseline commit: `0f50e2345ae9d597224ddde755756910b4869bf7`. It has no remote and has not been pushed. Do not recreate the workspace from the original OneDrive folder.

Continue hardware verification in `C:\src\tourguy`. If a separate local checkout is required on the same machine, clone from the local repository into a new short, non-synced path:

```powershell
$source = 'C:\src\tourguy'
$target = 'C:\src\tourguy-device'
if (Test-Path -LiteralPath $target) { throw "Target already exists: $target" }
git clone --no-hardlinks $source $target
Set-Location -LiteralPath $target
pnpm install --frozen-lockfile
```

Ignored APK/evidence/native-build files are intentionally absent from a clone. Transfer the approved APK separately only when needed, verify its pinned SHA-256 before installation, and never commit it. The local repository is now the source of record, but the existing APK predates the baseline commit and is not claimed to have been produced from it.

From that short Tourguy working copy in PowerShell:

```powershell
pnpm install --frozen-lockfile
pnpm verify
pnpm android:check
```

`android:check` discovers the installed SDK even when `ANDROID_HOME` is unset. It must print a non-emulator physical serial. If it prints `none`, stop: no physical test has occurred.

### 3. Development build and installation

Replace `SERIAL` with the exact value printed by ADB:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass `
  -File scripts/android-build-development.ps1 `
  -DeviceSerial SERIAL `
  -Arm64Only
```

This rejects known long/synced paths, generates `apps/mobile/android` through Expo prebuild, builds `app-debug.apk`, records its path/size/SHA-256, installs only to the supplied physical serial, and sets ADB reverse for Metro. Generated native folders are ignored by Git. The `-AllowLongSyncedPath` override is diagnostic only and must not be used to label the known OneDrive build as verified.

In a second terminal:

```powershell
pnpm mobile
```

Launch Tourguy from the phone and confirm the development client connects.

### 3a. Existing release-evidence APK: pnpm-independent safe install

For the already-built self-contained evidence APK, the preferred founder command is:

```powershell
Set-Location C:\src\tourguy
powershell -NoProfile -ExecutionPolicy Bypass `
  -File scripts\android-install-release-evidence.ps1
```

This is the single founder entry point for the approved Android candidate. The script requires no pnpm command. With exactly one authorized compatible physical device visible, it verifies the pinned SHA-256, refuses emulators, installs and launches `com.tourguy.app`, writes evidence under `evidence\android-install`, and opens a dated manual checklist linked to the authoritative matrix. If multiple devices are visible, supply the exact physical serial with `-DeviceSerial SERIAL`; the script never chooses silently. If the phone is unauthorized, unlock it and accept the USB debugging RSA prompt before rerunning. If no phone is visible, it fails safely before installation.

### 4. Rebuild only if the approved candidate is invalidated

The current release-evidence APK is already compiled and verified. Do not rebuild it for the normal hardware handoff. Rebuild only if its hash no longer matches, the artifact is missing/corrupt, or an explicitly approved M1 defect fix changes source. The development build depends on Metro and cannot prove offline startup. If a rebuild is genuinely required, use:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass `
  -File scripts/android-build-development.ps1 `
  -DeviceSerial SERIAL `
  -ReleaseEvidenceBuild `
  -Arm64Only
```

The verified local evidence artifact is `apps/mobile/android/app/build/outputs/apk/release/app-release.apk`, built from source commit `59f2358ab212eaa8ba1d370c3d8088006c99040b`, 50,338,665 bytes, SHA-256 `1356f31d3d477a260081babb85c85423b0be10ad1c5ded9e29e5c1f0ab0500b8`. It is arm64-only and signed with the generated Android debug certificate for controlled testing only. Verify the hash again before installation. Do not silently substitute Expo Go or the superseded pre-baseline APK.

### 5. Evidence collection

With the intended APK installed:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass `
  -File scripts/android-collect-evidence.ps1 `
  -DeviceSerial SERIAL
```

The script creates an ignored, timestamped `evidence/android/...` directory containing:

- Device model, OS/API, build fingerprint, ABI, app version, repository identifier, and test date.
- Android cold-start `am start -S -W` output.
- Memory snapshots before/after the 10-minute run.
- `gfxinfo` frame data, thermal service, battery state, logcat, and a manual result table.
- Twenty automated home/relaunch lifecycle cycles after the manual interaction period.

Every manual row starts as `NOT EXECUTED`. The tester must replace it with `PASS` or `FAIL`, numeric measurements, methodology, and evidence references.

## Measurement protocol

### Functional and quality matrix

1. Cold start the installed app and record Android `TotalTime`.
2. Navigate guest -> manual site -> **Take Me Back**.
3. Record the in-app 4K first-frame time and at least ten FPS samples over 10 minutes of touch navigation.
4. Switch to 8K using the M1 test control; record first-frame time, FPS samples, visual corruption, and any memory warning.
5. Return to 4K; test reset, gyro direction/drift, enable/disable, narration play/pause/restart, caption timing, transcript, sources, and static fallback.
6. Complete 20 background/foreground cycles and check for a blank canvas, reset audio, crash, or unrecovered renderer.
7. Force-stop the self-contained build, enable airplane mode manually, relaunch, and repeat scene/audio/caption/source playback. Do not automate radio changes.
8. Run TalkBack through every control outside the canvas; then test larger text, reduced motion, contrast, and RTL layout.
9. Record memory start/end/peak and thermal state. Android `dumpsys meminfo` reports PSS/RSS categories; use Android Studio or Perfetto for peak evidence where available. [Android dumpsys documentation](https://developer.android.com/tools/dumpsys)

### FPS evidence limitation

Android warns that `gfxinfo`/Vitals can omit OpenGL-rendered frames. Do not claim panorama FPS from incomplete View statistics. Use the in-app React Three Fiber frame-loop sample as the direct basic measure and attach a Perfetto or Android GPU Inspector trace when possible. `gfxinfo framestats` remains supporting evidence for surrounding native UI. [Android rendering guidance](https://developer.android.com/topic/performance/issues/render)

### Provisional gates

- No crash, ANR, unrecovered blank canvas, or forced termination during 10 minutes plus 20 lifecycle cycles.
- Cached 4K scene first frame <= 2.5 seconds on the chosen mid-range device.
- Sustained panorama interaction target >= 45 FPS on the chosen mid-range device.
- 8K result recorded even if it fails; 8K is not required to become the default.
- Touch, reset, static fallback, narration, captions, sources, and airplane-mode playback work.
- TalkBack can operate all controls outside the canvas.
- Memory and thermal evidence is recorded and judged safe for the tested device; no numeric limit is invented before baseline evidence.

## iOS verification paths

No iOS build or device test can run on this Windows host.

### Path A — existing Mac, Xcode, and physical iPhone (no paid service required)

If the founder already has access to a Mac and iPhone, clone/copy this repository, install Node 22 and pnpm, run `pnpm install --frozen-lockfile`, and use:

```bash
cd apps/mobile
pnpm exec expo run:ios --device
```

Sign with an Apple Account Personal Team in Xcode. Apple documents that free personal-team provisioning expires after seven days and is limited to three devices/apps, so it is suitable for a temporary hardware gate, not distribution. [Apple developer account overview](https://developer.apple.com/help/account/basics/about-your-developer-account)

### Path B — EAS cloud physical-device build (requires explicit approval)

The repository includes an `eas.json` development profile but is not linked to an Expo project and no cloud build was started. If approved:

1. Confirm an Expo account and acceptable EAS quota/cost.
2. Confirm access to an Apple Developer Program team with credential permissions; EAS physical-device `.ipa` signing requires it.
3. Run `pnpm dlx eas-cli login`, then `pnpm dlx eas-cli build:configure` from `apps/mobile`.
4. Register the physical device with `pnpm dlx eas-cli device:create`.
5. Run `pnpm dlx eas-cli build --platform ios --profile development`.
6. Install from the EAS build page, enable Developer Mode on iOS 16+, then execute the same functional/performance/accessibility matrix.

Official references: [Expo iOS device build](https://docs.expo.dev/tutorial/eas/ios-development-build-for-devices/), [Apple credential requirements](https://docs.expo.dev/app-signing/apple-developer-program-roles-and-permissions/), and [iOS Developer Mode](https://docs.expo.dev/guides/ios-developer-mode/).

An EAS iOS Simulator build does not require a physical device signing path, but it does **not** close this milestone's physical-device gate.

## Current recommendation

**M1 NO-GO / remains open.** Java, Android SDK, ADB, dependency checks, tests, platform exports, and arm64 Android APK compilation are ready in `C:\src\tourguy`. No APK installation or physical-device protocol has completed, and no native iOS build exists. Complete the authoritative matrix, resolve critical defects, and record founder acceptance before M1 can close. Do not begin M2 without separate explicit approval.

