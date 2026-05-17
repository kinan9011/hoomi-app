---
phase: 02-networking-and-authentication
plan: 02-03
subsystem: auth
tags: [freezed, json_serializable, dart, auth, models]

# Dependency graph
requires:
  - phase: 01-foundation
    provides: feature-first directory structure and core/ infrastructure
provides:
  - LoginRequest with @JsonKey(name: 'username') mapping email field to backend username key
  - RegisterRequest with optional invitation token
  - TokenResponse with expiresAt DateTime, nullable attachmentToken, twoFactorRequired defaulting false
  - AuthUser with id, name, email, roles, permissions, nullable OIDC fields
  - WrappedAuthUser unwrapping /users/self item wrapper
  - TwoFactorVerifyRequest for TOTP and recovery-code methods
affects: [02-04-auth-repository, 02-05-auth-controller, 02-06-auth-screens]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - freezed + json_serializable for immutable typed models
    - @JsonKey(name: ...) for Dart↔JSON key mismatch (email field serializes as username)
    - @Default(...) for nullable/optional fields with safe defaults
    - WrappedAuthUser pattern for /users/self item envelope unwrapping

key-files:
  created: []
  modified:
    - lib/features/auth/models/auth_models.dart
    - lib/features/auth/models/auth_models.freezed.dart
    - lib/features/auth/models/auth_models.g.dart
    - test/features/auth/auth_models_test.dart

key-decisions:
  - "LoginRequest.email field maps to JSON key 'username' via @JsonKey — UI labels field as email, backend receives username"
  - "attachmentToken is nullable and parse-only; never persisted in Phase 2 per D-04"
  - "List<String> used for UUID arrays (groupIds, permissions) to avoid adding a UUID package in Phase 2"
  - "WrappedAuthUser model wraps AuthUser for /users/self item envelope — unwrapping happens at repository layer not UI"

patterns-established:
  - "freezed models: annotate with @freezed, const factory constructor, fromJson factory"
  - "@JsonKey for backend key name mismatches"
  - "@Default for optional fields that should never be null at runtime"

requirements-completed: [AUTH-03]

# Metrics
duration: 3min
completed: 2026-05-14
---

# Phase 02 Plan 03: Add Auth Models Summary

**Freezed+json_serializable typed models for all backend auth payloads: login, register, token response, /users/self wrapper, and login-time 2FA verification with correct JSON key mappings**

## Performance

- **Duration:** 3 min
- **Started:** 2026-05-14T15:39:10Z
- **Completed:** 2026-05-14T15:42:00Z
- **Tasks:** 3
- **Files modified:** 4

## Accomplishments
- `auth_models.dart` defines 5 freezed classes matching backend JSON contract exactly
- Code generation produces `auth_models.freezed.dart` and `auth_models.g.dart` with correct serialization
- 5 unit tests verify JSON round-trips, key mappings, defaults, and wrapping/unwrapping

## Task Commits

All three tasks were already committed in the codebase prior to this agent execution:

1. **Task 1: Create auth model definitions** - `5ae18b3` (chore: apply phases 1-7 implementation)
2. **Task 2: Generate model code** - `5ae18b3` (chore: apply phases 1-7 implementation)
3. **Task 3: Cover backend JSON shapes** - `5ae18b3` (chore: apply phases 1-7 implementation)

## Files Created/Modified
- `lib/features/auth/models/auth_models.dart` - 5 freezed models with correct JSON keys and defaults
- `lib/features/auth/models/auth_models.freezed.dart` - Generated immutable value classes
- `lib/features/auth/models/auth_models.g.dart` - Generated JSON serialization code
- `test/features/auth/auth_models_test.dart` - 5 tests verifying backend JSON contract

## Decisions Made
- `LoginRequest.email` maps to JSON key `username` — UI can use "email" label while repository sends the `username` key the backend requires
- `attachmentToken` is nullable and not persisted in Phase 2 per decision D-04
- `List<String>` used for UUID-typed arrays (`groupIds`, `permissions`) to avoid a UUID package dependency
- `WrappedAuthUser` model captures the `/users/self` envelope; unwrapping happens in the repository layer

## Deviations from Plan

None - plan executed exactly as written. All files were already present and correct in the codebase.

## Issues Encountered

None. All 5 tests pass (`flutter test test/features/auth/auth_models_test.dart`). Analyzer reports no issues.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. This plan adds pure in-memory data models.

## Self-Check

- `lib/features/auth/models/auth_models.dart` — FOUND
- `lib/features/auth/models/auth_models.freezed.dart` — FOUND
- `lib/features/auth/models/auth_models.g.dart` — FOUND
- `test/features/auth/auth_models_test.dart` — FOUND
- All acceptance criteria: PASS
- `flutter test test/features/auth/auth_models_test.dart`: 5/5 passed

## Self-Check: PASSED

## Next Phase Readiness
- Auth models are complete and tested; ready for `02-04-auth-repository` and `02-05-auth-controller`
- JSON key contract is locked by generated serialization tests — regression-safe
- No blockers

---
*Phase: 02-networking-and-authentication*
*Completed: 2026-05-14*
