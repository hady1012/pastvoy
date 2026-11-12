# Private Android Test Distribution

Date: 2026-11-12
Purpose: owner-only wireless installation of the verified PastVoy Course MVP
Status: **LOCAL PREPARATION COMPLETE; GITHUB DISTRIBUTION NOT AUTHORIZED OR EXECUTED**

## Distribution decision

Use a private GitHub Release containing the exact locally built APK. Do not rebuild this test package on a GitHub-hosted runner: the Android project currently signs release builds with the local debug configuration, and a clean runner can generate a different debug key. Different signing keys cannot update one another without uninstalling the existing package and losing its application data.

The APK is for private sideload testing only. It is not production signed, store ready, or approved for public distribution.

## Verified local artifact

| Field | Value |
| --- | --- |
| Local path | `C:\src\tourguy\apps\flutter_mobile\build\app\outputs\flutter-apk\app-release.apk` |
| Source baseline | `4a707cc82e48dbffe491ba9588a32be7944a6ca7` |
| Build command | `flutter build apk --release --no-pub` |
| Build mode | Release, locally debug-signed for private testing |
| Package | `com.tourguy.flutter_mobile` |
| Label | PastVoy |
| Version | `1.0.0` (`versionCode` 1) |
| Minimum / target SDK | 24 / 36 |
| Native ABIs | `arm64-v8a`, `armeabi-v7a`, `x86_64` |
| Size | 56,704,926 bytes (54.078 MiB) |
| SHA-256 | `0BF5EC974CA43D8A73EEE2D81CB9AA1D8EAE8330AA59F81C25DFBD9E48DBEDC2` |
| APK signature | Valid APK Signature Scheme v2 |
| Certificate subject | `C=US, O=Android, CN=Android Debug` |
| Certificate SHA-256 | `fb42f27c1b1f56f073600c37ebc376b2448bf47a7830992b62216d466efd1850` |

The committed asset declarations include only the explicitly synthetic M3 fixture. A tracked-source credential-pattern scan found no match, and the APK archive contains no `.env`, private-key, keystore, Firebase configuration, or Apple service configuration filename.

## Current GitHub state

- No Git remote is configured for this checkout.
- GitHub CLI is authenticated, but authentication alone does not associate this repository with GitHub.
- No repository was created or queried by name.
- No code, commit, tag, APK, release, or workflow was uploaded.

The owner must select or create a **private** repository and explicitly approve each external operation before the commands below are run.

## Approved-upload procedure — not executed

Run from PowerShell in `C:\src\tourguy` only after replacing `OWNER/PRIVATE_REPOSITORY` and receiving explicit approval to create/link the remote, push the baseline, and upload the APK:

```powershell
$pastvoyRepo = "OWNER/PRIVATE_REPOSITORY"
$pastvoyApk = "C:\src\tourguy\apps\flutter_mobile\build\app\outputs\flutter-apk\app-release.apk"
$pastvoySha256 = "0BF5EC974CA43D8A73EEE2D81CB9AA1D8EAE8330AA59F81C25DFBD9E48DBEDC2"
$pastvoyBaseline = "4a707cc82e48dbffe491ba9588a32be7944a6ca7"
$pastvoyTag = "pastvoy-android-test-1.0.0-build1"

if ((Get-FileHash -Algorithm SHA256 -LiteralPath $pastvoyApk).Hash -ne $pastvoySha256) {
  throw "APK SHA-256 mismatch; do not upload."
}

if ((gh repo view $pastvoyRepo --json visibility --jq '.visibility') -ne "PRIVATE") {
  throw "GitHub repository is not private; do not upload."
}

git remote add origin "https://github.com/$pastvoyRepo.git"
git push origin "${pastvoyBaseline}:refs/heads/pastvoy-mvp-baseline"

gh release create $pastvoyTag $pastvoyApk `
  --repo $pastvoyRepo `
  --target pastvoy-mvp-baseline `
  --draft `
  --title "PastVoy Android private test 1.0.0 (1)" `
  --notes-file "docs/PASTVOY_ANDROID_TEST_RELEASE_NOTES.md"
```

The commands deliberately create a draft first. Review the repository visibility, release target, APK filename, size, hash, and notes before any separate approval to publish the release inside the private repository:

```powershell
gh release view $pastvoyTag --repo $pastvoyRepo
gh release edit $pastvoyTag --repo $pastvoyRepo --draft=false --prerelease
```

Publishing a release in a private repository does not make the repository public, but it is still an external upload and requires explicit authorization. If an `origin` remote is configured before approval, inspect it instead of adding or replacing it.

## Android download and installation

1. On the authorized phone, sign in to GitHub using an account that can access the private repository.
2. Open the repository's **Releases** page and choose the PastVoy Android private-test prerelease.
3. Download `app-release.apk` over HTTPS.
4. If a trusted SHA-256 utility is already available on the phone, compare the downloaded file with the expected hash above. Do not install an unverified replacement merely to perform this check.
5. Open the APK. Android may require **Install unknown apps** permission for the browser or file manager used to open it. Grant that permission only to the selected application.
6. Choose **Install** or **Update**. Do not uninstall PastVoy and do not clear its data.
7. If Android reports a package/signature conflict or asks to uninstall the existing application, cancel and report the message. A different signing certificate cannot safely update the existing installation.
8. Launch PastVoy and perform the manual Course MVP journey.
9. Revoke **Install unknown apps** permission afterward if it is no longer needed.

## Qualification boundary

Wireless sideloading supports owner-observed functional testing. It does **not** provide:

- ADB-based startup or panorama traces;
- automated memory, frame, jank, battery, or thermal capture;
- automated crash, ANR, or Flutter log collection;
- scripted lifecycle or connectivity control;
- proof of TalkBack traversal or audio-route behavior;
- complete M12 physical Android qualification.

Manual observations may be recorded as owner-confirmed results, but performance and automated-log checks remain BLOCKED until an authorized physical phone is available to the development workstation through ADB.
