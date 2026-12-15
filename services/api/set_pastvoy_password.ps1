# Creates the PastVoy sign-in password hash and stores it OUTSIDE the repository.
# The password is typed into a hidden prompt; only the PBKDF2 hash is written.
#   Server hash: %USERPROFILE%\.pastvoy\auth_password_hash.txt
#   -Demo:       %USERPROFILE%\.pastvoy\demo_auth.json  (for the NOT-secure demo launch only)
param([switch]$Demo)
$repo = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$venvPy = Join-Path $repo '.venv\Scripts\python.exe'
$python = if (Test-Path $venvPy) { $venvPy } else { 'python' }
$dir = Join-Path $env:USERPROFILE '.pastvoy'
New-Item -ItemType Directory -Force $dir | Out-Null
Push-Location $repo
try {
  if ($Demo) {
    $hash = & $python services/api/hash_password.py --demo
    if ($LASTEXITCODE -ne 0 -or -not $hash) { Write-Host 'No hash created.'; exit 1 }
    $json = '{ "PASTVOY_DEMO_CREDENTIAL_HASH": "' + $hash.Trim() + '" }'
    Set-Content -Path (Join-Path $dir 'demo_auth.json') -Value $json -Encoding ascii
    Write-Host "Demo hash written to $dir\demo_auth.json (demo mode is NOT secure)."
  } else {
    $hash = & $python services/api/hash_password.py
    if ($LASTEXITCODE -ne 0 -or -not $hash) { Write-Host 'No hash created.'; exit 1 }
    Set-Content -Path (Join-Path $dir 'auth_password_hash.txt') -Value $hash.Trim() -Encoding ascii
    Write-Host "Server hash written to $dir\auth_password_hash.txt"
  }
} finally { Pop-Location }
