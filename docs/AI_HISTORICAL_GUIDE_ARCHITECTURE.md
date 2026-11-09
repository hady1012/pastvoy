# AI Historical Guide Architecture

This is a future proposal only. M6 adds no AI SDK, provider call, API key, cloud resource, or user-facing AI feature.

## Trust boundary and request flow

```text
Flutter presentation
  → HistoricalGuideRepository
  → retrieval policy / offline fallback
  → server-side AIServiceAdapter
  → structured response validator
  → citation and uncertainty assembler
  → localized, accessible response
```

The app never contains provider credentials. A future server accepts a structured question plus site/period/language identifiers, retrieves only allowlisted reviewed sources, calls a provider through an adapter, validates structured output, verifies citations against retrieved source IDs, and returns a bounded response. Offline or failed validation serves reviewed bundled explanations or a transparent unavailable state.

## Interfaces

- `HistoricalGuideRepository`: application-facing ask/cancel/offline-fallback contract.
- `HistoricalSourceRetriever`: filters by site, period, locale, rights, review status, and claim mapping.
- `AIServiceAdapter`: provider-neutral server interface with time, token, and cost limits.
- `GuideResponseValidator`: schema, language, safety, uncertainty, and prohibited-claim checks.
- `CitationAssembler`: resolves only approved source IDs; it never accepts model-invented URLs.
- `GuideAuditSink`: privacy-minimized events, policy decisions, model/config version, and citation outcome.

## Grounding and historical integrity

- Only reviewed, rights-cleared sources enter production retrieval. Artistic/AI reconstruction notes stay separate from evidence.
- Responses distinguish sourced facts, expert interpretation, disagreement, and speculation.
- Unsupported questions receive uncertainty/refusal. A model cannot promote unreviewed or AI-speculative content to verified.
- Citations map to stable repository IDs and exact claims/locators. Review qualification/date remain visible.

## Prompt-injection and data controls

- Treat retrieved documents and user text as untrusted data, never instructions. Separate policy, question, and quoted source fields.
- Allowlist tools/source collections; permit no arbitrary URL fetch, code execution, or client-supplied system prompt.
- Enforce a versioned output schema, length limits, citation membership, locale allowlist, and policy checks after generation.
- Log redacted identifiers instead of precise location or full conversations by default. Retain no audio, location, or personal questions without purpose and consent.
- Set rate, token, latency, and spend ceilings before any paid provider.

## Localization, accessibility, and gates

- Support English, Arabic, and Hebrew including RTL output and localized dates.
- Captions/transcripts accompany spoken responses; validated text remains usable without audio.
- Preserve source-language titles beside localized explanations.
- Evaluate factuality, citations, uncertainty, injection, refusal, localization, and stereotypes with expert-reviewed cases.
- Require historian/content-owner acceptance, privacy/security review, cost/load and offline tests, and human accessibility testing.
- Provider choice remains replaceable and server-side. No provider/deployment is selected or authorized in M6.
