"""Single-account sign-in for the PastVoy course demonstration.

Security model (see docs/PASTVOY_AUTHENTICATION.md):
- The password never appears in this repository. The server reads only a
  PBKDF2-SHA256 hash from the PASTVOY_AUTH_PASSWORD_HASH environment variable
  (or from the file named by PASTVOY_AUTH_PASSWORD_HASH_FILE).
- Credentials are compared in constant time, and a hash is always computed,
  even for an unknown username, so timing does not reveal which part was wrong.
- Repeated failures are rate limited per client address and per username.
- Sessions are opaque random bearer tokens. Only a SHA-256 digest of each
  token is kept, in memory, with an expiry. Logout revokes the token.
- Nothing here logs usernames, passwords or tokens.
- Transport security (HTTPS) is the deployment's job: run uvicorn with
  --ssl-keyfile/--ssl-certfile or behind a TLS-terminating proxy.
"""

from __future__ import annotations

import base64
import hashlib
import hmac
import os
import secrets
import threading
import time
from collections import deque
from dataclasses import dataclass, field
from pathlib import Path
from typing import Callable

HASH_SCHEME = "pbkdf2-sha256"
DEFAULT_USERNAME = "HadyAmasha"
DEFAULT_SESSION_SECONDS = 8 * 60 * 60
MAX_FAILURES = 5
FAILURE_WINDOW_SECONDS = 15 * 60
MAX_ACTIVE_SESSIONS = 32


class AuthNotConfigured(Exception):
    """Raised when no password hash has been provided to the server."""


class RateLimited(Exception):
    def __init__(self, retry_after: int) -> None:
        super().__init__("rate limited")
        self.retry_after = retry_after


def _b64decode(value: str) -> bytes:
    return base64.urlsafe_b64decode(value + "=" * (-len(value) % 4))


def _b64encode(value: bytes) -> str:
    return base64.urlsafe_b64encode(value).rstrip(b"=").decode("ascii")


@dataclass(frozen=True)
class PasswordHash:
    iterations: int
    salt: bytes
    digest: bytes

    @classmethod
    def parse(cls, encoded: str) -> "PasswordHash":
        parts = encoded.strip().split("$")
        if len(parts) != 4 or parts[0] != HASH_SCHEME:
            raise ValueError("Unsupported password hash format")
        iterations = int(parts[1])
        if iterations < 1:
            raise ValueError("Invalid iteration count")
        salt = _b64decode(parts[2])
        digest = _b64decode(parts[3])
        if len(salt) < 16 or len(digest) != 32:
            raise ValueError("Invalid salt or digest length")
        return cls(iterations=iterations, salt=salt, digest=digest)

    def encode(self) -> str:
        return "$".join(
            [HASH_SCHEME, str(self.iterations), _b64encode(self.salt), _b64encode(self.digest)]
        )

    def matches(self, password: str) -> bool:
        candidate = hashlib.pbkdf2_hmac(
            "sha256", password.encode("utf-8"), self.salt, self.iterations, dklen=32
        )
        return hmac.compare_digest(candidate, self.digest)


def hash_password(password: str, *, iterations: int = 310_000, salt: bytes | None = None) -> str:
    if iterations < 1:
        raise ValueError("iterations must be positive")
    salt = salt or secrets.token_bytes(16)
    digest = hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, iterations, dklen=32)
    return PasswordHash(iterations=iterations, salt=salt, digest=digest).encode()


@dataclass
class _Session:
    username: str
    expires_at: float


@dataclass
class AuthSettings:
    username: str
    password_hash: PasswordHash | None
    session_seconds: int = DEFAULT_SESSION_SECONDS

    @classmethod
    def from_environment(cls, environ: dict[str, str] | None = None) -> "AuthSettings":
        env = os.environ if environ is None else environ
        encoded = env.get("PASTVOY_AUTH_PASSWORD_HASH", "").strip()
        hash_file = env.get("PASTVOY_AUTH_PASSWORD_HASH_FILE", "").strip()
        if not encoded and hash_file:
            encoded = Path(hash_file).read_text(encoding="utf-8").strip()
        password_hash = PasswordHash.parse(encoded) if encoded else None
        session_seconds = int(env.get("PASTVOY_AUTH_SESSION_SECONDS", DEFAULT_SESSION_SECONDS))
        return cls(
            username=env.get("PASTVOY_AUTH_USERNAME", DEFAULT_USERNAME).strip() or DEFAULT_USERNAME,
            password_hash=password_hash,
            session_seconds=max(60, session_seconds),
        )


@dataclass
class AuthService:
    settings: AuthSettings
    clock: Callable[[], float] = time.monotonic
    _sessions: dict[str, _Session] = field(default_factory=dict)
    _failures: dict[str, deque[float]] = field(default_factory=dict)
    _lock: threading.Lock = field(default_factory=threading.Lock)

    @property
    def configured(self) -> bool:
        return self.settings.password_hash is not None

    def _prune_failures(self, key: str, now: float) -> deque[float]:
        attempts = self._failures.setdefault(key, deque())
        while attempts and now - attempts[0] >= FAILURE_WINDOW_SECONDS:
            attempts.popleft()
        return attempts

    def _check_rate_limit(self, keys: list[str], now: float) -> None:
        for key in keys:
            attempts = self._prune_failures(key, now)
            if len(attempts) >= MAX_FAILURES:
                retry_after = int(FAILURE_WINDOW_SECONDS - (now - attempts[0])) + 1
                raise RateLimited(retry_after)

    def login(self, username: str, password: str, client: str) -> tuple[str, int]:
        if self.settings.password_hash is None:
            raise AuthNotConfigured()
        now = self.clock()
        keys = [f"client:{client}", f"user:{username.casefold()}"]
        with self._lock:
            self._check_rate_limit(keys, now)

        username_ok = hmac.compare_digest(
            username.encode("utf-8"), self.settings.username.encode("utf-8")
        )
        configured = self.settings.password_hash
        # A wrong username still costs one full PBKDF2 run, against a digest that
        # cannot match, so response time does not reveal which field was wrong.
        reference = (
            configured
            if username_ok
            else PasswordHash(configured.iterations, configured.salt, b"\x00" * 32)
        )
        password_ok = reference.matches(password)

        with self._lock:
            if not (username_ok and password_ok):
                for key in keys:
                    self._prune_failures(key, now).append(now)
                return "", 0
            for key in keys:
                self._failures.pop(key, None)
            self._drop_expired(now)
            if len(self._sessions) >= MAX_ACTIVE_SESSIONS:
                oldest = min(self._sessions, key=lambda k: self._sessions[k].expires_at)
                self._sessions.pop(oldest)
            token = secrets.token_urlsafe(32)
            self._sessions[_digest(token)] = _Session(
                username=self.settings.username,
                expires_at=now + self.settings.session_seconds,
            )
            return token, self.settings.session_seconds

    def session_user(self, token: str) -> str | None:
        now = self.clock()
        with self._lock:
            session = self._sessions.get(_digest(token))
            if session is None:
                return None
            if session.expires_at <= now:
                self._sessions.pop(_digest(token), None)
                return None
            return session.username

    def logout(self, token: str) -> None:
        with self._lock:
            self._sessions.pop(_digest(token), None)

    def _drop_expired(self, now: float) -> None:
        for key in [k for k, s in self._sessions.items() if s.expires_at <= now]:
            self._sessions.pop(key, None)


def _digest(token: str) -> str:
    return hashlib.sha256(token.encode("utf-8")).hexdigest()


_service: AuthService | None = None
_service_lock = threading.Lock()


def get_auth_service() -> AuthService:
    global _service
    with _service_lock:
        if _service is None:
            _service = AuthService(AuthSettings.from_environment())
        return _service
