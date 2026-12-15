import pytest
from fastapi.testclient import TestClient

from services.api.app.auth import (
    AuthService,
    AuthSettings,
    PasswordHash,
    get_auth_service,
    hash_password,
)
from services.api.app.main import app

# Throwaway test-only secret; it is not the project owner's password.
TEST_PASSWORD = "correct horse battery staple"


class _Clock:
    def __init__(self) -> None:
        self.now = 1000.0

    def __call__(self) -> float:
        return self.now


@pytest.fixture()
def clock() -> _Clock:
    return _Clock()


@pytest.fixture()
def client(clock: _Clock):
    service = AuthService(
        AuthSettings(
            username="HadyAmasha",
            password_hash=PasswordHash.parse(hash_password(TEST_PASSWORD, iterations=1_000)),
            session_seconds=3600,
        ),
        clock=clock,
    )
    app.dependency_overrides[get_auth_service] = lambda: service
    yield TestClient(app)
    app.dependency_overrides.clear()


def _login(client: TestClient, username: str = "HadyAmasha", password: str = TEST_PASSWORD):
    return client.post("/v1/auth/login", json={"username": username, "password": password})


def test_hash_round_trip_and_format() -> None:
    encoded = hash_password("s3cret-value", iterations=1_000)
    assert encoded.startswith("pbkdf2-sha256$1000$")
    assert "s3cret-value" not in encoded
    parsed = PasswordHash.parse(encoded)
    assert parsed.matches("s3cret-value")
    assert not parsed.matches("s3cret-valuE")


def test_known_pbkdf2_vector_matches_dart_client() -> None:
    # RFC 7914 section 11 PBKDF2-HMAC-SHA256 vector, also used by the Flutter demo verifier test.
    import hashlib

    assert hashlib.pbkdf2_hmac("sha256", b"passwd", b"salt", 1, dklen=32).hex() == (
        "55ac046e56e3089fec1691c22544b605f94185216dde0465e68b9d57c20dacbc"
    )


def test_authorized_login_issues_token_and_session(client: TestClient) -> None:
    response = _login(client)
    assert response.status_code == 200
    assert response.headers["cache-control"] == "no-store"
    body = response.json()
    assert body["username"] == "HadyAmasha"
    assert body["token_type"] == "bearer"
    assert len(body["access_token"]) >= 40
    session = client.get(
        "/v1/auth/session", headers={"Authorization": f"Bearer {body['access_token']}"}
    )
    assert session.status_code == 200
    assert session.json() == {"username": "HadyAmasha"}


@pytest.mark.parametrize(
    "username,password",
    [("HadyAmasha", "wrong password"), ("someone-else", TEST_PASSWORD), ("hadyamasha", TEST_PASSWORD)],
)
def test_invalid_credentials_are_rejected_without_detail(client, username, password) -> None:
    response = _login(client, username, password)
    assert response.status_code == 401
    assert response.json() == {"detail": "invalid_credentials"}
    assert password not in response.text


def test_required_fields_are_validated(client: TestClient) -> None:
    assert client.post("/v1/auth/login", json={"username": "", "password": "x"}).status_code == 422
    assert client.post("/v1/auth/login", json={"username": "HadyAmasha"}).status_code == 422


def test_logout_revokes_token(client: TestClient) -> None:
    token = _login(client).json()["access_token"]
    headers = {"Authorization": f"Bearer {token}"}
    assert client.post("/v1/auth/logout", headers=headers).status_code == 204
    assert client.get("/v1/auth/session", headers=headers).status_code == 401


def test_session_expires(client: TestClient, clock: _Clock) -> None:
    token = _login(client).json()["access_token"]
    clock.now += 3601
    response = client.get("/v1/auth/session", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 401


def test_rate_limit_blocks_even_correct_password(client: TestClient, clock: _Clock) -> None:
    for _ in range(5):
        assert _login(client, password="nope").status_code == 401
    blocked = _login(client)
    assert blocked.status_code == 429
    assert int(blocked.headers["retry-after"]) > 0
    clock.now += 15 * 60 + 1
    assert _login(client).status_code == 200


def test_unconfigured_server_refuses_sign_in() -> None:
    service = AuthService(AuthSettings(username="HadyAmasha", password_hash=None))
    app.dependency_overrides[get_auth_service] = lambda: service
    try:
        response = _login(TestClient(app))
    finally:
        app.dependency_overrides.clear()
    assert response.status_code == 503
    assert response.json() == {"detail": "auth_not_configured"}


def test_settings_read_hash_from_environment_only() -> None:
    encoded = hash_password("another-secret", iterations=1_000)
    settings = AuthSettings.from_environment({"PASTVOY_AUTH_PASSWORD_HASH": encoded})
    assert settings.username == "HadyAmasha"
    assert settings.password_hash is not None
    assert settings.password_hash.matches("another-secret")
    assert AuthSettings.from_environment({}).password_hash is None
