# PastVoy AI Production Architecture

Status: future architecture only. No provider, key, network call, production model, or live-AI claim is present.

## Trust boundary

The existing Ask PastVoy experience is deterministic bundled content and must remain labelled **OFFLINE DEMO · NOT LIVE AI**. A future service must be backend-mediated; the mobile client must never hold provider keys, decide paid allowance, or treat model output as a historical source.

## Proposed request path

1. Client sends authenticated account/guest token, site/period, locale, question, and idempotency key over TLS.
2. Edge/API applies schema limits, abuse/rate controls, entitlement reservation, and privacy filtering.
3. Retrieval uses only approved, versioned claim/source records for the selected site and period.
4. The model receives bounded retrieved context plus rules requiring citations, uncertainty, and abstention.
5. A verifier checks citation IDs, entitlement reservation, content-safety result, and response limits before delivery.
6. Accounting finalizes once; retriable/failed requests release or refund the reservation atomically.
7. Minimal audit events store pseudonymous account/request IDs, policy/model/corpus versions, token/cost totals, disposition, and citation IDs—not unnecessary question text.

## Safety and quality controls

- Allow only approved claim IDs; never let generated prose upgrade a preliminary or disputed claim.
- Visibly distinguish source-backed statements, interpretation, and uncertainty.
- Abstain when retrieval is missing, conflicting, out of period, or out of scope.
- Red-team prompt injection, source spoofing, multilingual bypasses, harmful requests, and excessive cost paths.
- Version corpus, prompt, model, safety policy, evaluation set, and content-pack release independently.
- Maintain kill switches, per-account/day spend caps, provider timeout/fallback, and a deterministic offline fallback.
- Do not generate “authentic” reconstruction imagery without the rights and expert-review gates.

## Production gate

Requires privacy/legal approval, a reviewed corpus, representative multilingual evaluations, citation/abstention targets, abuse controls, provider data-retention review, incident/rollback procedures, cost caps, server-authoritative entitlements, and physical-device UX testing. Until then, production AI is **NO-GO**.
