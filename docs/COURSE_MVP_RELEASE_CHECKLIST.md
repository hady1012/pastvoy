# PastVoy Course MVP Release Checklist

Date: 2026-11-10
Rebrand review: 2026-11-12
M12 review: 2026-11-12
Branch: `codex/m12-physical-android`
M11 baseline: `cc7cf2f0578d83531e76cef2603bcc5011b9912d`
PastVoy rebrand baseline: `4a707cc82e48dbffe491ba9588a32be7944a6ca7`

## Course emulator demonstration — GO

- [x] Home → Discover → Petra → Details → Take Me Back journey works without login.
- [x] Interactive offline panorama supports drag, pinch/buttons, reset, and static fallback.
- [x] Fictional period switch works and preserves yaw, pitch, and field of view.
- [x] Narration, synchronized captions, transcript, and missing-narration disclosure work.
- [x] Synthetic, AI-generated, placeholder, uncertainty, and no-historical-claim labels remain visible.
- [x] Network-disabled cold launch reaches the bundled panorama.
- [x] Ask PastVoy provides deterministic bundled answers, uncertainty, allowlisted manifest references, abstention, and context invalidation.
- [x] Formatting, analyzer, 46/46 M11 baseline tests, and `git diff --check` pass.
- [x] Profile APK builds, installs, launches, and has a recorded SHA-256 hash.
- [x] Three-to-five-minute demo script and screenshot fallback are prepared.

## Physical Android qualification — BLOCKED

- [x] One authorized M12 ADB inventory performed; only `emulator-5554` was present.
- [x] Emulator excluded from physical-device qualification and no device operation continued.
- [ ] Authorized physical phone installation and full journey.
- [ ] Sustained frame pacing, memory, thermals, lifecycle, audio routes, interruptions, and offline recovery on hardware.
- [ ] Human TalkBack navigation.

## iOS qualification — NOT EXECUTED

- [x] iOS scaffold and display name are present.
- [ ] macOS/Xcode compilation, signing, Simulator run, and physical iPhone test.
- [ ] VoiceOver, audio routing, lifecycle, memory, and performance qualification.

## Historical content and rights — BLOCKED

- [x] Current fixtures are synthetic and explicitly labeled.
- [ ] Authentic claim matrix approved by qualified experts.
- [ ] Site imagery, survey geometry, plans, textures, narration, derivatives, and offline/commercial redistribution rights cleared.
- [ ] Authentic reconstruction uncertainty and artistic interpretation reviewed at claim and asset level.

## AI integration readiness — OFFLINE FOUNDATION / LIVE AI UNVERIFIED

- [x] Existing AI-generated fixture provenance is disclosed.
- [x] Future source-grounded AI architecture is documented.
- [x] Ask PastVoy offline retrieval is functional and explicitly labelled `NOT LIVE AI`.
- [ ] Official course AI rubric obtained and assessed.
- [ ] Any future model/provider, privacy, security, evaluation, and cost plan separately approved.

## Public production release — NO-GO

- [ ] Physical Android and native iOS qualification complete.
- [ ] Human accessibility testing complete.
- [ ] Authentic content review and commercial rights complete.
- [ ] Production signing, package/version policy, privacy/legal review, store assets, monitoring, and support plan complete.

The Course MVP GO applies only to an internal emulator demonstration. It is not approval to publish, distribute authentic content, or represent synthetic scenes as history.
