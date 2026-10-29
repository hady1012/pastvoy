param(
    [string]$DeviceSerial,
    [string]$ApkPath,
    [string]$ExpectedSha256 = '1356f31d3d477a260081babb85c85423b0be10ad1c5ded9e29e5c1f0ab0500b8',
    [switch]$DoNotOpenChecklist
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$packageName = 'com.tourguy.app'
$candidateSourceCommit = '59f2358ab212eaa8ba1d370c3d8088006c99040b'
$minimumSdk = 29
$requiredAbi = 'arm64-v8a'
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$evidenceRoot = Join-Path $repoRoot "evidence\android-install\$timestamp"
New-Item -ItemType Directory -Path $evidenceRoot -Force | Out-Null
$reportPath = Join-Path $evidenceRoot 'installation-report.txt'

function Add-Report([string]$Message) {
    $Message | Add-Content -LiteralPath $reportPath -Encoding utf8
    Write-Output $Message
}

function Stop-WithEvidence([string]$Message) {
    Add-Report "RESULT: BLOCKED OR FAILED - $Message"
    Add-Report "Evidence directory: $evidenceRoot"
    throw $Message
}

Add-Report 'TourGuy M1 Android release-evidence installation'
Add-Report "Test date/time: $((Get-Date).ToString('o'))"
Add-Report "Repository: $repoRoot"
Add-Report "Candidate source commit: $candidateSourceCommit"
Add-Report 'This script does not mark visual, performance, offline, gyro, or accessibility checks as passed.'

if (-not $ApkPath) {
    $ApkPath = Join-Path $repoRoot 'apps\mobile\android\app\build\outputs\apk\release\app-release.apk'
}
if (-not (Test-Path -LiteralPath $ApkPath -PathType Leaf)) {
    Stop-WithEvidence "APK not found: $ApkPath"
}
$resolvedApk = (Resolve-Path -LiteralPath $ApkPath).Path
$apkItem = Get-Item -LiteralPath $resolvedApk
$actualSha256 = (Get-FileHash -LiteralPath $resolvedApk -Algorithm SHA256).Hash.ToLowerInvariant()
Add-Report "APK: $resolvedApk"
Add-Report "APK bytes: $($apkItem.Length)"
Add-Report "APK SHA-256: $actualSha256"
if ($actualSha256 -ne $ExpectedSha256.ToLowerInvariant()) {
    Stop-WithEvidence "APK hash mismatch. Expected $ExpectedSha256 but found $actualSha256."
}
Add-Report 'APK integrity: VERIFIED'

$sdkCandidates = @(
    @($env:ANDROID_HOME, $env:ANDROID_SDK_ROOT, (Join-Path $env:LOCALAPPDATA 'Android\Sdk')) |
        Where-Object { $_ -and (Test-Path -LiteralPath $_) }
)
if (-not $sdkCandidates) { Stop-WithEvidence 'Android SDK not found.' }
$sdk = (Resolve-Path -LiteralPath $sdkCandidates[0]).Path
$adb = Join-Path $sdk 'platform-tools\adb.exe'
if (-not (Test-Path -LiteralPath $adb -PathType Leaf)) {
    Stop-WithEvidence "ADB not found: $adb"
}
Add-Report "Android SDK: $sdk"
Add-Report "ADB: $adb"
(& $adb version 2>&1) | Set-Content -LiteralPath (Join-Path $evidenceRoot 'adb-version.txt') -Encoding utf8

$deviceOutput = @(& $adb devices -l 2>&1)
$deviceOutput | Set-Content -LiteralPath (Join-Path $evidenceRoot 'adb-devices.txt') -Encoding utf8
$devices = @()
foreach ($line in $deviceOutput) {
    $text = "$line".Trim()
    if (-not $text -or $text -like 'List of devices attached*' -or $text -like '*daemon*') { continue }
    if ($text -match '^(\S+)\s+(\S+)(?:\s+(.*))?$') {
        $devices += [pscustomobject]@{ serial = $Matches[1]; state = $Matches[2]; details = $Matches[3] }
    }
}

if (-not $devices) {
    Stop-WithEvidence 'No Android device detected. Connect one physical arm64 Android 10+ phone with a data-capable USB cable, unlock it, enable USB debugging, and accept the RSA prompt.'
}

if ($DeviceSerial) {
    $selected = @($devices | Where-Object { $_.serial -eq $DeviceSerial })
    if ($selected.Count -ne 1) {
        Stop-WithEvidence "Requested serial '$DeviceSerial' was not found exactly once. Review adb-devices.txt."
    }
    $device = $selected[0]
} else {
    if ($devices.Count -ne 1) {
        $serials = ($devices | ForEach-Object { "$($_.serial) [$($_.state)]" }) -join ', '
        Stop-WithEvidence "Multiple Android devices are visible ($serials). Rerun with -DeviceSerial and the exact intended physical serial."
    }
    $device = $devices[0]
}

if ($device.serial -match '^emulator-') {
    Stop-WithEvidence "Emulator serial '$($device.serial)' is refused. M1 requires a physical phone."
}
if ($device.state -eq 'unauthorized') {
    Stop-WithEvidence "Device '$($device.serial)' is unauthorized. Unlock the phone, accept the USB debugging RSA prompt, then rerun this script."
}
if ($device.state -ne 'device') {
    Stop-WithEvidence "Device '$($device.serial)' is in state '$($device.state)', not authorized/ready state 'device'."
}
$serial = $device.serial
$isEmulator = (& $adb -s $serial shell getprop ro.kernel.qemu 2>&1 | Out-String).Trim()
if ($isEmulator -eq '1') {
    Stop-WithEvidence "Device '$serial' reports ro.kernel.qemu=1 and is refused as an emulator."
}

function AdbShell([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments) {
    & $adb -s $serial shell @Arguments
}

$manufacturer = (AdbShell getprop ro.product.manufacturer | Out-String).Trim()
$model = (AdbShell getprop ro.product.model | Out-String).Trim()
$androidVersion = (AdbShell getprop ro.build.version.release | Out-String).Trim()
$sdkLevelText = (AdbShell getprop ro.build.version.sdk | Out-String).Trim()
$abiList = (AdbShell getprop ro.product.cpu.abilist | Out-String).Trim()
$fingerprint = (AdbShell getprop ro.build.fingerprint | Out-String).Trim()
$sdkLevel = 0
if (-not [int]::TryParse($sdkLevelText, [ref]$sdkLevel)) {
    Stop-WithEvidence "Could not parse Android SDK level '$sdkLevelText' from device '$serial'."
}
Add-Report "Physical device: VERIFIED - $manufacturer $model; serial $serial"
Add-Report "Android: $androidVersion (API $sdkLevel)"
Add-Report "ABI list: $abiList"
if ($sdkLevel -lt $minimumSdk) {
    Stop-WithEvidence "Android API $sdkLevel is below the APK minimum API $minimumSdk."
}
if (($abiList -split ',') -notcontains $requiredAbi) {
    Stop-WithEvidence "Device ABI list '$abiList' does not include required APK ABI '$requiredAbi'."
}
Add-Report 'Device/APK compatibility: VERIFIED'

$deviceInfo = [ordered]@{
    testDateLocal = (Get-Date).ToString('o')
    serial = $serial
    manufacturer = $manufacturer
    model = $model
    androidVersion = $androidVersion
    sdkLevel = $sdkLevel
    abiList = $abiList
    buildFingerprint = $fingerprint
    apkPath = $resolvedApk
    apkBytes = $apkItem.Length
    apkSha256 = $actualSha256
}
$deviceInfo | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $evidenceRoot 'device-and-apk.json') -Encoding utf8

& $adb -s $serial logcat -c
$installOutput = @(& $adb -s $serial install -r $resolvedApk 2>&1)
$installExit = $LASTEXITCODE
$installOutput | Set-Content -LiteralPath (Join-Path $evidenceRoot 'install.txt') -Encoding utf8
if ($installExit -ne 0 -or -not ($installOutput -match '^Success$')) {
    Stop-WithEvidence "APK installation failed. Review install.txt (ADB exit $installExit)."
}
Add-Report 'APK installation: VERIFIED'

$packagePath = (AdbShell pm path $packageName | Out-String).Trim()
if ($packagePath -notmatch '^package:') {
    Stop-WithEvidence "$packageName was not found after installation."
}
$packageDump = AdbShell dumpsys package $packageName
$packageDump | Set-Content -LiteralPath (Join-Path $evidenceRoot 'package.txt') -Encoding utf8
$versionName = ($packageDump | Select-String 'versionName=' | Select-Object -First 1).ToString().Trim()
Add-Report "Installed package: VERIFIED - $packageName; $versionName"

AdbShell am force-stop $packageName | Out-Null
$launchOutput = @(AdbShell am start -W -n "$packageName/.MainActivity" 2>&1)
$launchExit = $LASTEXITCODE
$launchOutput | Set-Content -LiteralPath (Join-Path $evidenceRoot 'launch.txt') -Encoding utf8
Start-Sleep -Seconds 4
$processId = (AdbShell pidof $packageName | Out-String).Trim()
$windowOutput = @(AdbShell dumpsys window windows | Select-String 'mCurrentFocus|mFocusedApp')
$windowOutput | Set-Content -LiteralPath (Join-Path $evidenceRoot 'window-focus.txt') -Encoding utf8

$remoteScreenshot = "/sdcard/tourguy-m1-$timestamp.png"
$remoteUi = "/sdcard/tourguy-m1-$timestamp.xml"
AdbShell screencap -p $remoteScreenshot | Out-Null
& $adb -s $serial pull $remoteScreenshot (Join-Path $evidenceRoot 'first-screen.png') | Out-Null
AdbShell uiautomator dump $remoteUi | Set-Content -LiteralPath (Join-Path $evidenceRoot 'uiautomator-command.txt') -Encoding utf8
& $adb -s $serial pull $remoteUi (Join-Path $evidenceRoot 'first-screen.xml') | Out-Null
AdbShell rm $remoteScreenshot $remoteUi | Out-Null

$logcat = @(& $adb -s $serial logcat -d -v threadtime -t 1200 2>&1)
$logcat | Set-Content -LiteralPath (Join-Path $evidenceRoot 'launch-logcat.txt') -Encoding utf8
$crashLines = @($logcat | Select-String 'FATAL EXCEPTION|ANR in com\.tourguy\.app|Process: com\.tourguy\.app.*has died')
$crashLines | Set-Content -LiteralPath (Join-Path $evidenceRoot 'crash-scan.txt') -Encoding utf8

if ($launchExit -ne 0 -or -not $processId) {
    Stop-WithEvidence "Launch did not leave $packageName running. Review launch.txt and launch-logcat.txt."
}
Add-Report "Application process after launch: VERIFIED - PID $processId"
if ($crashLines.Count -gt 0) {
    Stop-WithEvidence "Crash/ANR indicators were found after launch. Review crash-scan.txt and launch-logcat.txt."
}
Add-Report 'Immediate post-launch crash/ANR scan: VERIFIED - no matching indicator in captured log window'
Add-Report 'First screen visual correctness: NOT EXECUTED - founder must inspect first-screen.png and the physical display'
Add-Report 'Guest flow, panorama, 4K/8K, gyro, narration, captions, offline playback, lifecycle, performance, thermal, and accessibility: NOT EXECUTED'

$manualChecklistPath = Join-Path $evidenceRoot 'manual-checklist.md'
$manualChecklist = @"
# TourGuy M1 Android Manual Checklist

- Evidence directory: $evidenceRoot
- Test date/time: $((Get-Date).ToString('o'))
- Device: $manufacturer $model
- Android: $androidVersion (API $sdkLevel)
- Serial: $serial
- Package: $packageName; $versionName
- APK SHA-256: $actualSha256
- Tester:

Use only PASS, FAIL, BLOCKED, or NOT EXECUTED. A screenshot alone does not prove interaction or performance. Follow the exact rows and evidence requirements in docs/M1_HARDWARE_TEST_MATRIX.md.

| Matrix ID | Check | Status | Measurement/evidence | Notes/defect |
|---|---|---|---|---|
| A-01 | First screen visually correct | NOT EXECUTED | first-screen.png, physical display | |
| A-02 | Guest navigation | NOT EXECUTED | | |
| A-03 | Manual synthetic site selection/disclosure | NOT EXECUTED | | |
| A-04 | Take Me Back and 4K first frame | NOT EXECUTED | milliseconds | |
| A-05 | 4K touch and 10-minute FPS | NOT EXECUTED | at least ten samples | |
| A-06 | 8K first frame/FPS/recovery to 4K | NOT EXECUTED | | |
| A-07 | Touch, gyro, reset and static fallback | NOT EXECUTED | | |
| A-08 | Narration, subtitles and transcript | NOT EXECUTED | | |
| A-09 | Force-stop and airplane-mode replay | NOT EXECUTED | | Do not automate radio changes |
| A-10 | Twenty background/foreground cycles | NOT EXECUTED | | |
| A-11 | Memory and thermal behavior | NOT EXECUTED | | |
| A-12 | TalkBack traversal | NOT EXECUTED | | |
| A-13 | Text scaling, contrast and reduced motion | NOT EXECUTED | | |
| A-14 | Final crash/ANR/defect review | NOT EXECUTED | | |

After the initial visual and functional checks, run the existing collector from the repository root:

    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\android-collect-evidence.ps1 -DeviceSerial $serial
"@
$manualChecklist | Set-Content -LiteralPath $manualChecklistPath -Encoding utf8
Add-Report "Manual checklist: $manualChecklistPath"
if (-not $DoNotOpenChecklist) {
    try {
        Start-Process -FilePath 'notepad.exe' -ArgumentList ('"{0}"' -f $manualChecklistPath)
        Add-Report 'Manual checklist opened in Notepad.'
    } catch {
        Add-Report "Manual checklist saved but could not be opened automatically: $($_.Exception.Message)"
    }
}
Add-Report 'RESULT: INSTALLATION AND AUTOMATED LAUNCH CHECKS COMPLETE'
Add-Report "Evidence directory: $evidenceRoot"

