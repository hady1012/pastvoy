# Roadmap

Ranges are planning estimates, not promises. No phase advances on documentation alone.

## Phase 0 / M1 — feasibility and trustworthy local slice (7–12 working days)

- Complete project documentation and ADR-001.
- Validate the lightweight panorama on physical iPhone and mid-range Android devices.
- Demonstrate the guest/manual/scene/transcript/sources journey using a synthetic fixture.
- Record performance, memory, thermal, lifecycle, accessibility, and offline evidence.

**Gate:** both physical-device runs complete without crash or blank canvas; touch and fallback work; no unlicensed or misleading content is present.

## Phase 1 — foundation and catalog integration (2–3 weeks)

- CI and reproducible fresh-clone setup.
- OpenAPI-generated mobile client.
- Catalog persistence and migrations when requirements stabilize.
- Content-rights matrix and selected pilot partner.

**Gate:** CI green, API/client contract tests pass, and a rights-cleared content-production plan exists.

## Phase 2 — licensed immersive vertical slice (3–5 weeks)

- Replace the synthetic fixture with one reviewed, licensed site/era pack.
- Narration, captions, credits, confidence, and source mappings.
- Download, verification, recovery, and offline playback.

**Gate:** end-to-end evidence on representative Android and iPhone hardware plus historical and licensing approval.

## Phase 3 — location, robustness, accessibility, and field test (2–4 weeks)

- Optional nearby candidate ranking and manual confirmation.
- Low-storage, weak-network, interruption, reduced-motion, RTL, and assistive-technology coverage.

**Gate:** repeatable field report and remediated critical findings.

## Phase 4 — AI guide (optional P1, 3–4 weeks)

- Reviewed corpus, citation/abstention evaluation, privacy controls, throttling, and spend caps.

## Phase 5 — closed pilot and expansion (4–8+ weeks)

- Visitor validation, operator feedback, privacy materials, quality metrics, and evidence-based expansion decision.

## Future product proposal — PastVoy Discover

**Worldwide Offline-First Travel Discovery** is a future direction only. It is not part of M1, is not authorized for implementation, and does not change any current milestone gate.

Potential capabilities, subject to evidence, licensing, partnerships, and later founder approval:

- Explore selected countries, cities, attractions, and nearby historical or tourist destinations.
- Save favorite places and suggested itineraries.
- Download selected country or regional travel packs with offline descriptions, licensed maps, supported routes, narration, subtitles, and licensed historical scenes.
- Offer **Take Me Back** only where an approved reconstruction, source record, expert review, and redistribution rights exist.
- Evaluate a source-grounded AI historical guide later, with a curated offline FAQ when live AI is unavailable.
- Show clear status for content that is downloaded and usable offline.

This proposal does not promise complete country coverage or fully offline AI. PastVoy must not scrape or redistribute unlicensed maps, images, panoramas, or 360-degree assets.

## Future product proposal — Historical Timeline

Historical Timeline remains a future product direction. M6 implements only domain/controller contracts, validation tests, and UX/AI architecture; it does not expose a user-facing selector or ship historical reconstructions.

The intended journey is:

1. Select a historical location.
2. Open its immersive 360° experience.
3. Choose a year or named historical period.
4. View the reconstruction approved for that period.
5. Switch periods while retaining viewing direction and zoom where the assets are aligned.
6. Compare how the site changed over time.
7. Play period-specific narration, captions, transcript, sources, and contextual explanations.

The catalog and offline-pack model should support multiple countries, regions, sites, locales, and periods without assuming that every site has the same chronology or asset coverage. A site or period may be unavailable when rights, sources, expert review, or technical quality are incomplete.

Every reconstruction requires traceable historical sources, claim/asset provenance, appropriate redistribution rights, explicit confidence and review status, and visible uncertainty disclosures. Artistic interpretation must be labeled at the point of use. AI-generated or AI-assisted reconstruction material must never be represented as verified historical reality; it remains an artistic hypothesis until independently sourced, reviewed, approved, and labeled.

**M6 foundation:** immutable domain models, offline validation, transition/camera contracts, iOS readiness, timeline UX, and AI-guide boundaries. No end-user timeline feature or AI integration.

**M7 prototype:** the contracts are exercised by an integrated two-period synthetic selector, controlled panorama replacement, period-specific audio state, accessibility semantics, and Android-emulator evidence. Fictional dates and imagery are explicitly labelled and carry no historical claim.

**M8 preparation:** preserves M7, records repeatable profile-emulator switching/memory/offline/lifecycle evidence, audits accessibility and iOS prerequisites, and evaluates the Pompeii Forum as a conditional historical pilot. Research identified credible historical and survey sources, but commercial visual rights and expert reconstruction approval remain unresolved; no authentic asset was generated.

**M9 instrumentation and governance:** adds opt-in, release-disabled correlated tracing for startup, validation, panorama load/decode/first paint, transitions, disposal, audio, and Flutter frame batches. Emulator traces now provide actual timing rather than screenshot-delay proxies. The Pompeii claim matrix and rights register keep disputed chronology and each asset/use class explicitly blocked pending qualified review and written clearance.

**M10 Course MVP RC:** polishes the existing offline journey, corrects 2×/RTL layout defects and stale disclosures, isolates panorama gesture rebuilds, adds an integrated course-flow test, verifies the complete emulator demonstration and network-disabled launch, and produces a hashed internal profile APK. It adds no authentic reconstruction, live AI, cloud service, or dependency.

**M11 AI guide foundation:** integrates an accessible guide panel into Take Me Back and demonstrates deterministic offline retrieval over explicitly synthetic, source-linked educational entries. The rebranded interface calls it Ask PastVoy. It adds input validation, abstention, uncertainty, allowlisted attribution, and provider-neutral contracts, but no live model, AI API, provider key, authentic claim, or cloud deployment. This foundation does not prove compliance with an unavailable course AI rubric.

**M12 physical Android qualification:** began from the verified PastVoy rebrand baseline. One authorized ADB inventory found only `emulator-5554`, so all phone installation, functional, performance, offline, audio-route, TalkBack, and stability work remains BLOCKED or NOT EXECUTED. Emulator evidence is not substituted; M12 resumes only when one authorized physical phone is connected and approved for debugging.

**M13 localization and startup foundation:** introduces device fallback and persistent selection for eight declared locales with RTL support and explicit incomplete-translation disclosure. It does not constitute a translated product. Alternate narration voices, playback-speed preferences, real multilingual content, accounts, entitlements, store billing, and production AI remain gated future work. Proposed USD 9.99/month Plus, 10 introductory questions, 200 monthly questions, USD 2.99 visitor pass, and USD 3.99 question pack are research hypotheses only.

**M14 English UI localization:** extracts all active presentation-layer English into 132 generated ARB messages, including semantics, safe errors, disclosures, plurals, placeholders, and announcements. Automated scanning prevents new hardcoded English presentation phrases. Seven declared non-English locales intentionally fall back to English for 128 messages pending professional review; historical content, captions, transcript, narration, rights, and dates remain separate.

**Next gate:** finish full English string extraction and native-language review while preserving the synthetic offline MVP; then run the full acceptance protocol on an authorized physical Android phone and Mac/iPhone. Any live AI or billing work requires the reviewed corpus, privacy/legal approval, server-authoritative entitlements, store sandbox products, citation/abstention evaluation, rate/spend ceilings, and provider procurement boundary. No authentic answer or visual production begins until claim, expert, and rights gates pass.

