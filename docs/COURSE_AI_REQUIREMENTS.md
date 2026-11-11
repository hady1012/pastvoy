# Course AI Requirement Assessment

Status: **UNVERIFIED** as of 2026-11-10.

## Repository search result

The authorized `C:\src\tourguy` repository was searched for course, assignment, rubric, grading, intelligent-mobile, artificial-intelligence, AI-feature, and MVP requirements. The repository contains product plans and course-readiness notes, but no lecturer-issued rubric or requirement that explicitly mandates a live AI call in the Course MVP. No external course portal or private material was accessed.

This absence is not proof that the course has no AI requirement. Until the owner supplies the official rubric, PastVoy must not invent a grading rule or claim compliance with one.

## Implemented AI-related material

- The second fictional timeline panorama is an AI-generated abstract engineering fixture with explicit manifest provenance, synthetic labeling, uncertainty disclosure, integrity hash, and offline redistribution record.
- No AI model runs in the Flutter application.
- No live AI guide, chat surface, provider SDK, API key, cloud backend, prompt, or user profiling exists.
- Content-pack validation, timeline selection, local search, captions, and panorama rendering are deterministic application features, not represented as AI.

## Planned architecture

`AI_HISTORICAL_GUIDE_ARCHITECTURE.md` proposes a future server-side, provider-neutral guide that retrieves only reviewed and rights-cleared sources, validates structured responses, restricts citations to approved source IDs, exposes uncertainty, and falls back to bundled reviewed explanations. Provider secrets remain outside the app. The proposal is architecture only.

## Small safe demonstration option

If the official rubric requires an “intelligent” feature but not a generative cloud model, a later approved milestone could add offline retrieval over a small, reviewed, rights-cleared corpus. A transparent keyword/TF-IDF ranker could return a curated answer and exact source references, label itself as retrieval rather than generation, store no personal data, and fall back to a browsable FAQ. It would need focused relevance, citation, RTL, accessibility, and adversarial-query tests.

If the rubric specifically requires generative AI or a trained model, that option may not satisfy it. The requirement must be confirmed before implementation.

## Security, privacy, and historical-integrity implications

- Never embed provider credentials in Flutter or an APK.
- Treat questions and retrieved documents as untrusted data; do not allow arbitrary URL fetches, tools, prompts, or code execution.
- Send no precise location, audio, account data, or full conversation history without a defined purpose and consent.
- Enforce source allowlists, schema validation, citation membership, locale limits, rate/cost limits, and uncertainty/refusal behavior.
- AI-generated imagery or prose is not historical evidence and must never be presented as verified reality.
- Production answers require reviewed sources, claim mapping, rights approval, privacy/security review, and qualified historian acceptance.

## M11 foundation assessment

M11 adds a functional guide interaction using deterministic keyword retrieval over predefined synthetic educational answers. Following the visual rebrand it is presented as Ask PastVoy. It provides source references, uncertainty, refusal, offline operation, and clear `NOT LIVE AI` disclosure. It does not run a trained or generative model, call an AI API, or generate content.

This may demonstrate an intelligent offline interaction if the course permits transparent retrieval, but it cannot be claimed to satisfy a rubric requiring generative inference, a trained model, an external AI API, or on-device AI. Those interpretations remain **UNVERIFIED** until the official rubric is supplied.

## Decision

M11 preserves the verified offline scope and adds a safe retrieval foundation. Course demonstration readiness is **GO subject to the official AI rubric remaining unverified**; AI-specific grading compliance is **UNVERIFIED**. No live AI integration is claimed.
