# Architecture

## PastVoy visual identity and compatibility boundary

PastVoy is the user-facing name of the existing product. The Flutter task-switcher title, Home identity, guide copy, Android label, and iOS display/name fields use PastVoy. This visual rebrand does not change application identity: Android remains `com.tourguy.flutter_mobile`, iOS remains `com.tourguy.flutterMobile`, and existing namespaces, internal symbols, trace schemas, content-pack IDs, project paths, and Expo source remain stable.

The proposed `pastvoy.com` domain is inactive and unverified. No API origin, deep link, association file, privacy/terms endpoint, support address, or network dependency is introduced. A future identifier/domain migration must follow `PASTVOY_REBRAND_PLAN.md` and pass upgrade, signing, platform-association, privacy, and physical-device gates.

## Flutter M2–M9 application track

The intended mobile direction is now `apps/flutter_mobile`. M2 uses a small, feature-oriented Flutter architecture:

```text
app/theme
  -> home presentation
  -> discover presentation
       -> local destination repository
       -> destination domain model
  -> experience presentation (honest Take Me Back preview)
```

The browsing journey is offline-first and dependency-light: Material 3, explicit `Navigator` routes, immutable local demonstration data, reusable cards/artwork, and no network, account, GPS, or backend requirement. Illustrated thumbnails are placeholders rather than unlicensed site imagery.

M3 keeps immersive behavior behind the experience feature boundary:

```text
experience presentation
  -> panorama viewer (CustomPainter + gesture controls + static fallback)
  -> narration panel
       -> playback-controller interface (fakeable in widget tests)
       -> just_audio asset player
       -> audio_session speech focus / noisy-route handling
       -> WebVTT cues derived from actual player position
       -> independent transcript
  -> bundled content-pack repository
       -> manifest/path/license validation
       -> byte-length and SHA-256 validation
       -> WebVTT parsing
```

The viewer renders a bundled equirectangular engineering fixture with horizontal wrap, touch rotation, pinch/button zoom, reset, loading, and static fallback. The pack is rejected before use when metadata, paths, byte counts, hashes, required asset kinds, or offline-redistribution rights are invalid. `crypto` performs SHA-256 verification. M4 uses `just_audio` for bundled asset playback and `audio_session` for speech-oriented audio focus, interruptions, and noisy-route handling. Playback state is isolated behind `NarrationPlaybackController`, so widget tests use a deterministic fake while emulator verification exercises the real platform player. App backgrounding pauses narration and foregrounding resumes only a previously playing session. Captions never run on an independent timer; the active WebVTT cue is selected from the player's actual position. The fixture is explicitly synthetic and is never presented as Petra, Caesarea, or a historical reconstruction.

The Expo M1 implementation and the architecture record below remain historical evidence and are not overwritten by the Flutter track.

## Historical Timeline foundation and synthetic interactive prototype

M6 introduced UI-independent, pure-Dart contracts and tests. M7 connects those contracts to the existing Take Me Back panorama using fictional, synthetic content only. The model remains site-centric and country-agnostic:

```text
HistoricalSite
  -> country / region / locality metadata
  -> HistoricalPeriod[] ordered by site-specific chronology
       -> ReconstructionExperience
            -> PanoramaAsset + orientation metadata
            -> SourceReference[] + claim/asset mappings
            -> confidence + uncertainty disclosures
            -> ReviewRecord + rights record
            -> NarrationTrack[]
                 -> CaptionTrack + transcript
  -> OfflineContentPack[] containing approved site/period variants
```

Proposed responsibilities:

- `HistoricalSite`: stable opaque ID, localized name, ISO country code, region/locality, optional coarse map position, and available-period references.
- `HistoricalPeriod`: stable ID, site ID, localized label, optional start/end year using an explicit calendar/era representation, display order, and availability/review state. Named or uncertain periods must not be forced into a false precise year.
- `PanoramaAsset`: period ID, projection, dimensions, checksum, byte length, orientation anchor, initial yaw/pitch/FOV, fallback asset, license, and attribution.
- `SourceReference`: bibliographic identity, rights/access notes, claim or asset mappings, and archival locator. A source list alone is insufficient without mappings to the reconstruction decisions it supports.
- `ReviewRecord`: `draft`, `under_review`, `approved`, `rejected`, or `superseded`; reviewer identity/qualification, review timestamp, evidence confidence, unresolved uncertainty, and approval scope.
- `NarrationTrack` and `CaptionTrack`: period/locale-specific asset references, transcript, duration, checksum, provenance, and accessibility metadata.
- `OfflineContentPack`: immutable site/version envelope containing one or more approved periods, manifests, hashes, compatibility requirements, licenses, and complete provenance. Pack verification remains mandatory before any period is selectable.

Camera state should be independent of the loaded panorama: normalized yaw, pitch, and field of view belong to the viewer session. Period assets for the same site must publish a shared orientation anchor (for example, surveyed north plus a documented yaw offset). Switching periods applies the same normalized camera state after transforming through that anchor, so the user keeps looking in the same direction. If alignment confidence is inadequate, the UI must disclose that limitation and use a reviewed default viewpoint instead of implying exact correspondence.

Memory policy should load manifest metadata and small previews first, decode only the current full panorama, optionally prefetch one adjacent compressed asset, and dispose the previous decoded texture after the replacement's first frame. The cache must use explicit byte budgets and device-tier limits; it must not retain every period panorama. Static fallback, narration, captions, transcript, sources, and uncertainty disclosures remain usable when an interactive asset cannot load.

The schema must distinguish evidence-backed reconstruction, artistic interpretation, and synthetic engineering fixtures. AI-generated or AI-assisted imagery is never a proof source and must never be labeled as verified historical reality. Publication requires independent sources, qualified review, rights approval, uncertainty disclosure, and explicit artistic labeling where applicable.

### M6 transition and offline-pack contracts

- `HistoricalYear` has explicit BCE/CE semantics and no year zero; `HistoricalDateRange` carries uncertainty text instead of hiding it in display copy.
- `HistoricalSite` owns periods and multiple reconstruction experiences. Each experience binds a panorama, review/confidence, sources, narration, captions, and rights-cleared offline assets.
- `TimelineSelectionController` is presentation-independent. It rejects invalid/unavailable periods, preserves normalized yaw/pitch/FOV, ignores stale async loads, retains current content after failure, and limits decoded memory to current plus pending content.
- Offline packs are versioned and validate safe relative paths, SHA-256 metadata, byte lengths, source references, review status, and redistribution rights. Persistent pack eviction is separate from decoded-panorama replacement.
- Confidence is an enum, not marketing prose: verified evidence, expert-reviewed interpretation, unreviewed demonstration, or AI-generated speculative.

The iOS scaffold is a generated native shell only. Its Windows status is **not built, not signed, not run**; Mac prerequisites and gates are in `IOS_READINESS_PLAN.md`. Future AI boundaries are in `AI_HISTORICAL_GUIDE_ARCHITECTURE.md`.

### M7 presentation and loading flow

```text
TakeMeBackScreen
  -> validates panorama + timeline manifests and every bundled asset hash
  -> TimelineSelectionController (camera/session state and race arbitration)
  -> BundlePanoramaTransitionLoader (one cancellable pending decode)
  -> PanoramaViewer (controlled yaw/pitch/FOV, gestures, zoom, reset, fallback)
  -> period disclosure + narration/caption state
```

The current decoded image remains visible until the pending image is ready. A successful swap publishes the new image then disposes the old image; a stale result is disposed without publication; a failure retains the old image and exposes retry. Narration is disposed/paused while switching, then either recreated with the selected period's verified local tracks or replaced by an explicit unavailable message. The M7 fixture has no authentic historical claims: the first panorama is an unreviewed synthetic grid and the second is an AI-generated abstract engineering asset labelled speculative.

### M8 qualification and authentic-pilot boundary

M8 does not add a renderer or content-production dependency. Profile-mode emulator evidence exercises the same M7 decode/disposal path. Two 30-switch batches reached a memory plateau rather than continued linear growth, while the audio player emitted a release event when moving to a period without narration. This is useful engineering evidence, not a physical-device memory or frame-pacing qualification.

The proposed first historical pilot is the Pompeii Forum, with late Samnite/Hellenistic and Augustan/early-imperial phases treated as named, uncertain ranges rather than invented exact years. The current architecture can represent those phases, but no authentic pack may be produced until each visible reconstruction decision is mapped to sources, chronology disputes are reviewed, an orientation/alignment plan is approved, and every survey, photograph, drawing, texture, narration, and derivative output has compatible rights. The available Open Heritage 3D survey is CC BY-NC-SA and therefore cannot silently become a commercial PastVoy production asset.

Pilot production should remain a separate content pipeline:

```text
authoritative source register + rights ledger
  -> reconstruction decision/uncertainty matrix
  -> qualified archaeological and architectural review
  -> aligned period scenes and orientation anchors
  -> rendered panorama/fallback/audio/captions
  -> immutable offline pack validation
  -> product acceptance on physical Android and iPhone
```

Raw survey data and working reconstruction models do not belong in the mobile repository. The app should receive optimized, reviewed, checksum-addressed derivatives only. Source facts, visual rights, derivative rights, attribution, and commercial-use permission are independent gates.

### M9 performance observation boundary

```text
main -> application_startup -> first application frame
content repository -> pack validation -> per-asset integrity spans
period request (correlation ID)
  -> compressed bundle load
  -> ui.Image decode
  -> controller publishes decoded image
  -> old ui.Image disposal
  -> post-paint first usable frame
narration widget -> audio initialization / audio cleanup
SchedulerBinding -> aggregate 60 FrameTiming records
```

The tracing layer is opt-in, profile-oriented, and always disabled in release mode. It uses process-monotonic microseconds for durations and process-scoped correlation IDs. The panorama correlation follows a request through asset load, decode, controller publication, and first paint; disposal retains the correlation of the resource being released. Frame observations retain aggregates only, avoiding an unbounded per-frame buffer.

Performance logs contain stable engineering identifiers and sizes, never user search input, coordinates, narration/caption text, credentials, or personal data. Full schema and interpretation rules are in `PERFORMANCE_INSTRUMENTATION.md`.

### M10 Course MVP presentation and camera isolation

M10 keeps the feature-oriented Material 3 structure and adds no dependency. Home, Discover, Details, and Take Me Back accept an optional already-validated pack only as a deterministic test seam; production continues to validate the bundled pack before use. Search, country/category filtering, large-text card sizing, and filter wrapping remain presentation concerns over the same immutable local repository.

`PanoramaViewer` now owns the transient camera value during an active drag or pinch. Each gesture delta repaints only the panorama surface and updates the presentation-independent `TimelineSelectionController`; the surrounding experience commits one rebuild at interaction end. Button zoom and reset also update locally, then commit. Period replacement still reads the controller's normalized yaw, pitch, and field of view, so camera preservation, rapid-switch cancellation, failed-load retention, static fallback, and resource disposal contracts are unchanged.

The Course MVP artifact is a profile-mode classroom build with performance tracing disabled by default. This is not a production signing or distribution architecture. Authentic content packs, live AI, accounts, GPS, maps, cloud services, and paid providers remain absent.

### M11 AI Historical Guide foundation

M11 adds an `ai_guide` feature boundary inside the Flutter application without adding a dependency or network path:

```text
TakeMeBackScreen -> AskTourGuyPanel
  -> HistoricalGuideRepository
       -> HistoricalKnowledgeRepository (synthetic bundled entries)
       -> HistoricalSourceRetriever (deterministic keyword matching)
       -> GuideResponseValidator (answer completeness + source allowlist)
       -> GuideSourceAttribution

Future server trust boundary only
  -> HistoricalAiServiceAdapter
```

The current repository never invokes the AI adapter. It accepts a bounded question and returns only predefined fixture answers or an abstention. Citations resolve to stable bundled-manifest identifiers; none is represented as historical evidence. User text cannot select a URL, tool, prompt, file, provider, or arbitrary content source. Questions are not persisted or transmitted.

The presentation is embedded after the active period disclosure so it inherits the current site/period context without becoming a separate generic chatbot. Empty, loading, answer, validation-error, repository-error, and unsupported states remain explicit. Directional layout, wrapping controls, semantics, and text reflow support RTL and large text. A future live service must be server-side, retrieval-grounded, schema-validated, citation-allowlisted, rate/cost bounded, privacy reviewed, and independently evaluated; provider credentials never cross into Flutter.

## M1 decision summary (historical Expo track)

The pilot uses a React Native application with a lightweight panorama renderer. Unity is a contingency for a later confirmed navigable-3D requirement, not part of the first slice. The server begins as a FastAPI modular monolith. PostgreSQL/PostGIS, object storage, and CDN delivery are introduced only with their dependent features.

## Components

```text
Mobile application
  -> local validated content pack (M1)
  -> versioned read-only Catalog API (next integration)
       -> fixture repository (now)
       -> PostgreSQL/PostGIS repository (when nearby lookup begins)
  -> immutable media pack in object storage/CDN (when licensed content exists)
```

The panorama canvas is isolated behind a small component interface. Application navigation, captions, source disclosure, accessibility, downloads, and audio remain native React Native UI.

## Modules

- `catalog`: landmarks and manual search.
- `experiences`: eras, experience metadata, confidence, and review status.
- `content_packs`: immutable manifest, asset integrity, compatibility, and offline lifecycle.
- `historical_sources`: provenance, claim mappings, rights, and reviewer decisions.
- `locations`: deferred nearby lookup using PostGIS and ephemeral coordinates.
- `ai_guide`: P1-only reviewed retrieval and response evaluation.

## Content-pack lifecycle

`not_downloaded -> downloading -> verifying -> ready`

Recoverable exits are `failed` and `outdated`. A pack becomes `ready` only after schema, total-size, per-asset size, and SHA-256 checks pass. Unknown paths, unsupported schema versions, duplicate asset IDs, or unsafe URLs are rejected.

## Security boundaries

- Provider secrets remain server-side.
- Pack downloads use HTTPS and, when required, short-lived signed URLs.
- Exact location is processed ephemerally and excluded from analytics by default.
- The client does not trust manifest paths, declared lengths, checksums, or MIME types.
- Historical documents and retrieved AI context are untrusted input and cannot override system policy.

## API

Implemented fixture-backed endpoints:

- `GET /health`
- `GET /v1/landmarks?query=`
- `GET /v1/landmarks/{landmark_id}/experiences`
- `GET /v1/experiences/{experience_id}`
- `GET /v1/content-packs/{pack_id}/manifest`

Deferred endpoints:

- `GET /v1/nearby?lat=&lon=` after privacy and field validation.
- `POST /v1/ai-guide/query` in P1 only.

OpenAPI is the server/client contract source. Generated clients must be reproducible and checked for drift in CI when mobile/API integration begins.

## Operational direction

Use structured logs without precise coordinates or raw questions. Add crash monitoring only after its privacy configuration and retention are documented. Redis, Kubernetes, microservices, and mandatory identity are explicitly out of scope.

## Academic saved destinations

The approved increment stores ordered destination identifiers via
`SharedPreferencesAsync` under `saved_destination_ids_v1`. The app owns a single
controller across Home, Discover, details, and Saved Destinations. It serializes
writes, deduplicates identifiers, commits state after successful storage, and
exposes retry after failed reads. The list resolves identifiers against the
bundled catalog and skips stale identifiers. Existing details and asset
validation remain in the offline navigation path. The increment has no account,
backend, synchronization, or external-content download dependency.

The MVP widget journey injects a controlled panorama loader and a fake narration
controller through the existing experience boundaries. Production still uses
the bundled loader and its audio plugin. Localized featured cards retain the
existing responsive column break and size naturally with wrapped content.

AI-assisted implementation. Human review is pending.
