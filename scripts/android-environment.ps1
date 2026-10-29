param(
    [switch]$RequirePhysicalDevice
)

$ErrorActionPreference = 'Stop'

function Find-AndroidSdk {
    $candidates = @(
        @(
            $env:ANDROID_HOME,
            $env:ANDROID_SDK_ROOT,
            (Join-Path $env:LOCALAPPDATA 'Android\Sdk')
        ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) }
    )

    if (-not $candidates) {
        throw 'Android SDK not found. Install Android Studio/SDK Platform 36 and rerun this script.'
    }
    return (Resolve-Path -LiteralPath $candidates[0]).Path
}

$sdk = Find-AndroidSdk
$adb = Join-Path $sdk 'platform-tools\adb.exe'
$sdkManager = Join-Path $sdk 'cmdline-tools\latest\bin\sdkmanager.bat'
$requiredPaths = @(
    $adb,
    $sdkManager,
    (Join-Path $sdk 'platforms\android-36'),
    (Join-Path $sdk 'build-tools\36.0.0')
)

$missing = $requiredPaths | Where-Object { -not (Test-Path -LiteralPath $_) }
if ($missing) {
    throw "Android SDK is incomplete. Missing:`n$($missing -join "`n")"
}

$java = Get-Command java -ErrorAction SilentlyContinue
$javac = Get-Command javac -ErrorAction SilentlyContinue
if (-not $java -or -not $javac) {
    throw 'Java and javac are required. Install a supported JDK and configure JAVA_HOME/PATH.'
}

$env:ANDROID_HOME = $sdk
$env:ANDROID_SDK_ROOT = $sdk
$env:Path = "$(Join-Path $sdk 'platform-tools');$(Join-Path $sdk 'cmdline-tools\latest\bin');$env:Path"

$deviceLines = & $adb devices -l
$physicalDevices = @(
    $deviceLines |
        Where-Object { $_ -match '\sdevice(\s|$)' -and $_ -notmatch '^emulator-' } |
        ForEach-Object { ($_ -split '\s+')[0] }
)
$unauthorized = @($deviceLines | Where-Object { $_ -match '\sunauthorized(\s|$)' })

Write-Output "Android SDK: $sdk"
Write-Output "Java: $(& java --version | Select-Object -First 1)"
Write-Output "ADB: $(& $adb version | Select-Object -First 1)"
Write-Output 'Connected physical Android devices:'
if ($physicalDevices.Count -eq 0) {
    Write-Output '  none'
} else {
    $physicalDevices | ForEach-Object { Write-Output "  $_" }
}
if ($unauthorized.Count -gt 0) {
    Write-Warning 'At least one USB device is unauthorized. Unlock it and accept the USB debugging prompt.'
}

if ($RequirePhysicalDevice -and $physicalDevices.Count -eq 0) {
    Write-Error 'No authorized physical Android device is connected. Emulator results do not close the M1 gate.'
    exit 2
}

