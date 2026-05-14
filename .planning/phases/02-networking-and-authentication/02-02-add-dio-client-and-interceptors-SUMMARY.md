---
phase: 02-networking-and-authentication
plan: 02-02
subsystem: api
tags: [dio, riverpod, interceptors, auth, shared_preferences, flutter_secure_storage]

requires:
  - phase: 02-01-add-typed-exceptions
    provides: AppException hierarchy and ApiErrorMapper used by ErrorInterceptor

provides:
  - Dio client configured with base URL, timeouts, JSON headers, auth interception, error mapping, and debug logging
  - ServerUrl validation (http/https/invalid) with trimming and trailing-slash normalization
  - ServerConfigController (Riverpod StateNotifier) persisting custom server URL in SharedPreferences
  - AuthTokenStore reading/writing auth token exclusively via FlutterSecureStorage
  - AuthInterceptor injecting stored token verbatim into Authorization header
  - ErrorInterceptor mapping DioException through ApiErrorMapper to typed AppException

affects:
  - 02-03-add-auth-models
  - 02-04-add-auth-repository
  - 02-05-add-auth-state-provider
  - 02-06-build-login-screen

tech-stack:
  added: [shared_preferences ^2.3.5 (already present in pubspec), dio ^5.7.0 (already present)]
  patterns:
    - Riverpod Provider<Dio> watching currentBaseUrlProvider so base URL changes recreate the client
    - QueuedInterceptor for auth to avoid concurrent token reads
    - ServerPreferencesStore interface with SharedPreferencesServerStore + InMemoryServerStore for testability

key-files:
  created:
    - lib/core/api/server_url.dart
    - lib/core/api/server_config_provider.dart
    - lib/core/api/auth_token_store.dart
    - lib/core/api/dio_provider.dart
    - lib/core/api/interceptors/auth_interceptor.dart
    - lib/core/api/interceptors/error_interceptor.dart
    - test/core/api/server_url_test.dart
    - test/core/api/dio_provider_test.dart
  modified: []

key-decisions:
  - "AuthInterceptor injects token verbatim; Bearer prefix is stored as part of the token (D-02)"
  - "Custom server URL uses SharedPreferencesAsync (non-secure); auth token uses FlutterSecureStorage only"
  - "AuthTokenStore._storage typed as FlutterSecureStorage (not dynamic) to prevent silent runtime failures"
  - "dio_provider_test uses mocktail MockFlutterSecureStorage after type tightening"

patterns-established:
  - "Server URL stored normalized (trimmed, no trailing slash) in SharedPreferences; never credentials"
  - "AuthTokenStore is the single write point for auth token — no direct secure storage access elsewhere"
  - "dioProvider is auto-reinitialised when currentBaseUrlProvider changes via ref.watch"

requirements-completed: [AUTH-01, AUTH-02]

duration: 15min
completed: 2026-05-14
---

# Phase 2 Plan 02: Add Dio HTTP Client and Interceptor Chain Summary

**Dio client wired through Riverpod with ServerConfigController (SharedPreferences), AuthTokenStore (SecureStorage), QueuedInterceptor auth injection, ApiErrorMapper error interceptor, and JSON/timeout configuration**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-14T00:00:00Z
- **Completed:** 2026-05-14T00:15:00Z
- **Tasks:** 5
- **Files modified:** 2 (type fix + test update); 6 files already present from baseline commit

## Accomplishments
- Verified all 8 files (6 source + 2 test) from the phases 1-7 baseline commit meet plan acceptance criteria
- Fixed `AuthTokenStore._storage` from `dynamic` to `FlutterSecureStorage` (Rule 1 bug fix)
- Updated `dio_provider_test.dart` to use `mocktail` after type tightening; all 5 tests green
- `flutter analyze lib/core/api/` reports no issues

## Task Commits

1. **Task 01: shared_preferences dependency** - already in `pubspec.yaml` (baseline commit `5ae18b3`)
2. **Task 02: server URL validation + persistence** - `lib/core/api/server_url.dart`, `server_config_provider.dart` (baseline)
3. **Task 03: auth token store** - `3a04e3d` fix(02-02): type AuthTokenStore._storage as FlutterSecureStorage
4. **Task 04: Dio provider + interceptors** - `lib/core/api/dio_provider.dart`, interceptors (baseline)
5. **Task 05: TDD tests** - `89d8475` test(02-02): use MockSecureStorage in dio_provider_test after type fix

**Plan metadata:** (this docs commit)

## Files Created/Modified

- `lib/core/api/server_url.dart` - ServerUrlStatus enum, ServerUrlValidationResult, validateServerUrl()
- `lib/core/api/server_config_provider.dart` - ServerConfigController StateNotifier, currentBaseUrlProvider, SharedPreferences-backed persistence
- `lib/core/api/auth_token_store.dart` - AuthTokenStore with FlutterSecureStorage, authTokenStoreProvider
- `lib/core/api/dio_provider.dart` - dioProvider watching currentBaseUrlProvider; JSON headers, timeouts, interceptor chain
- `lib/core/api/interceptors/auth_interceptor.dart` - QueuedInterceptor injecting Authorization header verbatim
- `lib/core/api/interceptors/error_interceptor.dart` - Interceptor mapping DioException via ApiErrorMapper
- `test/core/api/server_url_test.dart` - 4 URL validation tests (https, http-insecure, ftp-invalid, whitespace/slash)
- `test/core/api/dio_provider_test.dart` - Auth interceptor no-double-prefix test via mocktail

## Decisions Made
- Token verbatim injection (Authorization = stored token as-is, no "Bearer " prefix added by interceptor — value includes prefix already per D-02)
- Typed `FlutterSecureStorage` field in `AuthTokenStore` rather than `dynamic` to catch misuse at compile time
- `mocktail` for `FlutterSecureStorage` mock in tests since the class is final/not easily subclassed

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] AuthTokenStore._storage typed as dynamic**
- **Found during:** Task 03 review
- **Issue:** `_storage` field typed `dynamic`; casts `as Future<String?>` etc. would silently pass wrong objects at runtime and masked compile errors
- **Fix:** Changed field type to `FlutterSecureStorage`, removed casts
- **Files modified:** `lib/core/api/auth_token_store.dart`
- **Verification:** `flutter analyze lib/core/api/` no issues; all tests pass
- **Committed in:** `3a04e3d`

**2. [Rule 1 - Bug] dio_provider_test used _FakeStorage (dynamic-exploiting) after type fix**
- **Found during:** Task 05
- **Issue:** `_FakeStorage` was only compatible because `_storage` was `dynamic`; compile error after type fix
- **Fix:** Replaced with `_MockSecureStorage extends Mock implements FlutterSecureStorage` using mocktail
- **Files modified:** `test/core/api/dio_provider_test.dart`
- **Verification:** `flutter test test/core/api/server_url_test.dart test/core/api/dio_provider_test.dart` — 5/5 passed
- **Committed in:** `89d8475`

---

**Total deviations:** 2 auto-fixed (both Rule 1 - bug)
**Impact on plan:** Both fixes improve type safety and test correctness. No scope creep.

## Issues Encountered
- All 6 source files already existed in the phases 1-7 baseline commit (`5ae18b3`). Task execution consisted of verification + quality improvements rather than fresh creation.

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- Dio client, interceptors, server URL persistence, and auth token store are complete and tested
- 02-03 (auth models) and 02-04 (auth repository) can import `dioProvider`, `authTokenStoreProvider`, and `serverConfigControllerProvider` directly
- No blockers

---
*Phase: 02-networking-and-authentication*
*Completed: 2026-05-14*
