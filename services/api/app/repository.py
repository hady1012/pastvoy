import json
from functools import lru_cache
from pathlib import Path
from typing import Any

from .models import ContentPackManifest, ExperienceSummary, LandmarkSummary


REPOSITORY_ROOT = Path(__file__).resolve().parents[3]
FIXTURE_ROOT = REPOSITORY_ROOT / "content" / "fixtures" / "synthetic-panorama-v1"


class FixtureCatalogRepository:
    """Read-only M1 repository. Replace behind this interface when persistence begins."""

    def __init__(self, fixture_root: Path = FIXTURE_ROOT) -> None:
        self.fixture_root = fixture_root

    @lru_cache(maxsize=1)
    def _catalog(self) -> dict[str, Any]:
        with (self.fixture_root / "catalog.json").open(encoding="utf-8") as handle:
            return json.load(handle)

    def list_landmarks(self, query: str | None = None) -> list[LandmarkSummary]:
        landmarks = [LandmarkSummary.model_validate(value) for value in self._catalog()["landmarks"]]
        if not query:
            return landmarks
        needle = query.casefold().strip()
        return [
            landmark
            for landmark in landmarks
            if needle in landmark.name.en.casefold() or needle in landmark.summary.en.casefold()
        ]

    def list_experiences(self, landmark_id: str) -> list[ExperienceSummary]:
        return [
            ExperienceSummary.model_validate(value)
            for value in self._catalog()["experiences"]
            if value["landmark_id"] == landmark_id
        ]

    def get_experience(self, experience_id: str) -> ExperienceSummary | None:
        for value in self._catalog()["experiences"]:
            if value["id"] == experience_id:
                return ExperienceSummary.model_validate(value)
        return None

    @lru_cache(maxsize=8)
    def get_manifest(self, pack_id: str) -> ContentPackManifest | None:
        manifest_path = self.fixture_root / "manifest.json"
        if not manifest_path.exists():
            return None
        with manifest_path.open(encoding="utf-8") as handle:
            manifest = ContentPackManifest.model_validate(json.load(handle))
        return manifest if manifest.packId == pack_id else None

