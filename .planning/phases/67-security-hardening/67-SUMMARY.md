---
phase: 67
plan: 1
subsystem: security
tags: [auth, network, android, ios, storage, obfuscation]
dependency_graph:
  requires: [phase-66]
  provides: [bearer-auth, silent-refresh, encrypted-storage, cleartext-blocked, r8-obfuscation]
  affects: [lib/core/api, lib/features/auth, android/app]
tech_stack:
  added: []
  patterns: [QueuedInterceptor-401-retry, AndroidOptions-custom-cipher, network-security-config, r8-proguard]
key_files:
  created:
    - android/app/src/main/res/xml/network_security_config.xml
    - android/app/proguard-rules.pro
  modified:
    - lib/core/api/interceptors/auth_interceptor.dart
    - lib/core/api/dio_provider.dart
    - lib/features/auth/data/auth_repository.dart
    - lib/core/auth/secure_storage_provider.dart
    - android/app/src/main/AndroidManifest.xml
    - android/app/build.gradle.kts
decisions:
  - Use QueuedInterceptor for 401 retry to serialize concurrent refresh attempts
  - Drop encryptedSharedPreferences (deprecated in flutter_secure_storage v10; custom cipher auto-migrates)
  - KeychainAccessibility.first_unlock survives device restart (correct for session tokens)
  - Explicit Provider<T> type annotations break Dart analyzer top_level_cycle false positive
metrics:
  duration: 25m
  completed: "2026-06-13"
---

# Phase 67 Plan 1: Security Hardening Summary

**One-liner:** Bearer prefix, 401 silent refresh with QueuedInterceptor, iOS first_unlock keychain, Android cleartext-blocked network config, R8 minification with ProGuard rules.

## Tasks Completed

| Task | Req | Description | Commit |
|------|-----|-------------|--------|
| 1 | SEC-09 | Bearer prefix on Authorization header | 9540548 |
| 2a | SEC-03 | refreshToken() added to AuthRepository | 0847c91 |
| 2b | SEC-03 | AuthInterceptor rewritten with 401 retry | 0847c91 |
| 2c | SEC-03 | dio_provider wired with refresh/logout callbacks | 0847c91 |
| 3 | SEC-05 | WS logs verified clean — no token value printed | (no commit needed) |
| 4 | SEC-06 | Secure storage with IOSOptions first_unlock | c8d2052 / 4bbd24d |
| 5a | SEC-07 | network_security_config.xml created | dc469db |
| 5b | SEC-07 | AndroidManifest references network security config | dc469db |
| 6a | SEC-08 | proguard-rules.pro created | ea24c13 |
| 6b | SEC-08 | R8 minification enabled in build.gradle.kts | ea24c13 |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] KeychainAccessibility.first does not exist**
- **Found during:** Task 4
- **Issue:** Plan specified `KeychainAccessibility.first` but enum value is `first_unlock`
- **Fix:** Changed to `KeychainAccessibility.first_unlock`
- **Files modified:** `lib/core/auth/secure_storage_provider.dart`
- **Commit:** 4bbd24d

**2. [Rule 1 - Bug] AndroidOptions(encryptedSharedPreferences: true) deprecated in v10**
- **Found during:** Task 4
- **Issue:** flutter_secure_storage 10.2.0 deprecated `encryptedSharedPreferences`; using it causes deprecation error. Data auto-migrates to custom cipher.
- **Fix:** Removed the parameter; `AndroidOptions()` defaults to custom cipher (hardware-backed)
- **Files modified:** `lib/core/auth/secure_storage_provider.dart`
- **Commit:** 4bbd24d

**3. [Rule 1 - Bug] Dart analyzer top_level_cycle on provider type inference**
- **Found during:** Task 2c
- **Issue:** `dioProvider` → `authRepositoryProvider` → `dioProvider` triggered `top_level_cycle` error. This is a Dart type inference issue, not a runtime cycle.
- **Fix:** Added explicit `Provider<Dio>` and `Provider<AuthRepository>` type annotations to both providers
- **Files modified:** `lib/core/api/dio_provider.dart`, `lib/features/auth/data/auth_repository.dart`
- **Commit:** 4bbd24d

## Known Stubs

None.

## Threat Flags

None — all changes are mitigations already captured in the plan's threat model.

## Self-Check: PASSED

- `lib/core/api/interceptors/auth_interceptor.dart` — exists, has `onError` 401 retry
- `lib/core/api/dio_provider.dart` — exists, wires refreshToken/onLogout
- `lib/features/auth/data/auth_repository.dart` — exists, has `refreshToken()`
- `lib/core/auth/secure_storage_provider.dart` — exists, has `first_unlock`
- `android/app/src/main/res/xml/network_security_config.xml` — created
- `android/app/proguard-rules.pro` — created
- `android/app/build.gradle.kts` — `isMinifyEnabled = true`
- `flutter analyze lib/` — no errors (107 pre-existing warnings, none from this phase)
