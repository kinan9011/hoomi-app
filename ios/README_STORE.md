# iOS store readiness notes

## Mac checklist (cannot be done on Linux)
1. Xcode 26, `flutter doctor` clean.
2. `flutter clean && flutter pub get && cd ios && pod install --repo-update && cd ..`
   - `ios/Podfile` was hand-written from the Flutter template; Flutter adds the
     `Pods-Runner.*.xcconfig` includes to `Flutter/Debug|Release.xcconfig` on first build.
   - Commit `ios/Podfile.lock` after the first successful install.
   - Needs `mobile_scanner` 7.x (Apple Vision) so ML Kit pods do not conflict with
     `google_mlkit_text_recognition` (plan item A3).
3. Open `ios/Runner.xcworkspace`: set Team (Signing & Capabilities) for Runner.
   - Add capabilities if Xcode does not pick them up from `Runner/Runner.entitlements`:
     Push Notifications, Associated Domains, Background Modes (fetch, remote notifications).
   - `aps-environment` is `development` in the entitlements file; Xcode/provisioning
     flips it to `production` for App Store / TestFlight archives.
   - Free personal teams cannot sign push / associated domains: use a paid Developer account.
4. Add `GoogleService-Info.plist` (real Firebase project) to the Runner target; the one in
   `Runner/` is a placeholder and is not in the Xcode project.
5. `flutter build ipa --release` (add `--dart-define=...` as usual), then upload the .ipa with
   Transporter (or `xcrun altool`). Fix any validation errors it reports.
6. `LastUpgradeCheck` (1510) / project settings: just accept Xcode's "Update to recommended settings".

## Device family
`TARGETED_DEVICE_FAMILY = "1,2"` (iPhone + iPad) is unchanged. App Store Connect then
requires iPad screenshots (13" / 12.9") and a layout review on iPad. To avoid that, set
`TARGETED_DEVICE_FAMILY = 1` in the three Runner target build configs in `project.pbxproj`.

## Icons
AppIcon PNGs are flattened (no alpha) onto `#1C1426`. `pubspec.yaml` has
`remove_alpha_ios: true` + `background_color_ios: "#1C1426"` so `dart run flutter_launcher_icons`
keeps it that way. Change the colour in both places if the brand background changes.

## Universal links / passkeys
- `Runner/Runner.entitlements` declares `applinks:hoomi.swovo.de` and `webcredentials:hoomi.swovo.de`
  (domain from `Env.websiteUrl`).
- `ios/hosting/apple-app-site-association` is a template to HOST, not bundle (it was moved out of
  `Runner/`). Replace `TEAMID` with the Apple Team ID and serve it, no extension and
  `Content-Type: application/json`, no redirects, at
  `https://hoomi.swovo.de/.well-known/apple-app-site-association`.
- Passkeys limitation: iOS only allows passkeys for a relying-party domain listed in
  `webcredentials:` in the signed entitlements. Self-hosted Hoomi servers run on arbitrary
  domains that cannot be listed at build time, so passkeys can only work against servers on
  `hoomi.swovo.de` (or any other domain added to the entitlements and its AASA). On other
  servers hide the passkey button on iOS or fall back to password / OIDC.

## Privacy manifest
`Runner/PrivacyInfo.xcprivacy` declares the app's own data types and required-reason APIs
(UserDefaults CA92.1, FileTimestamp C617.1, SystemBootTime 35F9.1, DiskSpace E174.1). Plugins
ship their own manifests. Keep App Store Connect "App Privacy" answers consistent with it
(email, name, photos, precise location, other financial info, device ID (push token), crash data,
product interaction; all linked to user, none used for tracking).

## Background tasks
`AppDelegate.swift` registers the BGAppRefresh identifiers `hoomi.background.notify` and
`hoomi.background.sync_pull` (must equal `BGTaskSchedulerPermittedIdentifiers` in `Info.plist`
and `lib/background/background_tasks.dart`). `UIBackgroundModes`: `fetch`, `remote-notification`
(`processing` removed, no BGProcessingTask is used).
