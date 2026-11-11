# PastVoy Controlled Rebrand Plan

Date: 2026-11-12
Product name: **PastVoy**
Tagline: **Explore the Past. Experience History.**
Proposed domain: `pastvoy.com`
Previous user-facing name: TourGuy

## Scope and intent

PastVoy is the existing historical-tourism product under a new user-facing identity. This is not a new repository, application, content pack, or product implementation. The rebrand is deliberately visual and documentary so the verified M11 behavior and upgrade path remain intact.

In scope:

- Flutter task-switcher title, Home wordmark, tagline, supporting welcome copy, and Ask PastVoy copy.
- Android and iOS display names.
- Accessibility labels that speak the product or guide name.
- Current README, architecture, roadmap, AI-readiness, course demonstration, release-checklist, and progress documentation.
- Emulator screenshots and regression evidence for the rebranded build.

Out of scope:

- Package or bundle identifiers, namespaces, project directories, content identifiers, persistence keys, Git history, signing identities, store listings, accounts, production services, DNS, hosting, deep links, or live AI.
- Rewriting historical milestone reports or evidence that accurately recorded the TourGuy name at the time.

## Visual identity direction

The existing Material 3 system already provides a premium, readable historical palette: ink, forest, parchment, amber, and clay. The rebrand retains that accessible contrast and spacing system. The Home wordmark uses the existing travel-exploration icon language, presents the tagline prominently, and avoids decorative typography or imagery that could reduce readability.

The layout remains responsive and dependency-free. Directional padding, wrapping controls, semantic labels, and large-text behavior continue to support English, Hebrew, and Arabic layouts. Localization content and human RTL review remain future work; automated M11/rebrand RTL checks are not equivalent to translated production copy.

## Technical identifiers intentionally preserved

| Identifier | Preserved value | Reason |
| --- | --- | --- |
| Workspace and repository | `C:\src\tourguy` | Avoid path/tooling breakage and history rewrite. |
| Flutter project directory | `apps/flutter_mobile` | Existing build and evidence path. |
| Dart package | `flutter_mobile` | Import/test compatibility. |
| Android `applicationId` | `com.tourguy.flutter_mobile` | Changing it creates a different installed/store application unless formally migrated. |
| Android namespace/Kotlin package | `com.tourguy.flutter_mobile` | Native source and Gradle compatibility. |
| iOS bundle identifier | `com.tourguy.flutterMobile` | Signing, provisioning, Keychain, and App Store identity require a separate controlled migration. |
| Internal Dart entry class/file | `TourGuyApp`, `tourguy_app.dart` | Non-user-facing symbol; renaming adds review noise without product benefit. |
| Guide widget/test keys | `AskTourGuyPanel`, `ask-tourguy-*` | Stable internal automation and code symbols; visible copy is Ask PastVoy. |
| Performance schema/filter | `tourguy.performance.v1`, `tourguy` | Preserves trace continuity and analysis tooling. |
| Content-pack IDs and hashes | Existing values | Immutable offline integrity and provenance. |
| Expo identifiers and source | Existing values | Legacy implementation is preserved and not rebranded in this Flutter task. |

No local notification implementation was found in the active Flutter application, so there was no notification label to change.

## Future technical-identifier migration assessment

A later identifier migration must be treated as a release-engineering project, not a text replacement:

1. Decide whether PastVoy must update the existing store applications or ship as new listings.
2. Inventory signing, provisioning, push, Keychain/Keystore, app links, OAuth redirect URIs, analytics, crash reporting, CI, distribution, and support tooling tied to old identifiers.
3. Define persistence and credential migration for any future production user data before changing an application ID or bundle ID.
4. Add compatibility aliases for trace schemas, deep links, and backend clients before retiring legacy names.
5. Build, install, and test upgrade paths from the last TourGuy production candidate on physical Android and iPhone hardware.
6. Coordinate store metadata and legal/privacy naming only after owner approval.

The M11/rebrand baseline has no production user database or store release, but that does not make identifier changes risk-free.

## `pastvoy.com` intended use

Subject to separately verified registration and control, `pastvoy.com` is intended to become:

- the official product website;
- the canonical host for privacy-policy and terms-of-service pages;
- the future support-information location, without inventing an email address;
- the parent domain for future backend/API infrastructure after security and operational approval;
- the verified origin for future Android App Links and iOS Universal Links.

Current status: **UNVERIFIED / INACTIVE**. This repository does not prove registration, ownership, DNS control, TLS configuration, hosting, mail service, or platform association-file control. No domain purchase, lookup-based ownership claim, DNS change, hosting, account creation, or deep-link enablement is authorized by this plan.

Deep links remain disabled until domain control is demonstrated and both `/.well-known/assetlinks.json` and `/.well-known/apple-app-site-association` can be generated from approved production identifiers and signing/team data.

## Acceptance gate

The visual rebrand is GO only when automated regressions pass, Android-emulator screenshots show PastVoy and Ask PastVoy without overflow, native display-name sources are correct, the working diff contains no technical-identifier drift, and documentation retains honest M11, domain, hardware, historical-content, and production limitations.
