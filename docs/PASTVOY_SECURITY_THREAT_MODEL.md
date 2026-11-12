# PastVoy Mobile Security Threat Model

Verified: 2026-11-12
Scope: Flutter Android/iOS client and future content/AI boundaries. No external system was scanned.

References:

- [OWASP MASVS](https://mas.owasp.org/MASVS/)
- [OWASP MASTG v2 tests](https://mas.owasp.org/MASTG/tests/)
- [OWASP mobile testing methodology](https://mas.owasp.org/MASTG/0x04b-Mobile-App-Security-Testing/)

## Current security posture

- Release application code has no HTTP client, backend, login, account, token, analytics, location, deep link, WebView, remote content, or production AI.
- Android main manifest requests no dangerous permission. Debug/profile add Internet for Flutter tooling; the inspected release APK exposes only normal platform-generated state/query behavior.
- The launcher activity is exported as required for the launcher, uses `singleTop`, and has an empty task affinity. No other custom exported component exists.
- iOS requests no camera, microphone, location, tracking, contacts, or background-audio capability.
- Content manifests reject unsafe relative paths, duplicate IDs, missing required asset kinds, invalid hashes, missing rights, and unsupported schema. Every bundled asset is byte-length and SHA-256 verified before use.
- Timeline models require uncertainty, safe paths, source references, review state, and offline redistribution rights.
- Ask PastVoy normalizes length/control characters, retrieves only allowlisted fixture entries, attributes allowlisted sources, and abstains when unsupported.
- Performance logging is opt-in and forcibly disabled in release mode; fields exclude search text, coordinates, captions, credentials, and personal data.

## Assets and trust boundaries

Assets: application identity and signing continuity; source and release pipeline; historical claims/reviews; content-pack assets and licenses; future download catalog; future accounts/preferences; future AI credentials and budgets; future telemetry; user trust and device resources.

Trust boundaries:

1. App bundle ↔ platform package/signing system.
2. Flutter code ↔ bundled content and plugins.
3. Future CDN/download transport ↔ local pack staging/validation.
4. Future editorial pipeline ↔ approved immutable content catalog.
5. Future mobile client ↔ API gateway/account service.
6. Future reviewed corpus ↔ retrieval/AI model boundary.
7. Logs/observability ↔ operators and vendors.

Attackers: malicious repackager; compromised dependency or build account; hostile content-pack publisher/uploader; network attacker when downloads exist; abusive user targeting future AI/cost; insider with editorial or signing access; opportunistic device attacker; rights claimant; prompt-injected source material.

## Threat scenarios

| Scenario | Severity | Likelihood now/future | Existing control | Required mitigation |
| --- | --- | --- | --- | --- |
| Public release uses debug certificate | Critical | High if submitted now | Clearly documented private-test status | Production upload key in secret manager, Play App Signing, Apple team custody, reproducible signed release process |
| Identifier migration breaks updates or creates parallel app | High | Medium | Identifiers intentionally frozen | Compatibility decision before store record; upgrade test and ownership documentation |
| Attacker replaces future pack and recomputes SHA-256 | Critical | Future medium | Hash detects accidental/corrupt bytes only | Signed manifest with offline-trusted publisher key, key rotation/revocation, anti-rollback version policy |
| Path traversal/ZIP bomb during future download extraction | Critical | Future medium | Safe paths for current manifest; no ZIP extraction exists | Staging directory, canonical containment, entry/total byte/count/ratio limits, streaming extraction, atomic activation |
| Malicious image/audio exhausts memory/decoder | High | Future medium | Byte metadata and current decode disposal | Dimension/duration/media allowlists, decompressed-memory budget, decoder sandbox assumptions, fuzz fixtures |
| Unapproved historical claim ships | Critical | Medium | Synthetic labels, confidence/review/rights validation | Signed editorial approvals, claim-to-source mappings, separation of duties, revocation and correction workflow |
| Prompt injection in future reviewed text controls AI | High | Future high | No live AI today | Treat corpus as data, structured retrieval, tool isolation, output schema/citation validation, adversarial evaluation |
| AI key embedded in app or logs | Critical | Future medium | No key/provider SDK today | Backend-only credentials, secret manager, short-lived service auth, redaction and access audit |
| AI abuse creates uncontrolled cost/content | High | Future high | Offline bounded answers only | Authentication/anonymous quotas, rate/concurrency/token limits, spend circuit breaker, moderation and fallback |
| Android backup captures future preferences/tokens | High | Future medium | No sensitive persistent state today; backup not explicitly configured | Data classification; explicit backup/data-extraction rules; exclude secrets/download keys; secure storage |
| Exported/deep-link component is hijacked | High | Low now/future medium | Only launcher exported; no links | Explicit intent validation, verified links, allowlisted routes, no sensitive action from untrusted URI |
| WebView bridge/content compromise | High | None now/future conditional | No WebView | Avoid WebView; if introduced disable JS/file access unless required and apply MASTG controls |
| Supply-chain package compromise | High | Low/medium | Lockfile and small dependency set | Automated SCA/SBOM, pinned CI actions, provenance review, update cadence and license inventory |
| Logs disclose questions, location or claims | High | Low now/future medium | Current release tracing off and field allowlist | Central log schema, redaction tests, retention/access controls, no raw AI prompts by default |
| Reverse engineering/repackaging misrepresents content | Medium/High | Medium | Platform signing; visible provenance | Production signing, Play Integrity only if justified, server authorization for paid packs, in-app signed provenance; do not rely on obfuscation alone |

## Findings and remediation priority

| ID | Finding | Priority | Evidence | Acceptance criteria | Verification |
| --- | --- | --- | --- | --- | --- |
| SEC-01 | Release build maps to debug signing config | P0 production blocker | `android/app/build.gradle.kts` | Debug signing impossible in production flavor; keys absent from repo | `signingReport`, `apksigner`, upgrade test |
| SEC-02 | Future remote pack authenticity is not designed beyond SHA-256 | P0 before downloads | Pack validator checks hashes but no publisher signature | Signed/versioned manifest, anti-rollback and revocation design approved | Tamper/replay/path/size tests |
| SEC-03 | Android backup behavior is implicit | P1 before persistence | No explicit backup/data-extraction configuration | Documented policy and tested exclusions | MASTG static/dynamic backup checks |
| SEC-04 | No automated SBOM/CVE gate | P1 | `flutter pub outdated` found one direct major and seven locked transitive updates; no vulnerability claim made | Lockfile SBOM and recurring advisory scan with triage SLA | CI report and manual false-positive review |
| SEC-05 | Release hardening/MASVS evidence incomplete | P1 before stores | No formal signed checklist, tamper/reverse-engineering review or iOS binary | Agreed MAS testing profile and passed applicable tests | MASTG work papers on final binaries |
| SEC-06 | Future backend/AI authorization not implemented | P0 before remote AI | No backend is active | Threat model, auth/abuse/cost controls and privacy review approved | API tests and authorized load/security tests |

`flutter pub outdated` is an update inventory, not a vulnerability scan. No dependency was changed in M13 and no claim of CVE absence is made.

## Security verification plan

Use white-box MASVS/MASTG checks on both production-like and debug test variants. Scope final Android and iOS binaries, plugins, platform manifests, storage, backup, network, logs, cryptography, platform interaction, code quality, resilience and privacy. Test future APIs separately against OWASP ASVS. Intrusive testing requires written scope and disposable/authorized endpoints.
