# Starts the PastVoy sign-in server for LOCAL development on http://127.0.0.1:8000.
# Plain HTTP on loopback only: credentials are verified server-side, but this is not
# a production deployment (use HTTPS: uvicorn --ssl-keyfile/--ssl-certfile or a TLS proxy).
# The Android emulator reaches it through `adb reverse tcp:8000 tcp:8000`.
$repo = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$hashFile = Join-Path $env:USERPROFILE '.pastvoy\auth_password_hash.txt'
if (-not $env:PASTVOY_AUTH_PASSWORD_HASH -and -not (Test-Path $hashFile)) {
  Write-Host "No password hash found. Run services\api\set_pastvoy_password.ps1 first."
  exit 1
}
if (-not $env:PASTVOY_AUTH_PASSWORD_HASH) { $env:PASTVOY_AUTH_PASSWORD_HASH_FILE = $hashFile }
$env:PASTVOY_DEV_CORS = '1'
$venvPy = Join-Path $repo '.venv\Scripts\python.exe'
$python = if (Test-Path $venvPy) { $venvPy } else { 'python' }
Push-Location $repo
try {
  & $python -m uvicorn services.api.app.main:app --host 127.0.0.1 --port 8000 --no-access-log
} finally { Pop-Location }
