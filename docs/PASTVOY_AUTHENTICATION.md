# PastVoy single-user sign-in and Settings

Status: implemented 2026-11-26. Not committed. Course demonstration scope.

## What it does

- PastVoy opens on a **Login** screen. Home and every screen reached from it
  (Explore/Discover, Site details, Take Me Back timeline + 360° viewer, Ask PastVoy,
  Settings) are only reachable with a session.
- Only one account is accepted: **HadyAmasha**. There is no registration, guest
  access or password recovery.
- **Settings** (gear icon on Home and on the experience screen): language, captions,
  narration autoplay, transcript-by-default, reduce motion, appearance
  (system/light/dark), signed-in account and **Log out**.
- Logging out removes every pushed screen and returns to Login.

## Security model — read before claiming anything is "secure"

| Mode | How the app is launched | Where the password is checked | Secure? |
|---|---|---|---|
| Server over HTTPS | `--dart-define=PASTVOY_AUTH_URL=https://…` | Sign-in server (`services/api`), PBKDF2-SHA256 hash | Yes, when the server is deployed with TLS and the hash is kept private |
| Server over local HTTP | `--dart-define=PASTVOY_AUTH_URL=http://127.0.0.1:8000` (also `localhost`, `10.0.2.2`) | Sign-in server (server-side) | Verification is server-side, but the connection is **not encrypted**. Development only. The app shows this on the Login screen |
| Demonstration | `--dart-define-from-file=%USERPROFILE%\.pastvoy\demo_auth.json` | On the device, against a hash compiled into the build | **No.** Anyone with the build can attack the hash offline. Labelled "not secure access control" on the Login screen |
| Unconfigured (default) | nothing | — | Nobody can sign in |

Plain `http://` to any other host is refused by the app.

Server side (`services/api/app/auth.py`, `auth_routes.py`):

- The password is never in the repository, the app, assets, JS bundles or
  environment variables compiled into the app. The server reads only a
  `pbkdf2-sha256$<iterations>$<salt>$<digest>` hash (310,000 iterations) from
  `PASTVOY_AUTH_PASSWORD_HASH` or the file named by `PASTVOY_AUTH_PASSWORD_HASH_FILE`.
  The helper scripts store it in `%USERPROFILE%\.pastvoy\`, outside the repo.
- Constant-time comparison; a wrong username still costs a full PBKDF2 run.
- Rate limit: 5 failures per client address and per username within 15 minutes
  → HTTP 429 with `Retry-After`.
- Sessions: 256-bit random bearer tokens, 8-hour expiry, only a SHA-256 digest is
  held (in memory). `POST /v1/auth/logout` revokes. `Cache-Control: no-store`.
- Nothing logs usernames, passwords or tokens; the start script disables uvicorn
  access logs.
- CORS is off unless `PASTVOY_CORS_ORIGINS` (exact origins) or `PASTVOY_DEV_CORS=1`
  (localhost/127.0.0.1 any port, for `flutter run -d chrome`) is set.

App side:

- The session token is kept **in memory only**; closing the app signs out.
  PastVoy has no secure-storage plugin, and writing a bearer token to
  shared_preferences would leave it readable on disk. Persisting sessions across
  restarts needs `flutter_secure_storage` (Keychain / Android Keystore; on web,
  prefer an HttpOnly cookie) — not added without approval.
- Server sessions are in memory too, so restarting the server signs everyone out.

Not provided (would need separate approval): a hosted HTTPS deployment, TLS
certificates, persistent session store, account lockout notifications, MFA.

## One-time setup (project owner)

1. VS Code → Terminal → Run Task → **PastVoy: set sign-in password (hash stored outside repo)**.
   Type the password twice in the hidden prompt. This writes
   `%USERPROFILE%\.pastvoy\auth_password_hash.txt` (hash only).
2. Optional, demo build without the server: run
   `services\api\set_pastvoy_password.ps1 -Demo` → `%USERPROFILE%\.pastvoy\demo_auth.json`.

## Files

- Server: `services/api/app/auth.py`, `services/api/app/auth_routes.py`,
  `services/api/app/main.py` (router + optional CORS), `services/api/hash_password.py`,
  `services/api/set_pastvoy_password.ps1`, `services/api/start_pastvoy_auth_server.ps1`,
  `services/api/tests/test_auth.py`.
- App: `lib/core/auth/*` (service, controller, PBKDF2, HTTP transport for io/web),
  `lib/core/settings/app_settings.dart`, `lib/features/auth/presentation/login_screen.dart`,
  `lib/features/settings/presentation/settings_screen.dart`, `lib/app/tourguy_app.dart`
  (auth gate, theme mode, reduced motion), `lib/main.dart`.
- Tests: `test/login_flow_test.dart`, `test/settings_test.dart`,
  `test/auth_service_test.dart`, `test/support/test_auth.dart`.

## Inactivity auto-lock (added 2026-11-27)

- After sign-in, PastVoy locks after **10 s** without interaction (Settings → Security → Auto-lock: 10 s, 30 s, 1 min, 5 min; persisted).
- Activity = any pointer down/move, mouse wheel/trackpad, scroll, hardware key, and typing in the Discover search and Ask PastVoy fields (soft-keyboard typing produces no pointer events, so those fields report it explicitly).
- A countdown appears for the last 3 s. On timeout an opaque black screen ("PastVoy Locked", lock icon, Unlock) covers the app; the screens behind are kept mounted but offstage (not painted, not hit-testable, no semantics, no focus, tickers paused). System/browser Back is ignored while locked.
- Narration is paused on lock and is **not** resumed on unlock.
- Unlock asks for the password and verifies it with the same sign-in service (server-side in server mode); the previous screen and its state are restored and the timer restarts. "Log out" is available on the lock screen.
- Background: on hidden/paused the timer is cancelled and the time is taken from a monotonic Stopwatch; on resume the app locks if the timeout has elapsed. Flutter Web reports tab visibility as hidden/resumed.
- One timer at a time (inactivity timer, then 1-s countdown steps); all timers are cancelled on stop, sign-out and dispose.
- Limits: the lock is a privacy screen, not the security boundary — protection of data still depends on server-side sign-in and session expiry. The OS app-switcher thumbnail can still show the last screen (no FLAG_SECURE / iOS snapshot blur added). Hardware keys are detected via HardwareKeyboard; IME typing only in the two text fields listed above.
