# M13 Freemium Product Specification

Status: product hypothesis only. No billing, account, entitlement, live AI, or purchasing UI is active.

## Plans under evaluation

| Capability | Free | PastVoy Plus (proposed USD 9.99/month) |
| --- | --- | --- |
| Historical browsing, panorama, timeline | Included offline | Included offline |
| Existing narration, captions, transcript | Included offline | Included offline |
| Basic accessibility preferences | Included | Included |
| Deterministic Ask PastVoy demo | Included; clearly not live AI | Included; still not live AI |
| Future online AI questions | Proposed 10 introductory/account | Proposed 200/month |
| Spoken/multilingual AI | Not promised | Only where actually supported |
| Premium guide voices | Not promised | Only where licensed real assets exist |

All allowances and prices are hypotheses pending store rules, cost validation, and user research. Exhausting an online allowance must never block browsing, panoramas, timelines, bundled narration, captions, transcripts, provenance, or the offline deterministic guide.

## Purchase alternatives to test

- USD 2.99 / 24-hour visitor pass.
- USD 3.99 / 30-question non-recurring pack.
- Site/city pack purchase, museum-sponsored access, school license, or partner-funded guide.

Exact availability and localized store price come from Google Play/App Store, not hardcoded currency conversion. Packs/passes require store-policy and expiry/refund review before implementation.

## Ask PastVoy UX contract

- Label offline demo versus online source-grounded AI unmistakably.
- Show server-confirmed remaining questions and reset/expiry time.
- Explain what consumes allowance before submission; never charge twice for retries.
- Show an accessible plan comparison, total billing period, renewal, cancellation, restore, privacy, and limits without preselected purchases or artificial urgency.
- After exhaustion, offer upgrade/pack choices and a prominent “continue exploring free” action.
- Never imply that subscription improves historical truth or unlocks unreviewed reconstructions.

## Billing lifecycle design

Use Google Play Billing and Apple StoreKit/In-App Purchase through a separately approved Flutter adapter. The backend verifies signed store transactions, maps store product IDs to internal products, processes renewal/expiration/refund/revocation notifications idempotently, and exposes read-only entitlements to the client. Restore purchases and account association are mandatory. The client must not unlock paid AI from a local receipt flag.

## Product acceptance

Before any purchase UI: legal terms/privacy, production identity, server verification, sandbox products, restore/refund tests, account deletion, support process, price localization, accessibility, failure/offline behavior, and both-store review must pass. Current status: **NO-GO**.
