# PastVoy Privacy and Legal Readiness Inventory

Verified: 2026-11-12
Status: engineering inventory and review drafts only; **not legal advice or legally approved policy**.

Unknown organization fields must remain placeholders: `[LEGAL_ENTITY]`, `[REGISTERED_ADDRESS]`, `[PRIVACY_CONTACT_URL]`, `[SUPPORT_CONTACT_URL]`, `[JURISDICTION]`, `[EFFECTIVE_DATE]`.

## Current processing

| Data/process | Collection | Storage | Transmission | Purpose | Current status |
| --- | --- | --- | --- | --- | --- |
| Destination search/filter text | User enters local text | Widget memory until screen disposal | None | Local filtering | Implemented; not personal-data-intended |
| Ask PastVoy question | User enters local text | Widget memory until context/disposal | None | Match predefined offline answers | Implemented; not logged/transmitted |
| Camera orientation/timeline choice | Gesture/session state | Memory only | None | Viewer interaction | Implemented |
| Narration position/intent | Player/session state | Memory only | None | Playback and captions | Implemented |
| Performance events | Engineering IDs, durations, sizes, outcomes | Debug/profile process logs only when opt-in | ADB/dev tooling only; release disabled | Performance diagnosis | Implemented with no user text/location |
| Bundled content/provenance | Synthetic assets and metadata | Application package | None | Offline demonstration | Implemented |
| Account, email, identifier | None | None | None | Not applicable | Not implemented |
| Precise/approximate location | None | None | None | Not applicable | Not implemented |
| Analytics/advertising/tracking | None | None | None | Not applicable | Not implemented |
| Crash reporting SDK | None | None | None | Not applicable | Not implemented |

The current app has no cookie/web tracking surface because no website or WebView is active. A cookie policy is **not applicable today**; it becomes required only after a website or similar technology is selected and inventoried.

## Future feature inventory

| Feature | Candidate data | Default/minimization | Required review before implementation |
| --- | --- | --- | --- |
| Downloaded packs | Pack IDs, versions, bytes, locale, cache state | Local-only; no identity required | Storage quota, licenses, telemetry decision |
| Optional account | Email/federated subject, purchases, favorites | Guest-first; collect only for synchronized value | Lawful basis, deletion/export, security, age policy |
| Optional location | Coarse/precise coordinates | Manual site selection default; foreground and coarse where sufficient | Permission purpose, retention, safety, store disclosure |
| Analytics | Events, device/app metadata | Off or privacy-preserving minimum; no raw questions/coordinates | Vendor DPA, consent/legal basis, retention, opt-out |
| Crash monitoring | Stack traces/device metadata | Scrub paths/content/questions; short retention | SDK inventory and store disclosures |
| Online AI | Question, locale, site/period, retrieved source IDs, response metadata | No precise location/account unless needed; raw text retention off by default | DPIA-style review, provider terms, moderation, deletion, regional transfer |
| Payments | Store transaction identifiers/entitlements | Use platform billing; do not store card data | Terms, tax/accounting, receipt validation |
| Advertising/tracking | Device/ad identifiers, engagement | Not recommended for initial pilot | Consent, ATT on iOS where applicable, child/region policies |

## Draft policy outlines

### Privacy Policy draft

PastVoy by `[LEGAL_ENTITY]` should state exactly what the released version collects, why, where it is processed, recipients/processors, legal basis by region, retention, security, international transfers, user rights, age scope, changes, and `[PRIVACY_CONTACT_URL]`. The offline version should explicitly state that local search and Ask PastVoy questions remain on device. Future sections remain marked “not active” until released.

### Terms of Use draft

Define license to use the app, eligibility, acceptable use, third-party/store terms, offline pack restrictions, intellectual property, service availability, payment/refund treatment if applicable, disclaimers, limitation language subject to `[JURISDICTION]`, termination, changes, and `[SUPPORT_CONTACT_URL]`. Do not disclaim fraud, mandatory consumer rights, or negligence beyond legal review.

### Cookie Policy draft

**Not applicable to the current mobile-only/offline product.** If a website activates cookies/local storage/pixels, inventory each technology, purpose, duration, provider and consent category before publishing a policy or banner.

### Retention and deletion draft

Current in-memory questions/search/camera state end with the session and are not server-retained. Future systems need a schedule by data class, automatic deletion, backup expiry, legal holds, processor deletion, account deletion, export and verification procedures. Avoid indefinite raw prompt/location retention.

### AI transparency draft

Current Ask PastVoy is deterministic offline retrieval, not live AI. Any online model must be labelled at the interaction point, identify source grounding and limitations, cite reviewed sources, disclose uncertainty, allow abstention, offer offline fallback, explain human review, and link to data-use/retention terms.

### Historical reconstruction disclaimer draft

Separate verified evidence, expert-reviewed interpretation, artistic interpretation, synthetic fixture and AI-assisted material. Disclose uncertainty at the scene/claim level. Never state that a rendering is historical reality; provide sources, reviewer scope and correction date.

### Copyright and attribution draft

Publish only assets with documented rights holder, license, territory, duration, commercial/offline/derivative permission and required attribution. Preserve notices in downloaded packs and store/marketing media. Define takedown/correction intake at `[SUPPORT_CONTACT_URL]`.

### Support/privacy contact procedure draft

Use public HTTPS forms or addresses approved by the future legal entity. Route privacy rights, security reports, content corrections, accessibility issues and general support separately; authenticate sensitive requests; record SLAs and escalation. Do not invent an email or DPO.

## Store disclosure preparation

### Google Play Data safety

| Category | Current answer candidate | Evidence/gate |
| --- | --- | --- |
| Data collected/shared | None by current Flutter app | Reconfirm final binary and every SDK before submission |
| Location, identifiers, personal info, messages, photos, audio recordings | Not collected | Audio is bundled playback, not microphone capture |
| Security practices | In transit not applicable today; deletion not applicable without account | Answers must match final product, website and processors |
| Privacy policy | Required even for no-data app | Public globally accessible HTTPS policy URL is missing |

### Apple App Privacy

| Category | Current answer candidate | Evidence/gate |
| --- | --- | --- |
| Data used to track | None | Re-evaluate if analytics/ads/ATT appear |
| Data linked to user | None | Re-evaluate if account/purchases appear |
| Data not linked | None transmitted today | Crash/analytics SDK would change this |
| Privacy manifest | App-level assessment pending on Mac; dependencies must be inspected | Add accurate `PrivacyInfo.xcprivacy` where required |
| Privacy policy URL | Missing | Must be live before store submission |

If account creation is later offered, design in-app deletion before Apple submission and provide an equivalent server deletion path. If tracking is introduced, evaluate ATT and regional consent before integration, not after launch.
