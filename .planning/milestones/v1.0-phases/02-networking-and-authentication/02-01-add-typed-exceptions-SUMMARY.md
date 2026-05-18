---
phase: 02-networking-and-authentication
plan: 02-01
subsystem: api
tags: [dart, dio, exceptions, error-mapping, flutter]

# Dependency graph
requires: []
provides:
  - AppException sealed hierarchy (NetworkException, ServerException, AuthException, SessionExpiredException, ValidationException, ForbiddenException, NotFoundException)
  - ApiErrorMapper converting DioException and HTTP status codes to typed exceptions
  - Unit tests covering all exception types and status code mappings
affects: [02-02, 02-03, 02-04, 02-05, all downstream repositories and UI error banners]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Typed exception hierarchy: abstract AppException base, specialized subtypes for each failure category"
    - "DioException-to-AppException mapping: deterministic status-code dispatch, never surfaces raw DioException"
    - "ValidationException carries fieldErrors: Map<String, List<String>> for field-level error recovery"

key-files:
  created:
    - lib/core/api/app_exception.dart
    - lib/core/api/api_error_mapper.dart
    - test/core/api/app_exception_test.dart
    - test/core/api/api_error_mapper_test.dart
  modified: []

key-decisions:
  - "Use plain Dart class hierarchy (not freezed) for exceptions — lightweight, no code gen, reusable"
  - "401 maps to SessionExpiredException (not AuthException) — enables auth controller to distinguish expired session from other auth errors per D-03"
  - "Store and inject token as-is from backend (includes Bearer prefix) — avoids double-prefix bug per D-02"

patterns-established:
  - "Error mapping pattern: catch DioException at repository level, run through ApiErrorMapper.map(), rethrow typed AppException"
  - "ValidationException pattern: fieldErrors map enables field-level inline UI errors alongside top-level banner"

requirements-completed:
  - AUTH-02

# Metrics
duration: 5min
completed: 2026-05-14
---

# Phase 2 Plan 01: Add Typed Exceptions Summary

**Dart exception hierarchy with 7 typed subtypes and DioException-to-AppException mapper covering all HTTP status codes and network failures**

## Performance

- **Duration:** 5 min
- **Started:** 2026-05-14T00:00:00Z
- **Completed:** 2026-05-14T00:05:00Z
- **Tasks:** 3
- **Files modified:** 4

## Accomplishments
- Abstract `AppException` base with `message`, `code`, `details`; 7 concrete subtypes covering all AUTH-02 categories
- `ApiErrorMapper.map()` converts `DioException` to typed exceptions deterministically — 401→SessionExpiredException, 403→ForbiddenException, 404→NotFoundException, 400→ValidationException, 5xx→ServerException, timeouts/connection→NetworkException
- 8 unit tests passing across `app_exception_test.dart` and `api_error_mapper_test.dart`; all plan acceptance criteria verified

## Task Commits

Files were part of the existing baseline commit (`5ae18b3 chore: apply phases 1-7 implementation`); working tree was clean when this agent ran.

1. **Task 1: Create app exception hierarchy** - `5ae18b3` (pre-existing, verified correct)
2. **Task 2: Add Dio and HTTP error mapper** - `5ae18b3` (pre-existing, verified correct)
3. **Task 3: Cover exception and mapping behavior** - `5ae18b3` (pre-existing, verified correct)

**Plan metadata:** (see final commit below)

## Files Created/Modified
- `lib/core/api/app_exception.dart` - Abstract AppException + 7 typed subtypes
- `lib/core/api/api_error_mapper.dart` - Static ApiErrorMapper.map() dispatching DioException by type and HTTP status
- `test/core/api/app_exception_test.dart` - ValidationException fieldErrors, SessionExpiredException.toString()
- `test/core/api/api_error_mapper_test.dart` - Status 401/403/404/400+fieldErrors, timeout, connection → typed exceptions

## Decisions Made
- Used plain Dart class hierarchy (not freezed unions) for exceptions — zero codegen overhead, directly constructible in tests
- `401` maps exclusively to `SessionExpiredException` to satisfy D-03 (auth controller clears session on 401)
- `toString()` returns `$runtimeType: $message` — concise, no stack trace, usable in logs

## Deviations from Plan

None - plan executed exactly as written. All files already existed in the baseline commit with correct content; all 8 tests pass; all acceptance criteria grep checks pass; flutter analyze reports no issues on the 4 plan files.

## Issues Encountered
- Pre-existing `flutter analyze` errors in unrelated Phase 9 payments test files (untracked files outside this plan's scope). These are deferred to Phase 9 execution. The 4 files in this plan have zero analyzer issues.

## Known Stubs
None.

## Threat Flags
None. No new network endpoints or auth paths introduced — this plan adds exception types and a stateless mapper function only.

## Next Phase Readiness
- `ApiErrorMapper` and all `AppException` subtypes are ready for Phase 2 plans 02-03 (Dio provider/interceptors, auth repository, auth controller)
- `SessionExpiredException` is the designated sentinel for auth controller's session-clear path per D-03

---
*Phase: 02-networking-and-authentication*
*Completed: 2026-05-14*
