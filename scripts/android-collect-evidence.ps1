param(
    [Parameter(Mandatory = $true)]
    [string]$DeviceSerial
)

$ErrorActionPreference = 'Stop'
if ($DeviceSerial -match '^emulator-') { throw 'M1 requires a physical device; emulator serials are rejected.' }

$repoRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$sdkCandidates = @(
    @($env:ANDROID_HOME, $env:ANDROID_SDK_ROOT, (Join-Path $env:LOCALAPPDATA 'Android\Sdk')) |
        Where-Object { $_ -and (Test-Path -LiteralPath $_) }
)
if (-not $sdkCandidates) { throw 'Android SDK not found.' }
$adb = Join-Path (Resolve-Path -LiteralPath $sdkCandidates[0]).Path 'platform-tools\adb.exe'
$authorized = & $adb devices | Where-Object { $_ -match "^$([regex]::Escape($DeviceSerial))\s+device$" }
if (-not $authorized) { throw "Physical device $DeviceSerial is not connected and authorized." }

$packageName = 'com.tourguy.app'
$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$evidenceRoot = Join-Path $repoRoot "evidence\android\$timestamp-$DeviceSerial"
New-Item -ItemType Directory -Path $evidenceRoot -Force | Out-Null

function AdbShell([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments) {
    & $adb -s $DeviceSerial shell @Arguments
}

$installed = AdbShell pm path $packageName
if (-not ($installed -match '^package:')) { throw "$packageName is not installed on $DeviceSerial." }

$deviceInfo = [ordered]@{
    testDateLocal = (Get-Date).ToString('o')
    serial = $DeviceSerial
    manufacturer = (AdbShell getprop ro.product.manufacturer).Trim()
    model = (AdbShell getprop ro.product.model).Trim()
    device = (AdbShell getprop ro.product.device).Trim()
    androidVersion = (AdbShell getprop ro.build.version.release).Trim()
    sdkLevel = (AdbShell getprop ro.build.version.sdk).Trim()
    buildFingerprint = (AdbShell getprop ro.build.fingerprint).Trim()
    abi = (AdbShell getprop ro.product.cpu.abi).Trim()
    appVersion = (AdbShell dumpsys package $packageName | Select-String 'versionName=' | Select-Object -First 1).ToString().Trim()
    repositoryHead = $(try { (git -C $repoRoot rev-parse HEAD 2>$null).Trim() } catch { 'UNCOMMITTED' })
}
$deviceInfo | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $evidenceRoot 'device.json') -Encoding utf8

AdbShell am force-stop $packageName | Out-Null
$startup = AdbShell am start -S -W -n "$packageName/.MainActivity"
$startup | Set-Content -LiteralPath (Join-Path $evidenceRoot 'cold-start.txt') -Encoding utf8

Write-Host 'Navigate to Take Me Back and wait until the 4K panorama is interactive.'
Read-Host 'Press Enter when ready to begin the 10-minute interaction/lifecycle test'

AdbShell dumpsys gfxinfo $packageName reset | Out-Null
$startMemory = AdbShell dumpsys meminfo -d $packageName
$startMemory | Set-Content -LiteralPath (Join-Path $evidenceRoot 'memory-start.txt') -Encoding utf8

Write-Host 'Interact with the panorama for 10 minutes. Record the in-app first-frame and FPS values in the manual results file.'
Write-Host 'During this period test touch, gyro, audio, captions, reset, 4K/8K switching, and static fallback.'
Read-Host 'Press Enter after the 10-minute test'

for ($index = 1; $index -le 20; $index += 1) {
    AdbShell input keyevent KEYCODE_HOME | Out-Null
    Start-Sleep -Milliseconds 500
    AdbShell monkey -p $packageName -c android.intent.category.LAUNCHER 1 | Out-Null
    Start-Sleep -Milliseconds 750
}

AdbShell dumpsys meminfo -d $packageName | Set-Content -LiteralPath (Join-Path $evidenceRoot 'memory-end.txt') -Encoding utf8
AdbShell dumpsys gfxinfo $packageName framestats | Set-Content -LiteralPath (Join-Path $evidenceRoot 'gfxinfo-framestats.txt') -Encoding utf8
AdbShell dumpsys thermalservice | Set-Content -LiteralPath (Join-Path $evidenceRoot 'thermal.txt') -Encoding utf8
AdbShell dumpsys battery | Set-Content -LiteralPath (Join-Path $evidenceRoot 'battery.txt') -Encoding utf8
& $adb -s $DeviceSerial logcat -d | Set-Content -LiteralPath (Join-Path $evidenceRoot 'logcat.txt') -Encoding utf8

$manualTemplate = @"
# M1 Android Manual Results

- Test date/time: $($deviceInfo.testDateLocal)
- Device: $($deviceInfo.manufacturer) $($deviceInfo.model)
- Android: $($deviceInfo.androidVersion) (API $($deviceInfo.sdkLevel))
- App/build: $($deviceInfo.appVersion); repository $($deviceInfo.repositoryHead)
- Tester:

Use PASS/FAIL/NOT EXECUTED and attach photo/video/screenshot references. Never leave an empty row as an implicit pass.

| Test | Result | Measurement/evidence | Notes |
|---|---|---|---|
| Cold startup (`TotalTime` in `cold-start.txt`) | NOT EXECUTED | | |
| Take Me Back to 4K first GL frame | NOT EXECUTED | in-app milliseconds | |
| 4K sustained FPS | NOT EXECUTED | in-app FPS samples | |
| 8K first GL frame and sustained FPS | NOT EXECUTED | in-app values | |
| Memory start/end/peak | NOT EXECUTED | `memory-*.txt`; Android Studio peak if available | |
| Thermal state after 10 minutes | NOT EXECUTED | `thermal.txt`; surface temperature observation | |
| Touch navigation and reset | NOT EXECUTED | | |
| Gyro direction, drift, enable/disable | NOT EXECUTED | | |
| 20 background/foreground cycles | NOT EXECUTED | | |
| Offline playback in airplane mode after force-stop | NOT EXECUTED | | Do manually; do not automate radio changes |
| Narration play/pause/restart | NOT EXECUTED | | |
| Captions timing and full transcript | NOT EXECUTED | | |
| Static fallback with narration/captions/sources | NOT EXECUTED | | |
| TalkBack full control traversal | NOT EXECUTED | | |
| Larger text and no clipped controls | NOT EXECUTED | | |
| Reduced-motion behavior | NOT EXECUTED | | |
| RTL layout smoke test | NOT EXECUTED | | |
| Crash, ANR, blank canvas, audio error review | NOT EXECUTED | `logcat.txt` | |

Note: `gfxinfo` can omit OpenGL-rendered canvas frames. Treat the in-app React Three Fiber sample plus Perfetto/Android GPU Inspector evidence as the primary GL measurement; do not convert incomplete `gfxinfo` output into a claimed FPS.
"@
$manualTemplate | Set-Content -LiteralPath (Join-Path $evidenceRoot 'manual-results.md') -Encoding utf8

Write-Output "Evidence directory: $evidenceRoot"
Write-Output 'Automated collection is complete. Manual rows remain NOT EXECUTED until the tester records observations and evidence.'

