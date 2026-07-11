---
phase: "83"
plan: "02"
subsystem: expenses
tags: [budgets, riverpod, go-router, flutter, l10n]
dependency_graph:
  requires:
    - "83-01"  # BudgetOut/BudgetCreate/BudgetUpdate models + repository budget methods
  provides:
    - budgetListControllerProvider
    - budgetFormControllerProvider
    - ExpensesBudgetListScreen
    - ExpensesBudgetFormScreen
    - ExpensesBudgetDetailScreen
    - expenses/budgets/* routes
  affects:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_localizations.dart (regenerated)
tech_stack:
  added: []
  patterns:
    - StateNotifierProvider (no family) for global budget list
    - StateNotifierProvider.family<String?> for budget form (null=create, id=edit)
    - LinearProgressIndicator with HoomiColors.success/warning/danger thresholds
    - GoRouter nested routes: budgets/create/:budgetId/:budgetId/edit
key_files:
  created:
    - lib/features/expenses/data/budget_list_controller.dart
    - lib/features/expenses/data/budget_form_controller.dart
    - lib/features/expenses/ui/expenses_budget_list_screen.dart
    - lib/features/expenses/ui/expenses_budget_form_screen.dart
    - lib/features/expenses/ui/expenses_budget_detail_screen.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "BudgetListScreen uses ConsumerWidget (not ConsumerStatefulWidget) — list state fully driven by provider, no local state needed"
  - "T-83-06 mitigated: ratio = budget.limit > 0 ? currentAmount / limit : 0.0 guards division by zero"
  - "T-83-04/05 mitigated: _validate() rejects limit <= 0 and alertThreshold outside (0, 1]"
  - "dart format run on all 4 modified files after writing"
  - "Build runner + flutter gen-l10n required before analyzer passes — budget l10n keys added in Plan 83-01 but AppLocalizations not regenerated until this plan"
metrics:
  duration: "~15 minutes"
  completed: "2026-06-21"
  tasks_completed: 2
  tasks_total: 2
  files_created: 5
  files_modified: 4
---

# Phase 83 Plan 02: Budget Screens Summary

BudgetListController + BudgetFormController (Riverpod StateNotifier) + three Budget screens (List/Form/Detail) with LinearProgressIndicator thresholds + GoRouter wiring.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | BudgetListController + BudgetFormController | 0818bd9 |
| 2 | Budget screens (List, Form, Detail) + app_router routes | bb341d8 |

## What Was Built

### Controllers (Task 1)

**`budget_list_controller.dart`** — `StateNotifierProvider<BudgetListController, BudgetListState>` (no family key — budgets are global). State: `{status, budgets, error}`. Methods: `load()`, `delete(id)` (optimistic remove with reload-on-error fallback).

**`budget_form_controller.dart`** — `StateNotifierProvider.family<BudgetFormController, AsyncValue<void>, String?>` (null = create, non-null = edit budgetId). Methods: `saveCreate(BudgetCreate)`, `saveEdit(String id, BudgetUpdate)`.

### Screens (Task 2)

**`expenses_budget_list_screen.dart`** — `ConsumerWidget`. Watches `budgetListControllerProvider`. Switch on status (loading/error/empty/loaded). Each tile shows category id, period Chip, LinearProgressIndicator with HoomiColors thresholds. Long-press opens delete confirmation sheet.

**`expenses_budget_form_screen.dart`** — `ConsumerStatefulWidget`. Fields: category dropdown (from categoryListControllerProvider), period dropdown (monthly/weekly/custom), limit TextFormField, alertThreshold TextFormField, start/end date pickers. `_validate()` enforces limit > 0 and alertThreshold in (0, 1]. After save, triggers `budgetListControllerProvider.notifier.load()`.

**`expenses_budget_detail_screen.dart`** — `ConsumerWidget`. Reads budget via `budgetListControllerProvider.select(...)`. Progress bar: `ratio = limit > 0 ? currentAmount / limit : 0.0`; color: `ratio >= 1.0 → danger, >= 0.75 → warning, else success`. Delete confirmation sheet with `context.pop()` after success.

### Routes (Task 2)

Added to `app_router.dart`:
```
expenses/budgets               → ExpensesBudgetListScreen
expenses/budgets/create        → ExpensesBudgetFormScreen(budgetId: null)
expenses/budgets/:budgetId     → ExpensesBudgetDetailScreen
expenses/budgets/:budgetId/edit → ExpensesBudgetFormScreen(budgetId: id)
```

`AppRoutes` helpers added:
- `expensesBudgetList()` → `/expenses/budgets`
- `expensesBudgetCreate()` → `/expenses/budgets/create`
- `expensesBudgetDetail(id)` → `/expenses/budgets/$id`
- `expensesBudgetEdit(id)` → `/expenses/budgets/$id/edit`

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Run flutter gen-l10n before analyze**
- **Found during:** Task 2 analyzer run
- **Issue:** Budget l10n keys existed in ARB files (added in Plan 83-01) but `AppLocalizations` class had not been regenerated. All `l10n.expensesBudget*` calls produced `undefined_getter` errors.
- **Fix:** Ran `flutter pub run build_runner build` then `flutter gen-l10n` to regenerate the localization class.
- **Files modified:** `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_en.dart`, `lib/l10n/app_localizations_ar.dart`

**2. [Rule 1 - Bug] radiusSm constant does not exist in HoomiSpacing**
- **Found during:** Task 2 implementation
- **Issue:** Plan specified `BorderRadius.circular(HoomiSpacing.radiusSm)` but `HoomiSpacing` only defines `radiusMd`, `radiusLg`, `radiusXl`.
- **Fix:** Replaced `radiusSm` with `radiusMd` in both list and detail screens.

**3. [Rule 1 - Bug] expensesBudgetProgressOf/Label use positional args, not named**
- **Found during:** Task 2 analyzer run
- **Issue:** Plan showed `expensesBudgetProgressOf(current: ..., limit: ...)` but generated method signature is `expensesBudgetProgressOf(String current, String limit)` (positional).
- **Fix:** Changed to positional call: `expensesBudgetProgressOf(current.toStringAsFixed(2), limit.toStringAsFixed(2))`.

## Known Stubs

| Stub | File | Reason |
|------|------|--------|
| `budget.categoryId` shown as display text | `expenses_budget_list_screen.dart`, `expenses_budget_detail_screen.dart` | Category name resolver (fetching CategoryOut by id) is out of scope for this plan per plan spec: "use budget.categoryId as fallback text until categories are loaded — a full category resolver is out of scope for this plan" |

## Threat Flags

None — no new network endpoints, auth paths, or schema changes beyond the plan's defined threat model.

## Self-Check

### Files exist:
- `lib/features/expenses/data/budget_list_controller.dart` — FOUND
- `lib/features/expenses/data/budget_form_controller.dart` — FOUND
- `lib/features/expenses/ui/expenses_budget_list_screen.dart` — FOUND
- `lib/features/expenses/ui/expenses_budget_form_screen.dart` — FOUND
- `lib/features/expenses/ui/expenses_budget_detail_screen.dart` — FOUND

### Commits exist:
- `0818bd9` — Task 1 (controllers)
- `bb341d8` — Task 2 (screens + routes)

### Analyzer: zero errors across all 5 files + app_router.dart

## Self-Check: PASSED
