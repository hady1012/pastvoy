from fastapi import FastAPI, HTTPException, Query

from .models import (
    CatalogResponse,
    ContentPackManifest,
    ExperienceListResponse,
    ExperienceSummary,
    HealthResponse,
)
from .repository import FixtureCatalogRepository


app = FastAPI(
    title="Tourguy Catalog API",
    version="0.1.0",
    description="Read-only Phase 0/M1 catalog. Current content is a synthetic engineering fixture.",
)
repository = FixtureCatalogRepository()


@app.get("/health", response_model=HealthResponse, tags=["operations"])
def health() -> HealthResponse:
    return HealthResponse()


@app.get("/v1/landmarks", response_model=CatalogResponse, tags=["catalog"])
def list_landmarks(
    query: str | None = Query(default=None, min_length=1, max_length=100),
) -> CatalogResponse:
    return CatalogResponse(items=repository.list_landmarks(query))


@app.get(
    "/v1/landmarks/{landmark_id}/experiences",
    response_model=ExperienceListResponse,
    tags=["experiences"],
)
def list_experiences(landmark_id: str) -> ExperienceListResponse:
    landmarks = repository.list_landmarks()
    if not any(landmark.id == landmark_id for landmark in landmarks):
        raise HTTPException(status_code=404, detail="Landmark not found")
    return ExperienceListResponse(items=repository.list_experiences(landmark_id))


@app.get(
    "/v1/experiences/{experience_id}",
    response_model=ExperienceSummary,
    tags=["experiences"],
)
def get_experience(experience_id: str) -> ExperienceSummary:
    experience = repository.get_experience(experience_id)
    if experience is None:
        raise HTTPException(status_code=404, detail="Experience not found")
    return experience


@app.get(
    "/v1/content-packs/{pack_id}/manifest",
    response_model=ContentPackManifest,
    tags=["content-packs"],
)
def get_manifest(pack_id: str) -> ContentPackManifest:
    manifest = repository.get_manifest(pack_id)
    if manifest is None:
        raise HTTPException(status_code=404, detail="Content pack not found")
    return manifest

