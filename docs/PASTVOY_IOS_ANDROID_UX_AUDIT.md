# PastVoy Android and iOS UX Audit

Verified: 2026-11-12
Evidence basis: code inspection, 46 automated tests, Android 15/API 35 emulator evidence. iOS runtime findings are **NOT EXECUTED**.

## Screen-by-screen audit

| Screen | Android findings | iOS findings | Status / action |
| --- | --- | --- | --- |
| Home | Material 3 hierarchy, 48/54 px controls, directional spacing, responsive 1/3-column grid, and honest offline sheet | Material visual language and `MaterialPageRoute`; no native transition/dialog validation. AppBar and system back are framework-provided | Android PASS emulator; iOS build BLOCKED |
| Discover | Search, clear, wrap filters, expanded country menu, keyboard dismissal, empty recovery; 1/2-column grid | No iOS SearchBar pattern, Cupertino transition, or keyboard/haptics review | Function PASS; platform polish P2 |
| Details | Large app bar, disclosure, metadata, responsive max width, functional CTA | Large Material sliver may feel acceptable but is not verified against iOS HIG, Dynamic Type, landscape, or swipe-back | Android PASS emulator; iOS NOT EXECUTED |
| Take Me Back | SafeArea, max-width scroll content, loading/failure/retry, disclosures | Material controls throughout; no Reduce Motion integration or iOS-specific audio/gesture review | Synthetic flow PASS; physical/iOS BLOCKED |
| Panorama | Drag, pinch, zoom buttons, reset, static fallback, semantic label | Gesture recognizers are cross-platform, but back-swipe conflict, rotation, memory pressure and VoiceOver rotor behavior are untested | Automated/emulator PASS; hardware BLOCKED |
| Timeline | Wrapping chips, selected/loading semantics, latest-request-wins | Choice chips are Material-specific; iPad density and VoiceOver focus retention untested | Automated PASS |
| Narration | Player-state captions, slider, ±5 seconds, transcript, semantic action order | Audio session plugin exists, but silent switch, Control Center, route changes, interruptions, lock screen and VoiceOver untested | Automated/emulator PASS; iOS BLOCKED |
| Ask PastVoy | Clear offline/not-live-AI label, validation, abstention, loading/error states | Material form controls; software keyboard, dictation, VoiceOver and long translated inputs untested | Offline demo PASS |
| Settings | No decorative settings control | No platform settings UI | NOT IMPLEMENTED |

## Cross-platform findings

- The UI consistently uses Material 3. This is coherent for Android; it is not evidence of an iOS-native interaction review.
- Navigation is imperative `Navigator` plus `MaterialPageRoute`; Android back is predictable, but iOS interactive pop has not been built on Xcode/Simulator.
- Most spacing uses directional APIs. Timeline rendering still forces English and some layout uses non-directional symmetric padding where direction does not matter.
- `Scaffold`/AppBar and Take Me Back `SafeArea` address common insets, but edge-to-edge system-bar behavior is not explicitly configured or tested.
- iOS declares portrait and both landscapes; iPad also supports upside down. Android receives orientation changes. No rotation test exists.
- Home/Discover have tablet breakpoints and Details/Take Me Back cap content width, but no iPad or foldable visual evidence exists.
- Static fallback helps motion sensitivity, but system Reduce Motion is not read and interactive movement has no comfort guidance.

## Accessibility

Automated strengths: named controls, live regions, selected/loading values, narration order, captions, selectable transcript, static fallback, RTL layout direction, and 2× text tests.

Open gates: TalkBack/VoiceOver human traversal, focus after route/period changes, pronunciation, contrast measurements, 200%+ platform text, Switch Control, Reduce Motion, landscape, physical touch targets, and audio descriptions for authentic visuals.

## Mac/Xcode handoff

1. Use an authorized Mac satisfying current Xcode requirements; install Xcode 26+ and the iOS 26 SDK required for App Store uploads as of this review.
2. Match Flutter 3.47.9 and the committed lockfile; resolve CocoaPods/Swift Package Manager without dependency upgrades.
3. Open `ios/Runner.xcworkspace`; configure a development team without committing credentials.
4. Confirm `com.tourguy.flutterMobile` compatibility or execute a separately approved identifier migration before first store record.
5. Build on iPhone SE-size and current large iPhone simulators, then iPad; run every orientation.
6. Install on one authorized iPhone and verify gestures, audio routes, lifecycle, offline launch, memory pressure, VoiceOver, Dynamic Type, Reduce Motion, and screenshots.
7. Record Xcode build logs, plugin versions, signing identity metadata, crash logs, Instruments traces, and the device matrix.

## Prioritized UX work

| Priority | Change | Impact | Effort | Dependencies | Risk | Acceptance criteria | Verification |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P0 | Physical Android and Mac/iOS acceptance | Validates existing UX on real platforms | 3–7 days/platform | Hardware/accounts | Hidden runtime defects | Full matrix with no critical failures | Device logs plus human checklist |
| P1 | Localization and long-string audit | Enables target locales | 1–3 weeks | Localization plan | Overflow/bidi errors | English/Hebrew/Arabic at 1×/2× on phone/tablet | Golden, widget and human review |
| P1 | Settings shell for language/download/accessibility preferences | Makes product controllable | 1–2 weeks | Product decisions/persistence | Premature options | Only functional controls; preferences survive restart | Integration tests and device QA |
| P2 | Adaptive navigation/dialog/search treatment | Improves native feel | 1–2 weeks | iOS evidence and design review | Brand fragmentation | Shared brand with platform-correct behavior | Android/iOS UX acceptance |
