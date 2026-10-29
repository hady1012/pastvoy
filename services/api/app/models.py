from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator


class LocalizedText(BaseModel):
    model_config = ConfigDict(extra="forbid")

    en: str
    he: str | None = None
    ar: str | None = None


class LandmarkSummary(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    name: LocalizedText
    summary: LocalizedText
    status: Literal["fixture", "draft", "published"]


class ExperienceSummary(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    landmark_id: str
    title: LocalizedText
    era_label: LocalizedText
    evidence_confidence: Literal["documented", "inferred", "artistic"]
    content_pack_id: str
    synthetic_fixture: bool


class CatalogResponse(BaseModel):
    items: list[LandmarkSummary]


class ExperienceListResponse(BaseModel):
    items: list[ExperienceSummary]


class HealthResponse(BaseModel):
    status: Literal["ok"] = "ok"
    service: str = "tourguy-api"


class Asset(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    kind: Literal["panorama", "fallback_image", "narration", "subtitles", "thumbnail"]
    path: str
    mediaType: str
    bytes: int = Field(gt=0, le=500_000_000)
    sha256: str = Field(pattern=r"^[a-f0-9]{64}$")
    width: int | None = None
    height: int | None = None
    locale: Literal["en", "he", "ar"] | None = None

    @field_validator("path")
    @classmethod
    def validate_safe_relative_path(cls, value: str) -> str:
        if value.startswith("/") or ".." in value or "\\" in value:
            raise ValueError("Asset path must be relative and traversal-safe")
        return value


class HistoricalSource(BaseModel):
    model_config = ConfigDict(extra="forbid")

    id: str
    title: str
    authorOrInstitution: str
    reference: str
    rightsNote: str
    retrievedAt: str


class License(BaseModel):
    model_config = ConfigDict(extra="forbid")

    owner: str
    licenseName: str
    attribution: str
    offlineRedistributionAllowed: bool
    commercialUseAllowed: bool
    expiresAt: str | None


class Review(BaseModel):
    model_config = ConfigDict(extra="forbid")

    status: Literal["fixture", "pending", "approved", "rejected"]
    reviewer: str | None
    reviewedAt: str | None


class ContentPackManifest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    schemaVersion: Literal[1]
    packId: str
    experienceId: str
    version: str
    minimumAppVersion: str
    title: dict[str, str]
    description: dict[str, str]
    evidenceConfidence: Literal["documented", "inferred", "artistic"]
    syntheticFixture: bool
    historicalClaim: str
    assets: list[Asset]
    sources: list[HistoricalSource]
    license: License
    reviewed: Review

    @model_validator(mode="after")
    def validate_integrity_policy(self) -> "ContentPackManifest":
        asset_ids = [asset.id for asset in self.assets]
        if len(asset_ids) != len(set(asset_ids)):
            raise ValueError("Asset identifiers must be unique")
        if not self.syntheticFixture and not self.sources:
            raise ValueError("Production historical packs require at least one source")
        if self.reviewed.status == "approved" and not self.reviewed.reviewer:
            raise ValueError("Approved packs require a named reviewer")
        return self

