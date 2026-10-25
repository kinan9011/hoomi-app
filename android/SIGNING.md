# Android Release Signing

Release builds are **never** signed with the debug key. If no keystore is configured,
any Gradle graph that contains a release task (`flutter build apk --release`,
`flutter build appbundle --release`, `flutter run --release`) fails with
"Release signing is not configured". Debug and profile builds, and `flutter run`
(debug), do not need a keystore.

## CI Environment Variables

Set these secrets in GitHub Actions (or your CI system) for release builds:

| Variable | Description |
|----------|-------------|
| `KEY_STORE_PATH` | Absolute path to the `.jks` keystore file (CI decodes `KEYSTORE_BASE64` to it) |
| `STORE_PASSWORD` | Keystore password |
| `KEY_ALIAS` | Key alias inside the keystore |
| `KEY_PASSWORD` | Key password |

`.github/workflows/ci.yml` has a "Verify signing secrets" step that fails the
`release-build` job if `KEYSTORE_BASE64`, `STORE_PASSWORD`, `KEY_ALIAS` or `KEY_PASSWORD`
is empty. Fork PRs do not run the release job (master/main only).

## Local Development

Copy `android/key.properties.example` to `android/key.properties` and fill in values.
`key.properties` is gitignored: never commit it. Env vars take precedence over the file.

## Digital Asset Links (verified App Links)

`android/ASSETLINKS_TEMPLATE.json` is a template only; it is deliberately **not** inside
`res/` so it is not packed into the APK. The server must host the filled-in file at
`https://<host>/.well-known/assetlinks.json` (`<host>` is `APP_LINK_HOST` in `configs/env.props`, default `hoomi-backend.kinan.me`; served as `application/json`, no redirects)
with the **Play App Signing** SHA-256 certificate fingerprint (Play Console >
Setup > App signing), plus the upload key fingerprint if you also test sideloaded
release builds. Remove the `_comment` key before hosting. The template includes `common.get_login_creds`, which passkeys need.

## Firebase / google-services

The `com.google.gms.google-services` Gradle plugin is applied (`settings.gradle.kts`
and `app/build.gradle.kts`). `android/app/google-services.json` is still a placeholder
(`hoomi-dev-placeholder`); replace it with the real file from the Firebase console
before shipping, otherwise Analytics/FCM will not work in production.
