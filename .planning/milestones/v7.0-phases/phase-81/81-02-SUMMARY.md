---
phase: 81
plan: "02"
subsystem: expenses
tags: [repository, controllers, state-notifier, riverpod, expenses]
dependency_graph:
  requires:
    - lib/features/expenses/models/expenses_models.dart
    - lib/core/api/expenses_api_paths.dart
  provides:
    - lib/features/expenses/data/expenses_repository.dart
    - lib/features/expenses/data/wallet_list_controller.dart
    - lib/features/expenses/data/wallet_detail_controller.dart
    - lib/features/expenses/data/wallet_form_controller.dart
    - lib/features/expenses/data/category_list_controller.dart
    - lib/features/expenses/data/category_form_controller.dart
  affects:
    - all subsequent 81-xx plans (UI screens in plans 03 and 04)
tech_stack:
  added: []
  patterns:
    - "_guard pattern with DioExceptionType.cancel re-throw and ApiErrorMapper.map"
    - "StateNotifierProvider.family with nullable String key for create/edit form controllers"
    - "CancelToken lifecycle via ref.onDispose(cancelToken.cancel) on all 5 providers"
    - "Optimistic delete: remove from state, reinsert on error with original index"
key_files:
  created:
    - lib/features/expenses/data/expenses_repository.dart
    - lib/features/expenses/data/wallet_list_controller.dart
    - lib/features/expenses/data/wallet_detail_controller.dart
    - lib/features/expenses/data/wallet_form_controller.dart
    - lib/features/expenses/data/category_list_controller.dart
    - lib/features/expenses/data/category_form_controller.dart
    - test/features/expenses/wallet_list_controller_test.dart
  modified:
    - lib/core/api/expenses_api_paths.dart
decisions:
  - "PATCH not PUT for wallet/category update — matches REST partial-update semantics"
  - "saveCreate/saveEdit as separate methods (not overloads) to avoid Dart method signature conflicts"
  - "CategoryListController.delete is optimistic: removes immediately, reinserts at original index on error"
  - "walletFormControllerProvider key is String? — null=create, non-null=edit (wallet id)"
  - "categoryFormControllerProvider key is String? — null=create, non-null=edit (category id)"
metrics:
  duration: "~12 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 7
  files_modified: 1
---

# Phase 81 Plan 02: Expenses Foundation — Repository + Controllers Summary

**One-liner:** ExpensesRepository with 12 _guard-wrapped methods, five StateNotifier controllers (list/detail/form for wallets and list/form for categories) with CancelToken lifecycle and family providers for detail/form scopes.

## Tasks Completed

| # | Name | Commit | Key files |
|---|------|--------|-----------|
| 1 | ExpensesRepository + WalletListController (with tests) | `d79718f` | expenses_repository.dart, wallet_list_controller.dart, wallet_list_controller_test.dart, expenses_api_paths.dart |
| 2 | Detail/form controllers (wallet + category) | `54769f8` | wallet_detail_controller.dart, wallet_form_controller.dart, category_list_controller.dart, category_form_controller.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Restored wallet/category API paths lost in wave-1 merge conflict**
- **Found during:** Task 1 — expenses_api_paths.dart was missing wallet/category path constants
- **Issue:** Commit `91c371b` (wave-1 merge conflict resolution) accidentally removed 20 lines of wallet/category path constants from `expenses_api_paths.dart`, leaving only the original stub paths
- **Fix:** Restored all 6 wallet/category path constants (wallets, wallet(id), walletArchive(id), walletUnarchive(id), categories, category(id))
- **Files modified:** `lib/core/api/expenses_api_paths.dart`
- **Commit:** `d79718f` (included in same task commit)

## Verification Results

- `flutter test test/features/expenses/wallet_list_controller_test.dart` — 3/3 tests pass
- `flutter test test/features/expenses/expenses_models_test.dart` — 6/6 tests pass (regression: green)
- `flutter test test/app_smoke_test.dart` — 3/3 tests pass (no breaking imports)
- `flutter analyze lib/features/expenses/data/` — No issues found

## Known Stubs

None — this plan creates data layer only (repository, controllers). No UI or data-wiring stubs.

## Threat Flags

None — no new network endpoints introduced. All paths go through ExpensesApiPaths static helpers (T-81-02 mitigated). CancelToken disposed via ref.onDispose in all 5 providers (T-81-03 mitigated).

## Self-Check: PASSED

- [x] `lib/features/expenses/data/expenses_repository.dart` — FOUND
- [x] `lib/features/expenses/data/wallet_list_controller.dart` — FOUND
- [x] `lib/features/expenses/data/wallet_detail_controller.dart` — FOUND
- [x] `lib/features/expenses/data/wallet_form_controller.dart` — FOUND
- [x] `lib/features/expenses/data/category_list_controller.dart` — FOUND
- [x] `lib/features/expenses/data/category_form_controller.dart` — FOUND
- [x] `test/features/expenses/wallet_list_controller_test.dart` — FOUND
- [x] Commit `d79718f` — FOUND
- [x] Commit `54769f8` — FOUND
