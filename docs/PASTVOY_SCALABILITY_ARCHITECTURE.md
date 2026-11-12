# PastVoy Scalability and Content Architecture

Verified: 2026-11-12
Status: future architecture; no backend or CDN is claimed to exist.

## Current topology

The Flutter MVP is entirely offline. Four destination profiles are compiled in Dart. One synthetic content directory totals 3,267,467 bytes; the current private-test APK is 56,704,926 bytes. The active 4096×2048 RGBA panorama can decode to roughly 32 MiB before renderer overhead; future 8K RGBA assets can approach 128 MiB, so compressed download size is not a memory budget.

Current features requiring no backend: Home/Discover/search, local filters, details, bundled panorama/timeline, narration/captions/transcript, integrity validation, provenance display, performance tracing, and deterministic Ask PastVoy.

Future backend candidates only: catalog/version discovery, signed pack delivery, entitlements/payments, optional accounts/sync, privacy-preserving operational telemetry, support/corrections, and optional grounded AI.

## Proposed separation

```text
review/editorial system (private)
  -> immutable build pipeline
  -> signed versioned manifest + optimized pack objects
  -> object storage/CDN

mobile catalog client
  -> minimal catalog/version API
  -> resumable pack download to staging
  -> signature/hash/license/schema/dimension validation
  -> atomic activation + byte-budgeted cache
  -> fully offline runtime

optional AI client
  -> authenticated/anonymous-quota API gateway
  -> reviewed retrieval index
  -> model adapter + citation/abstention validator
  -> bounded response cache and offline fallback
```

Start as a modular monolith/control plane plus object storage; do not split services before measured ownership or scaling pressure.

## Content delivery requirements

- Immutable pack ID/version and app compatibility range.
- Publisher signature over canonical manifest plus per-object SHA-256; anti-rollback and key revocation.
- Resumable range downloads, temporary staging, verified atomic rename, retry/backoff and explicit offline state.
- Pack/entry/decompressed-byte limits before decode or extraction; no unbounded ZIP extraction.
- Device-tier panorama variants and previews; decode current only, optionally prefetch one adjacent asset, dispose old after first usable frame.
- Cache quota by bytes, LRU/last-used policy, pin/current protection, rights-expiry handling, and user-visible storage controls.
- Per-country/site/locale pack separation so users do not download a global catalog.
- Rights and attribution travel with each immutable derivative; removal/revocation does not erase required audit history.

## Hypothetical concurrency scenarios

These are test scenarios, not supported-capacity claims.

| Concurrent users | Scenario | Architecture hypothesis | Test method and acceptance draft |
| ---: | --- | --- | --- |
| 100 | Closed pilot browsing catalog; 10 simultaneous pack downloads | Single API instance plus CDN/object storage | Disposable local/staging environment; p95 catalog <500 ms, zero corrupt activations |
| 1,000 | Regional launch; 100 downloads and 20 AI requests concurrently | CDN absorbs bytes; stateless API with queue/concurrency limits | Authorized load test; p95 API <750 ms, bounded error rate, quotas enforced |
| 10,000 | Multi-country campaign; 1,000 downloads and 200 AI requests | Multi-instance API, managed queue/cache only where measured, regional CDN | Capacity model from real object size and request mix; graceful 429/backpressure |
| 100,000 | Global peak; 10,000 downloads and 2,000 AI requests | Multi-region edge delivery, regional API/data residency plan, hard AI spend circuit breakers | Architecture simulation and contracted load environment only after approval |

Never load-test a third-party model or production endpoint without written authorization. CDN egress, storage and AI costs must use measured pack sizes, cache-hit ratios and current vendor prices at procurement time.

## Observability and privacy

Track pack version, result code, byte counts, duration, cache outcome, device performance tier and coarse region only when approved. Exclude precise location, raw questions, captions, historical text and credentials. Use sampling, short retention, access controls, regional storage where required, and deletion/export linkage for account data.

AI cost model: `requests × average input tokens × input price + requests × average output tokens × output price + retrieval/hosting/egress`. Enforce per-user and global token ceilings, concurrency queues, caching where safe, model fallbacks and automatic shutoff. No dollar estimate is stable until provider/model/region and usage measurements are approved.

## Priority plan

| Priority | Change | Impact | Effort | Dependencies | Risk | Acceptance criteria | Verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P0 | Pack format/authenticity v2 design | Safe future downloads | 2–4 weeks | Security/editorial/rights decisions | Migration/lockout | Signed manifest, limits, rollback and revocation specified | Adversarial validator tests |
| P1 | Local pack manager/cache | Offline scale without backend | 3–6 weeks | Storage UX and variants | Disk/memory pressure | Resume/evict/recover atomically under quota | Integration and low-storage tests |
| P1 | Minimal catalog/control plane prototype | Discovers approved packs | 3–5 weeks | Authorized disposable local environment | Premature complexity | No auth/account; versioned read-only catalog | Local contract/load tests |
| P2 | CDN/object-storage pilot | Efficient delivery | 2–4 weeks | Rights, budget, domain, security | Egress/cost/region | One pilot pack with measured delivery and rollback | Authorized staging test |
| P3 | AI gateway | Optional guided interaction | 4–8+ weeks | Approved corpus/provider/privacy/budget | Safety/cost | Citation, abstention, quota and offline fallback gates pass | Evaluation suite and authorized load/security test |
