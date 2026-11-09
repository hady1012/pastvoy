# iOS Readiness Plan

Status: **SCAFFOLDED ON WINDOWS / NOT BUILT OR TESTED**
Prepared: 2026-11-09
Reviewed for M8: 2026-11-09 on `codex/m8-quality-historical-pilot`

## What exists

Flutter's standard iOS platform scaffold was added to the existing `apps/flutter_mobile` project with `flutter create --platforms=ios --org com.tourguy .`. This did not create a second app or change the Android application. The generated deployment target is iOS 15.0 and the placeholder bundle identifier is `com.tourguy.flutterMobile`.

Windows cannot run Xcode, CocoaPods, codesign, the iOS Simulator, or an iPhone build. Therefore compilation, plugin integration, signing, runtime behavior, accessibility, audio routing, and App Store readiness are **NOT EXECUTED**.

The M8 static review confirms the iOS 15.0 target, placeholder app/test identifiers, automatic-signing settings without a committed development team, the Runner workspace/project, and generated registration entries for `audio_session` and `just_audio`. No microphone, location, camera, tracking, or background-audio capability is currently requested. The display name and bundle identifier remain placeholders; CocoaPods or Swift Package Manager resolution and the complete plugin build still require the authorized Mac procedure below.

## Identity and signing strategy

- Treat `com.tourguy.flutterMobile` as a development placeholder until the organization confirms an Apple Developer team and permanently reserved reverse-DNS identifier.
- On the authorized Mac, select the organization team in Xcode and replace the app and test bundle identifiers together. Do not reuse an identifier belonging to the Expo app without an explicit migration decision.
- Use automatic signing for development first. Record Team ID, provisioning profile type, certificate owner, and entitlements in private release records; never commit certificates or profiles.
- Keep Flutter and `pubspec.lock` aligned with the verified Windows baseline.

## Mac/Xcode validation procedure

1. Install the repository-pinned Flutter stable toolchain, current supported Xcode, Xcode command-line tools, and CocoaPods.
2. From `apps/flutter_mobile`, run `flutter doctor -v`, `flutter pub get`, then `cd ios && pod install` if Flutter's Swift Package Manager integration does not resolve every plugin.
3. Open `ios/Runner.xcworkspace`, select the development team and authorized bundle identifier, and inspect deployment target/architectures.
4. Build first on an iOS 15-or-later Simulator, then on one authorized physical iPhone. Do not infer device behavior from Simulator results.
5. Run the complete offline journey, panorama gestures/fallback, narration, seeking, captions, transcript, lifecycle, interruptions, and route changes.
6. Capture Xcode output, device/OS details, screenshots, crash logs, Instruments measurements, and a signed test matrix.

## Privacy, capabilities, and media

- Current playback needs no microphone, location, camera, tracking, contacts, or background-audio permission. Add no usage descriptions or entitlements until genuinely required.
- Confirm bundled panorama, audio, caption, and fallback assets are copied into the app and remain available in airplane mode.
- Validate silent-mode/audio-session behavior, Control Center, wired/Bluetooth routes, interruptions, lock/unlock, and completion on hardware.
- If background audio becomes a requirement, design it separately, add only the necessary mode, and re-review battery/privacy behavior.

## Accessibility and localization

- Test VoiceOver order/labels, Dynamic Type through accessibility sizes, Reduce Motion, contrast, Switch Control, and touch targets.
- Test English, Arabic, and Hebrew with RTL layout, bidirectional dates, captions, transcript navigation, and period announcements.
- Verify static fallback usability without gestures.
- For M7, verify VoiceOver announces each period's selected/loading state, exact or uncertain date, confidence disclosure, and load failure without moving focus. Confirm rapid changes do not announce stale periods.
- Profile panorama replacement on iPhone so only the current decoded image and one cancellable pending decode are resident; validate release under memory pressure.

## Distribution checklist

- Replace placeholder icons/launch assets and set final display name, version, and build number.
- Complete privacy manifests and App Store privacy answers from observed behavior.
- Run archive validation, dependency/license and export-compliance review, then TestFlight internal testing.
- Test install/upgrade, offline launch, low storage, memory pressure, thermal behavior, and crash-free sessions.
- No App Store upload or TestFlight distribution is authorized by M6.
