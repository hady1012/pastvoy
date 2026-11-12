# PastVoy Store Release Readiness

Assessment date: 2026-11-12
Decision: **NO-GO for Google Play or App Store submission**

## Current readiness

The Course MVP is an offline emulator demonstration. It has no production signing, store records, privacy-policy URL, support URL, production screenshots, physical-device qualification, iOS build, human accessibility qualification, authentic rights-cleared reconstruction, or release monitoring. Android release currently maps to debug signing. No store action is authorized.

## Google Play gates

- Produce an Android App Bundle signed through an approved production key/Play App Signing process; preserve package identity unless a separately approved migration occurs. See [Android app signing](https://developer.android.com/studio/publish/app-signing).
- Continue targeting the current Play requirement; from 31 August 2026 new apps and updates must target Android 16/API 36 or higher. See [Play target API requirements](https://support.google.com/googleplay/android-developer/answer/11926878).
- Supply public HTTPS privacy policy and accurate Data safety declarations even if the released build collects no data. See [Play app review preparation](https://support.google.com/googleplay/android-developer/answer/9859455).
- Complete applicable closed-test eligibility. Personal accounts created after 13 November 2023 generally require at least 12 opted-in testers for 14 continuous days before production access. See [Play testing requirements](https://support.google.com/googleplay/android-developer/answer/14151465).
- Verify Android developer/package ownership requirements, content rating, ads declaration, audience, accessibility, subscriptions, refund handling, and regional consumer rules in the actual account.

## Apple gates

- Build and test on an authorized Mac with current Xcode; uploads since 28 April 2026 require Xcode 26+ and the iOS 26 SDK. See [Apple upcoming requirements](https://developer.apple.com/news/upcoming-requirements/).
- Establish explicit bundle/signing ownership, distribution certificate, provisioning, App Store Connect record, privacy responses, export compliance, screenshots, review notes, support/privacy URLs, and TestFlight evidence.
- Review required-reason APIs and include an accurate privacy manifest where applicable. See [privacy manifests](https://developer.apple.com/documentation/BundleResources/privacy-manifest-files) and [App privacy](https://developer.apple.com/help/app-store-connect/manage-app-information/manage-app-privacy).
- Pass current [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/), including rights, accurate metadata, account deletion if accounts are later introduced, and complete purchase/restore behavior.

## Release checklist

| Area | Required | Status |
| --- | --- | --- |
| Production signing and key custody | Separate protected keys; reproducible AAB/IPA | BLOCKED |
| Physical Android matrix | Install, offline, audio, panorama, lifecycle, accessibility | BLOCKED |
| Native iOS matrix | Build, TestFlight, iPhone/iPad, VoiceOver | NOT EXECUTED |
| Privacy/legal | Public policy, terms, data inventory, deletion flow if accounts | DRAFT ONLY |
| Content rights | Claim matrix, asset licenses, expert approval | BLOCKED |
| Localization | Reviewed store and in-app locales | FOUNDATION ONLY |
| Billing | Store products, verification, restore/refund testing | NOT IMPLEMENTED |
| Operational readiness | Crash/ANR, support, incident and rollback process | NOT IMPLEMENTED |

Store screenshots, APKs/AABs/IPAs, credentials, and signing material must remain outside Git. A release requires a separately authorized, auditable checklist run.

## Identifier migration decision before first submission

Current Android/iOS technical identifiers intentionally retain TourGuy naming. Before the first store record is created, choose once:

1. **Preserve identifiers (lowest upgrade risk):** publish PastVoy display branding over the current package/bundle IDs and document the historical technical name.
2. **Migrate before any public install:** select organization-controlled reverse-DNS IDs, update Android namespace/application ID/Kotlin paths and iOS bundle/project settings together, re-run all builds/tests, and create store records only under the new IDs.

Never change an identifier after public distribution without treating it as a new application with migration consequences. The decision needs domain/legal ownership, signing/account access, deep-link/backend plans, and explicit owner approval. No identifier was changed in M13.
