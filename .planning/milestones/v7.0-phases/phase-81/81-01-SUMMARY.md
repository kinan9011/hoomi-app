---
phase: 81
plan: "01"
subsystem: expenses
tags: [models, freezed, l10n, api-paths]
dependency_graph:
  requires: []
  provides:
    - lib/features/expenses/models/expenses_models.dart
    - lib/core/api/expenses_api_paths.dart
    - l10n expenses keys (76)
  affects:
    - all subsequent 81-xx plans (repository, controllers, UI)
tech_stack:
  added: []
  patterns:
    - "@freezed Create/Update/Out triad with @JsonKey snake_case mapping"
    - "_nullableDateTimeFromJson with zero-date guard (copied from utilities_models.dart)"
key_files:
  created:
    - lib/features/expenses/models/expenses_models.dart
    - lib/features/expenses/models/expenses_models.freezed.dart
    - lib/features/expenses/models/expenses_models.g.dart
    - test/features/expenses/expenses_models_test.dart
  modified:
    - lib/core/api/expenses_api_paths.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "@JsonKey(name: 'is_archived') on WalletOut.isArchived — snake_case backend field"
  - "@JsonKey(name: 'parent_id') on CategoryOut/Create/Update.parentId — snake_case backend field"
  - "@JsonKey(name: 'transaction_count') on CategoryOut.transactionCount — snake_case backend field"
metrics:
  duration: "~18 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 4
  files_modified: 5
---

# Phase 81 Plan 01: Expenses Foundation — Models, API Paths, L10n Summary

**One-liner:** @freezed WalletOut/CategoryOut triads with snake_case JsonKey mapping, 76 l10n keys (ICU plural for child count), and extended ExpensesApiPaths.

## Tasks Completed

| # | Name | Commit | Key files |
|---|------|--------|-----------|
| 1 | @freezed models triad + API paths extension | `576565d` | expenses_models.dart, expenses_api_paths.dart, expenses_models_test.dart |
| 2 | Add all 76 l10n keys to app_en.arb and app_ar.arb | `474b8c5` | app_en.arb, app_ar.arb |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Added @JsonKey(name:) for snake_case backend fields**
- **Found during:** Task 1 — tests failed after first build_runner run
- **Issue:** `is_archived`, `parent_id`, and `transaction_count` are snake_case in JSON but camelCase in Dart; freezed does not auto-map these without explicit `@JsonKey(name:)` annotations
- **Fix:** Added `@JsonKey(name: 'is_archived')` on `WalletOut.isArchived`, `@JsonKey(name: 'parent_id')` on `CategoryOut/Create/Update.parentId`, `@JsonKey(name: 'transaction_count')` on `CategoryOut.transactionCount`
- **Files modified:** `lib/features/expenses/models/expenses_models.dart`
- **Commit:** `576565d` (included in same task commit after fix + retest)

## Verification Results

- `flutter test test/features/expenses/expenses_models_test.dart` — 6/6 tests pass
- `flutter pub run build_runner build --delete-conflicting-outputs` — 0 errors, expenses_models.freezed.dart + .g.dart generated
- `grep -c "expensesWalletsTitle" lib/l10n/app_en.arb` — returns 1
- `grep -c "expensesCategoryChildCount" lib/l10n/app_ar.arb` — returns 2 (key + @-metadata)
- `flutter analyze lib/features/expenses/models/ lib/core/api/expenses_api_paths.dart` — No issues found

## Known Stubs

None — this plan creates data contracts only (models, API paths, l10n). No UI or data-wiring stubs.

## Threat Flags

None — no new network endpoints or trust boundaries introduced. JSON deserialization uses `DateTime.tryParse` / `DateTime.parse` with null-guard; invalid date strings return null per the existing `_nullableDateTimeFromJson` implementation.

## Self-Check: PASSED

- [x] `lib/features/expenses/models/expenses_models.dart` — FOUND
- [x] `lib/features/expenses/models/expenses_models.freezed.dart` — FOUND
- [x] `lib/features/expenses/models/expenses_models.g.dart` — FOUND
- [x] `test/features/expenses/expenses_models_test.dart` — FOUND
- [x] `lib/core/api/expenses_api_paths.dart` — FOUND (extended)
- [x] Commit `576565d` — FOUND
- [x] Commit `474b8c5` — FOUND
