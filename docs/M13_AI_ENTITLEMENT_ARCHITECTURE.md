# M13 AI Entitlement Architecture

Status: design only; server-authoritative accounting is not implemented.

## Core records

- `principal`: registered account or privacy-preserving guest identity, status, deletion marker.
- `store_transaction`: provider, original transaction ID, product, signed payload digest, state, effective/expiry timestamps.
- `entitlement`: product/plan, source transaction, start/end, renewal/grace/revocation state.
- `allowance_bucket`: type, period start/end, granted, reserved, consumed, refunded, version.
- `ai_request`: principal, idempotency key, request hash, reservation, state, cost totals, timestamps.
- `audit_event`: pseudonymous actor/request, event type, policy/model/corpus versions, result; short retention.

Do not store precise location, contacts, credentials, or raw prompts merely for accounting. Question retention must be separately justified and consented.

## Atomic consumption protocol

1. Authenticate principal and validate request/idempotency key.
2. In one transaction, load the active entitlement/bucket with a row lock or compare-and-swap version.
3. If the idempotency key exists, return its existing result/status without a second charge.
4. Reserve one unit only if `granted - consumed - reserved > 0`; enforce per-user/device/IP risk limits.
5. Run the AI request outside the database transaction with bounded timeout/cost.
6. Atomically convert reservation to consumed on an eligible response. Release/refund on provider failure, cancellation before inference, or policy-defined failure.
7. Unknown outcomes reconcile asynchronously using the same idempotency key; never guess and charge again.

## Identity and synchronization

Guests receive a server-issued random identity recoverable only under an approved mechanism; device-local IDs alone cannot support purchases across devices. Registered accounts synchronize entitlements server-side. Account merge must be explicit, auditable, and collision-safe. Account deletion revokes tokens, detaches/deletes personal records under retention obligations, and does not erase store records that law requires retaining.

## Subscription and reset rules

- Store verification is authoritative for purchase state; webhook/server notifications are idempotent inputs, not unquestioned truth.
- Monthly buckets use entitlement billing periods, not client clocks. Renewal creates a new bucket; unused allowance does not roll over unless the product promises it.
- Expiration stops new premium reservations but never disables free offline content.
- Refund/revocation updates future access and triggers risk review; never silently rewrite already delivered content.
- Offline clients show last-known state as stale and cannot consume online AI until the server confirms a reservation.

## Abuse, privacy, and operations

Use velocity/rate limits, device/account risk signals, replay protection, signed tokens, spending caps, provider budget alarms, and manual support tools with least privilege. Encrypt transport and protected records; rotate secrets; keep store/provider keys server-side. Audit access, entitlement mutations, refunds, and deletions. Define reconciliation, incident, chargeback, and webhook-replay runbooks.

## Failure tests required

Concurrent final unit, duplicate tap, client retry, timeout after provider success, webhook replay/out-of-order delivery, renewal/grace/expiry, refund, account merge/deletion, offline request, store outage, AI outage, rate limit, malformed receipt, and clock skew. No paid launch until these pass in both store sandboxes and production-like backend tests.
