---
phase: 64-subscription-tracker-models-data
plan: "01"
subsystem: subscription-tracker
tags: [models, freezed, api-paths, codegen]
dependency_graph:
  requires: []
  provides:
    - SubscriptionTrackerApiPaths (lib/core/api/subscription_tracker_api_paths.dart)
    - TrackedSubscriptionCreate/Update/Out Freezed models
    - SubscriptionTrackerStats + CategoryTotal + CurrencyTotal + MonthlySpend
    - TrackedSubscriptionQuery (plain Dart)
  affects:
    - Plan 64-02 (repository + controllers consume these models and paths)
tech_stack:
  added: []
  patterns:
    - Freezed + json_serializable for typed immutable DTOs
    - _nullableDateTimeFromJson to sanitize Go zero-value DateTime strings
    - _doubleFromJson/_nullableDoubleFromJson for safe num/String->double conversion
    - abstract final class for API path constants (same pattern as printing module)
key_files:
  created:
    - lib/core/api/subscription_tracker_api_paths.dart
    - lib/features/subscription_tracker/models/subscription_tracker_models.dart
    - lib/features/subscription_tracker/models/subscription_tracker_models.freezed.dart
    - lib/features/subscription_tracker/models/subscription_tracker_models.g.dart
  modified: []
decisions:
  - Added _nullableDoubleFromJson helper for TrackedSubscriptionUpdate.amount (double? field incompatible with non-nullable _doubleToJson)
metrics:
  duration: ~8 minutes
  completed: 2026-05-22T09:46:55Z
  tasks_completed: 2
  files_created: 4
---

# Phase 64 Plan 01: Subscription Tracker API Paths and Freezed Models Summary

**One-liner:** Freezed DTOs + API path constants for the Subscription Tracker module matching Go backend JSON contract with zero-value DateTime and nullable double handling.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create API path constants | 8f0b52f | lib/core/api/subscription_tracker_api_paths.dart |
| 2 | Create Freezed models and run build_runner | f23641d | lib/features/subscription_tracker/models/*.dart (3 files) |

## What Was Built

### Task 1: SubscriptionTrackerApiPaths
- `abstract final class SubscriptionTrackerApiPaths` with 10 static members
- 5 collection constants: `subscriptions`, `categories`, `stats`, `upcoming`, `monthlyHistory`
- 5 parameterized methods: `subscription(id)`, `cancel(id)`, `reactivate(id)`, `pause(id)`, `resume(id)`
- Covers all 13 backend endpoints

### Task 2: Freezed Models
- 8 Freezed classes covering all Go backend DTOs:
  - `TrackedSubscriptionCreate` — 16 fields
  - `TrackedSubscriptionUpdate` — same fields all nullable
  - `TrackedSubscriptionOut` — 23 fields including all computed/lifecycle fields
  - `TrackedSubscriptionPauseInput` — 1 nullable DateTime field
  - `SubscriptionTrackerStats` — 8 fields with nested `TrackedSubscriptionOut?` and lists
  - `CategoryTotal`, `CurrencyTotal`, `MonthlySpend` — breakdown DTOs
- `TrackedSubscriptionQuery` plain Dart class for server-side filtering
- Serialization helpers: `_nullableDateTimeFromJson` (handles Go zero-value `0001-01-01T00:00:00Z`), `_doubleFromJson`, `_nullableDoubleFromJson`, `_doubleToJson`, `_nullableDoubleToJson`
- build_runner generated `.freezed.dart` and `.g.dart` successfully
- `flutter analyze` reports 0 errors for subscription_tracker files

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Added _nullableDoubleFromJson for TrackedSubscriptionUpdate.amount**
- **Found during:** Task 2 (build_runner run)
- **Issue:** `TrackedSubscriptionUpdate.amount` is `double?` but `_doubleToJson` signature is `Object Function(double)` — incompatible with nullable field
- **Fix:** Added `_nullableDoubleFromJson` / `_nullableDoubleToJson` helpers; applied to `amount` field in Update class
- **Files modified:** `subscription_tracker_models.dart`
- **Commit:** f23641d (included in same task commit)

## Known Stubs

None — these are pure data model files with no UI or placeholder content.

## Threat Flags

None — no new network endpoints or auth paths introduced. API path constants are configuration, not implementation.

## Self-Check: PASSED

- lib/core/api/subscription_tracker_api_paths.dart: FOUND
- lib/features/subscription_tracker/models/subscription_tracker_models.dart: FOUND
- lib/features/subscription_tracker/models/subscription_tracker_models.freezed.dart: FOUND
- lib/features/subscription_tracker/models/subscription_tracker_models.g.dart: FOUND
- Commit 8f0b52f: FOUND
- Commit f23641d: FOUND
- @freezed count = 8: PASSED
- TrackedSubscriptionOut.nextPayment typed as TrackedSubscriptionOut?: PASSED
- flutter analyze 0 errors on subscription_tracker files: PASSED
