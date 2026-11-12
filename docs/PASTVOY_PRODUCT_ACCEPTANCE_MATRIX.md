# PastVoy Product Acceptance Matrix

Verified: 2026-11-12
Source baseline: `4a707cc82e48dbffe491ba9588a32be7944a6ca7`
Scope: Flutter application only; physical Android and native iOS remain unqualified.

Statuses mean: **PASS** = implemented and supported by code plus automated or recorded emulator evidence; **FAIL** = implemented but a verified defect exists; **BLOCKED** = requires unavailable hardware, content, rights, or authorization; **NOT EXECUTED** = not tested or not implemented. Emulator evidence never satisfies a physical-device row.

## User-facing controls and flows

| Area/control | Intended behavior | Current behavior and code | Coverage/evidence | Gap | Status |
| --- | --- | --- | --- | --- | --- |
| Home wordmark | Identify PastVoy accessibly | PastVoy wordmark and semantic header in `home_screen.dart` | `widget_test.dart` title/semantics | Not localized | PASS |
| Offline information | Explain bundled/offline scope | App-bar action opens implemented bottom sheet | Code inspection; emulator rebrand evidence | No dedicated widget test | PASS |
| Hero search entry | Open Discover | `InkWell` pushes `DiscoverScreen` | `widget_test.dart` Home navigation | Material-only transition on iOS | PASS |
| View all / Discover CTA | Open Discover | Both callbacks push the same functional route | Journey tests | Duplicate entry points are intentional | PASS |
| Featured destination card | Open correct details | Card and Explore action call `onTap` | Details widget test | Nested card/action semantics need human AT review | PASS |
| Search field | Filter by name or location | In-memory case-insensitive substring search | Search and empty-result widget tests | No accent folding, tokenization, Hebrew/Arabic normalization, or historical aliases | PASS |
| Clear search | Clear query | Suffix action clears controller and rebuilds | Covered indirectly | No focused semantics test | PASS |
| Category chips | Filter local records | All and three implemented categories | Code inspection; RTL/reflow test covers layout | No focused filter-result assertions | PASS |
| Country selector | Filter exact country string | Implemented dropdown over local dataset | RTL/reflow coverage | Country names are hardcoded English | PASS |
| Empty-state reset | Clear query/category/country | Implemented `Reset filters` callback | Empty-result widget test | None found | PASS |
| Details navigation/back | Show profile and return | Material route and platform AppBar back behavior | Journey tests | iOS gesture/back behavior not built or observed | PASS on emulator; iOS BLOCKED |
| Take Me Back CTA | Open validated experience | Pushes `TakeMeBackScreen` | Journey and M10 emulator evidence | Authentic site content unavailable | PASS for synthetic fixture |
| Pack loading | Block content until validation | Visible loading state around manifest/hash validation | Content-pack tests | Loading announcement lacks a focused semantics assertion | PASS |
| Pack failure/retry | Reject invalid pack and retry safely | Failure card; no unvalidated content shown; retry callback | Repository failure paths and code inspection | No targeted widget injection for top-level pack failure | PASS by code; test gap |
| Timeline period choice | Switch fictional panorama | Implemented choice chips with selected/loading semantics | Timeline UI/controller tests | Period labels force English in presentation | PASS |
| Rapid switching | Latest request wins | Generation/cancellation logic retains latest request | Controller and widget tests | Physical stress test blocked | PASS automated |
| Failed transition | Retain prior panorama and retry | Previous decoded image/camera retained | Focused controller/widget tests | Physical memory-pressure behavior unknown | PASS automated |
| Panorama drag | Rotate horizontal/vertical view | Scale gesture updates yaw/pitch | Timeline widget gesture plus emulator evidence | No physical touch qualification | PASS automated/emulator |
| Pinch zoom | Adjust FOV | Scale gesture clamps FOV 25–75 degrees | Camera-preservation tests; emulator observation | No dedicated physical pinch result | PASS automated/emulator |
| Zoom buttons | Accessible non-gesture zoom | Implemented enabled controls with tooltips | M10 emulator evidence | Focused widget assertions absent | PASS emulator |
| Reset view | Restore initial camera | Implemented reset callback | M10 emulator evidence | Focused widget assertion absent | PASS emulator |
| Static fallback | Preserve usable non-motion image | Implemented toggle; disables motion controls | Widget and emulator evidence | Reduce Motion preference is not consulted | PASS |
| Narration play/pause/resume | Control bundled audio | Controller-backed real player and deterministic test seam | Narration widget tests and emulator audio evidence | Physical routes/interruption unqualified | PASS automated/emulator |
| Seek/skip | Seek by slider or ±5 seconds | Implemented and caption position follows player | Narration tests | Physical precision not measured | PASS automated |
| Captions | Show cue synchronized to playback | WebVTT cue selected from player position | Parser and narration tests | One English track only | PASS |
| Transcript | Toggle selectable full transcript | Implemented independently of audio failure | Journey and narration tests | Localization/content navigation incomplete | PASS |
| Ask PastVoy entry | Expand offline guide | Implemented functional panel | AI guide and journey tests | Not live AI; English fixture only | PASS as offline demo |
| Suggested/free-text question | Return allowlisted answer or abstain | Input validation, keyword retrieval, safe unsupported response | AI guide tests | Locale is passed but current repository is English-only | PASS as offline demo |
| Ask error/retry | Explain failure and retry | Implemented live-region error state and callback | Injected widget test | Emulator error not manually exercised | PASS automated |
| Provenance panel | Disclose hashes, license, confidence, claim | Implemented from validated manifest | Pack tests and emulator evidence | No cryptographic publisher signature for future remote packs | PASS for bundled fixture |
| Back to details | Return without decorative dead end | Implemented `Navigator.pop` | Code inspection | No focused test | PASS |
| Lifecycle audio | Pause/background and conditional resume | `WidgetsBindingObserver` delegates lifecycle | Narration lifecycle test; emulator evidence | Physical lock/call/alarm tests blocked | PASS automated/emulator |
| Settings/preferences | Let users choose language, downloads, audio/accessibility preferences | No Settings screen or persistence layer exists | Repository search | Required for international product; no decorative settings control exists | NOT EXECUTED |

No decorative button with a missing callback was found in the current Flutter presentation code.

## Cross-cutting acceptance

| Capability | Current result | Required production gate |
| --- | --- | --- |
| Offline MVP | Bundled assets, search, timeline, narration, captions, transcript, and guide require no network | Physical-device offline and recovery test |
| Historical integrity | Synthetic content is prominently disclosed; asset integrity is verified | Authentic claim mapping, expert review, rights clearance, and signed pack provenance |
| Accessibility | Semantics, action order, captions, transcript, fallback, RTL layout direction, and 2× text have automated coverage | Human TalkBack/VoiceOver, translated labels, contrast, motion sensitivity, and physical touch targets |
| Android | Profile/release builds and emulator journey verified | Two physical phones, production signing, AAB, store policy and upgrade tests |
| iOS | Scaffold, identifiers, orientations, and plugin registration statically reviewed | Xcode 26/iOS 26 SDK build, Simulator, iPhone, VoiceOver, audio and Instruments |
| Internationalization | Domain has limited `LocalizedText`; UI is hardcoded English | `gen_l10n`, English/Hebrew/Arabic ARB, locale persistence, human linguistic review |
| Security | Minimal permissions; safe relative paths; hash and rights validation | Release signing, backup policy, remote-pack authenticity, SBOM/SCA, MASVS/MASTG verification |

## Priority actions

| Priority | Change | Impact | Effort | Dependencies | Risk | Acceptance criteria | Verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P0 | Preserve M12 baseline and qualify one physical Android | Converts emulator claims into hardware evidence | 2–4 days/device | Authorized phones | Device/signing conflict | Complete signed device matrix without uninstall/data loss | ADB/profile evidence plus manual checklist |
| P0 | Establish production identifier/signing decision | Prevents irreversible store identity mistake | 2–5 days | Founder/legal/account ownership | Update path loss | Approved Android/iOS identity and key-custody record | Install/update test from prior candidate |
| P0 | Produce one authentic rights-cleared pilot pack | Creates honest product value | 6–12+ weeks | Rights holders and qualified experts | Historical/legal error | Claim/asset matrix approved and all redistribution rights explicit | Independent review and pack validation |
| P1 | Add localization foundation | Enables English/Hebrew/Arabic UI | 1–2 weeks | Translation ownership and persistence choice | Partial/misleading translations | No hardcoded active UI strings; locale tests pass | Golden/widget tests in all three locales |
| P1 | Complete iOS Mac handoff | Establishes actual cross-platform viability | 3–7 days | Mac, Xcode, Apple team, iPhone | Plugin/signing failures | Build/install/full journey on Simulator and iPhone | Xcode logs, device matrix, VoiceOver evidence |
