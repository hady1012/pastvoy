from fastapi import APIRouter, Depends, Header, HTTPException, Request, Response
from pydantic import BaseModel, ConfigDict, Field

from .auth import AuthNotConfigured, AuthService, RateLimited, get_auth_service

router = APIRouter(prefix="/v1/auth", tags=["auth"])

_NO_STORE = {"Cache-Control": "no-store", "Pragma": "no-cache"}


class LoginRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    username: str = Field(min_length=1, max_length=64)
    password: str = Field(min_length=1, max_length=256)


class LoginResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    expires_in: int
    username: str


class SessionResponse(BaseModel):
    username: str


def _bearer(authorization: str | None) -> str:
    if not authorization:
        raise HTTPException(status_code=401, detail="missing_token", headers=_NO_STORE)
    scheme, _, token = authorization.partition(" ")
    if scheme.lower() != "bearer" or not token.strip():
        raise HTTPException(status_code=401, detail="invalid_token", headers=_NO_STORE)
    return token.strip()


@router.post("/login", response_model=LoginResponse)
def login(
    body: LoginRequest,
    request: Request,
    response: Response,
    service: AuthService = Depends(get_auth_service),
) -> LoginResponse:
    client = request.client.host if request.client else "unknown"
    try:
        token, expires_in = service.login(body.username, body.password, client)
    except AuthNotConfigured:
        raise HTTPException(status_code=503, detail="auth_not_configured", headers=_NO_STORE)
    except RateLimited as error:
        raise HTTPException(
            status_code=429,
            detail="too_many_attempts",
            headers={**_NO_STORE, "Retry-After": str(error.retry_after)},
        )
    if not token:
        raise HTTPException(status_code=401, detail="invalid_credentials", headers=_NO_STORE)
    response.headers.update(_NO_STORE)
    return LoginResponse(access_token=token, expires_in=expires_in, username=service.settings.username)


@router.get("/session", response_model=SessionResponse)
def session(
    response: Response,
    authorization: str | None = Header(default=None),
    service: AuthService = Depends(get_auth_service),
) -> SessionResponse:
    username = service.session_user(_bearer(authorization))
    if username is None:
        raise HTTPException(status_code=401, detail="invalid_token", headers=_NO_STORE)
    response.headers.update(_NO_STORE)
    return SessionResponse(username=username)


@router.post("/logout", status_code=204)
def logout(
    authorization: str | None = Header(default=None),
    service: AuthService = Depends(get_auth_service),
) -> Response:
    service.logout(_bearer(authorization))
    return Response(status_code=204, headers=_NO_STORE)
