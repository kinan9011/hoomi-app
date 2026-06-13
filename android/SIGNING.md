# Android Release Signing

## CI Environment Variables

Set these secrets in GitHub Actions (or your CI system) for release builds:

| Variable | Description |
|----------|-------------|
| `KEY_STORE_PATH` | Absolute path to the `.jks` keystore file (upload as CI artifact) |
| `STORE_PASSWORD` | Keystore password |
| `KEY_ALIAS` | Key alias inside the keystore |
| `KEY_PASSWORD` | Key password |

## Local Development

Copy `android/key.properties.example` to `android/key.properties` and fill in values.
`key.properties` is gitignored — never commit it.

## Fallback Behavior

If none of the env vars (and no `key.properties`) are found, Gradle falls back to the
debug signing config. This allows `flutter run --release` to work locally without a keystore.
CI builds without the signing env vars will also fall back — this is intentional for PRs
from forks that cannot access secrets.
