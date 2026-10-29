import hashlib

from fastapi.testclient import TestClient

from services.api.app.main import app
from services.api.app.repository import FIXTURE_ROOT


client = TestClient(app)


def test_health() -> None:
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok", "service": "tourguy-api"}


def test_catalog_is_explicitly_a_fixture() -> None:
    response = client.get("/v1/landmarks")
    assert response.status_code == 200
    item = response.json()["items"][0]
    assert item["status"] == "fixture"
    assert "Synthetic" in item["name"]["en"]


def test_catalog_search() -> None:
    assert len(client.get("/v1/landmarks", params={"query": "synthetic"}).json()["items"]) == 1
    assert client.get("/v1/landmarks", params={"query": "caesarea"}).json()["items"] == []


def test_experience_and_manifest() -> None:
    experience_response = client.get("/v1/experiences/synthetic-panorama-experience")
    assert experience_response.status_code == 200
    assert experience_response.json()["synthetic_fixture"] is True

    manifest_response = client.get("/v1/content-packs/synthetic-panorama-v1/manifest")
    assert manifest_response.status_code == 200
    manifest = manifest_response.json()
    assert manifest["syntheticFixture"] is True
    assert manifest["evidenceConfidence"] == "artistic"
    assert manifest["historicalClaim"] == "No historical claim is made."


def test_fixture_asset_lengths_and_hashes_match_manifest() -> None:
    manifest = client.get("/v1/content-packs/synthetic-panorama-v1/manifest").json()
    for asset in manifest["assets"]:
        path = FIXTURE_ROOT / asset["path"]
        content = path.read_bytes()
        assert len(content) == asset["bytes"]
        assert hashlib.sha256(content).hexdigest() == asset["sha256"]


def test_missing_resources_are_404() -> None:
    assert client.get("/v1/experiences/missing").status_code == 404
    assert client.get("/v1/content-packs/missing/manifest").status_code == 404
    assert client.get("/v1/landmarks/missing/experiences").status_code == 404

