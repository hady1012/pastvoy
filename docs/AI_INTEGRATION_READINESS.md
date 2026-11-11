# AI Integration Readiness

Status: **FOUNDATION ONLY — NO LIVE AI** as of 2026-11-10.

## Implemented in M11

PastVoy has an embedded, accessible **Ask PastVoy** panel inside the existing Take Me Back experience. It performs deterministic keyword retrieval over four predefined synthetic educational entries. Answers are bundled, source-linked, uncertainty-labelled, and available without a network connection.

This is a functional offline retrieval demonstration. It is not a language model, generative AI, on-device AI, or an API-backed chatbot. The interface states `OFFLINE DEMO · NOT LIVE AI` at the point of use.

```text
AskTourGuyPanel
  -> HistoricalGuideRepository
       -> HistoricalKnowledgeRepository
       -> HistoricalSourceRetriever
       -> GuideResponseValidator
       -> GuideSourceAttribution

Future trusted server only
  -> HistoricalAiServiceAdapter
```

The current repository never invokes `HistoricalAiServiceAdapter`. That interface documents a replaceable future server boundary; it is not a client-side provider hook.

`AskTourGuyPanel` remains an internal pre-rebrand Dart symbol for compatibility and review clarity; all user-visible and accessibility copy says Ask PastVoy. Renaming internal symbols is not required for the visual rebrand.

## Current safety behavior

- Questions are trimmed, normalized, limited to 240 characters, and rejected when empty or containing unsupported control characters.
- Retrieval can only select predefined entries. User text is data, not a prompt or instruction.
- Answers can cite only allowlisted source identifiers. Current citations point to bundled engineering manifests and are explicitly marked as not historical evidence.
- Unsupported questions receive an abstention instead of a fabricated answer or citation.
- The application sends no question, location, account data, or device identifier to a network service.
- No API key, provider SDK, arbitrary URL fetch, tool execution, persistent conversation, or personal-data collection exists.
- Loading, empty, validation-error, repository-error, and offline-answer states are explicit and accessible.

## Requirements before a live service

A future live guide remains blocked until all of the following are approved and implemented outside the Flutter secret boundary:

1. Official course rubric confirms whether live inference is required.
2. A reviewed, rights-cleared historical corpus and claim-to-source mappings exist.
3. A server authenticates requests and keeps provider credentials outside the app and APK.
4. Retrieval uses allowlisted site, period, locale, review, confidence, and rights filters.
5. Structured output validation enforces citation membership, uncertainty, language, length, and prohibited-claim policy.
6. Prompt-injection evaluation covers hostile questions and untrusted retrieved text.
7. Privacy review defines minimization, consent, retention, deletion, and audit policy. Precise location and raw question logging remain off by default.
8. Rate, token, latency, abuse, and spend ceilings are enforced server-side.
9. Expert-reviewed factuality, citation, abstention, localization, bias, and historical-uncertainty evaluations pass.
10. Offline fallback, failure isolation, human accessibility testing, and physical-device qualification pass.

No provider, model, cloud deployment, commercial license, or production data flow is selected in M11.
