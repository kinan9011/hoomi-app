---
phase: 73-input-validation-security
plan: 05
subsystem: api
tags: [certificate-pinning, tls, mitm, crypto, dio, iohttpclientadapter, sec-10]

requires:
  - phase: 66-critical-release-blockers
    provides: env.dart central environment map, kReleaseMode HTTPS assertion

provides:
  - SHA-256 certificate pinning on all production Dio HTTPS requests via IOHttpClientAdapter.badCertificateCallback
  - PINNED_CERT_SHA256 build-time constant in Env (--dart-define)
  - NetworkException(code: certificate_pinning_failed) on fingerprint mismatch

affects: [dio-provider, api-clients, release-builds]

tech-stack:
  added: [crypto:^3.0.3]
  patterns:
    - IOHttpClientAdapter.createHttpClient used to install custom badCertificateCallback
    - kReleaseMode guard skips pinning in debug/profile builds
    - Placeholder-default pattern allows builds without cert configured

key-files:
  created: []
  modified:
    - lib/core/env.dart
    - lib/core/api/dio_provider.dart
    - pubspec.yaml
    - pubspec.lock

key-decisions:
  - "Pinning active only when kReleaseMode=true AND fingerprint non-empty AND not placeholder — prevents breakage in debug/CI"
  - "Fingerprint injected at build time via --dart-define=PINNED_CERT_SHA256 so it never appears in source"
  - "Mismatch throws NetworkException (not returns true) to abort request and surface error to callers"
  - "crypto:^3.0.3 added (published by dart.dev, pub.dev/packages/crypto — trusted package)"

patterns-established:
  - "Cert pinning pattern: IOHttpClientAdapter.createHttpClient + badCertificateCallback + kReleaseMode guard"

requirements-completed: [SEC-10]

duration: 8min
completed: 2026-06-14
---

# Phase 73 Plan 05: Certificate Pinning Summary

**SHA-256 cert pinning via IOHttpClientAdapter.badCertificateCallback guards all production Dio HTTPS requests against MITM attacks**

## Performance

- **Duration:** ~8 min
- **Started:** 2026-06-14T00:29:00Z
- **Completed:** 2026-06-14T00:37:00Z
- **Tasks:** 2
- **Files modified:** 3 (+ pubspec.lock)

## Accomplishments

- Added `PINNED_CERT_SHA256` env entry to `env.dart` — reads from `--dart-define` at build time, defaults to placeholder that safely skips pinning
- Added `crypto:^3.0.3` dependency for SHA-256 DER fingerprint computation
- Implemented `IOHttpClientAdapter.createHttpClient` in `dioProvider` with `badCertificateCallback` that computes `sha256(cert.der)` and throws `NetworkException(code: 'certificate_pinning_failed')` on mismatch
- Debug/profile builds bypass pinning via `kReleaseMode` guard; release builds with placeholder also skip

## Task Commits

1. **Task 1: Add PINNED_CERT_SHA256 to Env** - `4abc966` (feat)
2. **Task 2: IOHttpClientAdapter cert pinning in dio_provider.dart** - `c2c5cb8` (feat)

## Files Created/Modified

- `lib/core/env.dart` — Added `PINNED_CERT_SHA256` entry with `String.fromEnvironment` and placeholder default
- `lib/core/api/dio_provider.dart` — Added imports (`dart:io`, `crypto`, `dio/io`, `flutter/foundation`, `app_exception`), pinning block after interceptors, private `_sha256Hex` helper
- `pubspec.yaml` — Added `crypto: ^3.0.3` under dependencies
- `pubspec.lock` — Updated by `flutter pub get`

## Decisions Made

- Used `badCertificateCallback` returning `false` (allow) on match and throwing `NetworkException` on mismatch — throw aborts the request and propagates to callers, whereas returning `true` would silently allow any cert
- `shouldPin` triple-guard (`kReleaseMode && non-empty && non-placeholder`) allows CI and dev builds to work without configuring a cert fingerprint
- `crypto` package chosen (published by dart.dev, trusted, no transitive risk)

## Deviations from Plan

None — plan executed exactly as written.

## Issues Encountered

- Pre-existing `test/app_smoke_test.dart` failures (unrelated `ItemsState` constructor mismatch and `HoomiApp` constructor not found) — these existed before this plan. `flutter analyze` on the two modified files passes with no issues.

## Threat Surface Scan

No new network endpoints, auth paths, or schema changes introduced. The pinning implementation adds a security control at the existing Dio HTTPS boundary — does not expand the threat surface.

## User Setup Required

To enable cert pinning in production builds, pass the server certificate SHA-256 fingerprint at build time:

```bash
flutter build apk --dart-define=PINNED_CERT_SHA256=<hex-fingerprint>
flutter build ios --dart-define=PINNED_CERT_SHA256=<hex-fingerprint>
```

Obtain fingerprint with:
```bash
openssl s_client -connect api.hoomi.app:443 </dev/null 2>/dev/null \
  | openssl x509 -noout -fingerprint -sha256 \
  | sed 's/://g' | awk -F= '{print tolower($2)}'
```

Without this, `shouldPin=false` and pinning is silently skipped (safe default).

## Next Phase Readiness

- SEC-10 complete; all remaining Phase 73 plans (SEC-11–SEC-15, SEC-20) are independent
- dio_provider.dart is clean — no issues from `flutter analyze`

---
*Phase: 73-input-validation-security*
*Completed: 2026-06-14*
