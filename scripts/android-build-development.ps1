param(
    [string]$DeviceSerial,
    [switch]$ReleaseEvidenceBuild,
    [switch]$AllowLongSyncedPath,
    [switch]$Arm64Only
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$mobileRoot = Join-Path $repoRoot 'apps\mobile'

# Expo modules compile native C++ under node_modules. On this repository's
# original OneDrive path, CMake measured 234-235 character object directories
# and Ninja repeatedly regenerated build.ninja until it failed. A SUBST drive
# does not help because pnpm/Gradle resolve dependencies to their canonical path.
if (-not $AllowLongSyncedPath -and ($repoRoot -match '[\\/]OneDrive[\\/]' -or $repoRoot.Length -gt 80)) {
    throw @"
Native Android build blocked before prebuild: the repository is in a long or synced path:
$repoRoot

Use a short, non-synced working copy such as C:\src\tourguy, run
`pnpm install --frozen-lockfile` there so node_modules uses the short path, and
rerun this script. Use -AllowLongSyncedPath only after confirming the native
dependency paths stay below the Windows/CMake object-path limit.
"@
}
$sdkCandidates = @(
    @($env:ANDROID_HOME, $env:ANDROID_SDK_ROOT, (Join-Path $env:LOCALAPPDATA 'Android\Sdk')) |
        Where-Object { $_ -and (Test-Path -LiteralPath $_) }
)
if (-not $sdkCandidates) { throw 'Android SDK not found.' }
$sdk = (Resolve-Path -LiteralPath $sdkCandidates[0]).Path
$adb = Join-Path $sdk 'platform-tools\adb.exe'

$env:ANDROID_HOME = $sdk
$env:ANDROID_SDK_ROOT = $sdk
$env:Path = "$(Join-Path $sdk 'platform-tools');$(Join-Path $sdk 'cmdline-tools\latest\bin');$env:Path"

if ($DeviceSerial) {
    if ($DeviceSerial -match '^emulator-') { throw 'M1 requires a physical device; emulator serials are rejected.' }
    $authorized = & $adb devices | Where-Object { $_ -match "^$([regex]::Escape($DeviceSerial))\s+device$" }
    if (-not $authorized) { throw "Physical device $DeviceSerial is not connected and authorized." }
}

Push-Location $repoRoot
try {
    pnpm --filter '@tourguy/mobile' exec expo prebuild --clean --platform android --no-install
    if ($LASTEXITCODE -ne 0) { throw 'Expo prebuild failed.' }

    Push-Location (Join-Path $mobileRoot 'android')
    try {
        $gradleArguments = @('--no-daemon', '--console=plain')
        if ($Arm64Only) {
            $gradleArguments += '-PreactNativeArchitectures=arm64-v8a'
            $gradleArguments += '--no-parallel'
        }
        if ($ReleaseEvidenceBuild) {
            & .\gradlew.bat assembleRelease @gradleArguments
            $apk = Join-Path $mobileRoot 'android\app\build\outputs\apk\release\app-release.apk'
        } else {
            & .\gradlew.bat assembleDebug @gradleArguments
            $apk = Join-Path $mobileRoot 'android\app\build\outputs\apk\debug\app-debug.apk'
        }
        if ($LASTEXITCODE -ne 0) { throw 'Gradle build failed.' }
    } finally {
        Pop-Location
    }

    if (-not (Test-Path -LiteralPath $apk)) { throw "Expected APK not found: $apk" }
    $apkItem = Get-Item -LiteralPath $apk
    Write-Output "APK: $($apkItem.FullName)"
    Write-Output "APK bytes: $($apkItem.Length)"
    Write-Output "APK SHA-256: $((Get-FileHash -LiteralPath $apk -Algorithm SHA256).Hash.ToLowerInvariant())"

    if ($DeviceSerial) {
        & $adb -s $DeviceSerial install -r $apk
        if ($LASTEXITCODE -ne 0) { throw 'APK installation failed.' }
        Write-Output "Installed on physical device $DeviceSerial."
        if (-not $ReleaseEvidenceBuild) {
            & $adb -s $DeviceSerial reverse tcp:8081 tcp:8081
            Write-Output 'For the development build, run `pnpm mobile` in a second terminal before launching the app.'
        }
    } else {
        Write-Output 'No device serial supplied: build completed without installation.'
    }
} finally {
    Pop-Location
}

