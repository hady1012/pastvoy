# Architecture Decision Records

## ADR-001 — React Native lightweight panorama for the pilot

- **Status:** Accepted provisionally; physical-device gate pending.
- **Date:** 2026-10-28
- **Decision:** Use Expo SDK 57 / React Native 0.86 with TypeScript and an isolated Three.js panorama canvas through React Three Fiber and Expo GL.
- **Why:** Strong native application UX, accessibility, offline-service integration, lower application/memory overhead, and lower maintenance cost for a static panorama.
- **Alternatives:** React Native + Unity and Unity-first were rejected for the first slice because their 3D capability does not offset integration, lifecycle, size, and maintenance costs.
- **Consequences:** The renderer must be tested on physical iOS/Android hardware. Navigable 3D may require a later native or Unity spike.
- **Fallback:** Optimize texture/render lifecycle, then test a platform-native component, then evaluate Unity only if measured needs justify it.

## ADR-002 — Modular monolith and deferred persistence

- **Status:** Accepted.
- **Decision:** Start with FastAPI modules and fixture repositories. Add PostgreSQL/PostGIS when location/catalog persistence begins; no Redis or microservices.
- **Why:** Preserves clean boundaries without infrastructure and migration work before requirements are validated.

## ADR-003 — Immutable content packs

- **Status:** Accepted.
- **Decision:** A released pack is versioned and immutable. Assets carry byte lengths and SHA-256 hashes; clients reject incompatible or invalid packs.
- **Why:** Enables offline integrity, reproducibility, rollback, and rights-expiry handling.

## ADR-004 — English-first content with multilingual architecture

- **Status:** Accepted as a reversible default.
- **Decision:** Implement locale-aware contracts and RTL-capable UI now; release Hebrew and Arabic only after human historical and linguistic QA.

