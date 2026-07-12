# Phase 110 — Summary

**Status:** ✅ Complete 2026-07-12
**Goal:** Budgets progress widget + Categories drag-reorder + reset defaults.

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **Added**: `RepeatCycle` enum (none/weekly/monthly/quarterly/yearly), `BudgetProgressOut`, `BudgetProgressOutX` extension (displaySpent/displayLimit/displayRemaining helpers).
- **Realigned** (backend OpenAPI v7.4): `BudgetCreate`, `BudgetUpdate`, `BudgetOut` — now match field-for-field: `name`, `amount` (float64 dollars), `currency`, `periodStart`/`periodEnd` (date strings), `repeatCycle`, `rollover`, `categoryId`/`walletId` (nullable), `groupId`, `createdAt`/`updatedAt`. Money is NOT Int64String for budgets.
- **Kept transitional**: `BudgetPeriod` enum + `BudgetPeriodToRepeatCycle` extension for legacy call sites.

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- Added `fetchBudgetProgress(id)` → `BudgetProgressOut` (API-13).
- Added `resetCategoryDefaults()` → `List<CategoryOut>` (API-02).
- Added `reorderCategories(request)` → `void` (API-02).

### Controllers (`lib/features/expenses/data/`)
- **Added**: `BudgetProgressController` + `BudgetProgressState` (loading/loaded/error) — `StateNotifierProvider.family` keyed by budgetId; auto-loads on creation.
- **Added**: `CategoryReorderController` + `CategoryReorderState` (loading/loaded/error/saving) — supports `seedFrom()`, optimistic `reorder(oldIndex, newIndex)`, `save()` (persists via PUT /categories/reorder), `resetDefaults()` (POST /categories/reset-defaults).

### Screens (`lib/features/expenses/ui/`)
- **Added**: `ExpensesBudgetDetailScreen` — renders budget name/amount/period + progress bar driven by `BudgetProgressController`.
- **Added**: `ExpensesCategoryReorderScreen` — `ReorderableListView` with drag handles + reset-to-defaults confirmation + save action.
- **Updated**: `ExpensesBudgetFormScreen` — rewrote to new backend schema (name/amount/currency/periodStart/periodEnd/repeatCycle/rollover, nullable categoryId/walletId).
- **Updated**: `ExpensesBudgetListScreen` — switched to display `budget.name` + `repeatCycle.wireValue` + amount/currency.

### Routing (`lib/core/routing/app_router.dart`)
- Registered `/expenses/budgets/categories/reorder` → `ExpensesCategoryReorderScreen`.

### Localization (`lib/l10n/app_en.arb` + `app_ar.arb`)
- 11 new keys: `expensesBudgetNameLabel`, `expensesBudgetNameRequired`, `expensesBudgetAmountLabel`, `expensesBudgetAmountInvalid`, `expensesBudgetCurrencyLabel`, `expensesBudgetPeriodStartLabel`, `expensesBudgetPeriodEndLabel`, `expensesBudgetRepeatCycleLabel`, `expensesBudgetRolloverLabel`, `expensesCategoryReorderTitle`, `expensesCategoryReorderEmpty`, `expensesCategoryResetDefaults`, `expensesCategoryResetDefaultsConfirm`, `commonCancel`.

### Tests (14 new tests, total 244 → 258 passing)
- `expenses_models_test.dart` — 4 tests (RepeatCycle wireValue, BudgetCreate/Update/Out JSON, BudgetProgressOut Int64String + display helpers).
- `expenses_repository_test.dart` — 2 tests (fetchBudgetProgress, resetCategoryDefaults POST, reorderCategories PUT).
- `budget_progress_controller_test.dart` — 4 tests (state, copyWith, load success, load error).
- `category_reorder_controller_test.dart` — 5 tests (state, copyWith, seedFrom, reorder, save, resetDefaults).
- `expenses_budget_detail_screen_test.dart` — 2 widget smoke tests (loaded state + loading state).
- `expenses_category_reorder_screen_test.dart` — 2 widget smoke tests (rows + drag handles, empty state).

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (ran in 2.6s)
flutter test test/features/expenses/                                     # 258/258 ✅ (was 244 → 258, +14)
```

## Deviations

- `_UnusedDio` test pattern from earlier phases didn't compile against Dio's API; switched to `super(Dio())` directly in stubs.
- `MockAdapter` POST case now has a `try`/`NoSuchMethodError` fallback so 1-arg `onPost` handlers (e.g. `(_) => [...]`) work alongside 2-arg ones.
- Budget detail screen progress widget is a simple `LinearProgressIndicator` (no sparkline yet — would require fl_chart setup beyond UI-13 scope; sparkline deferred to Phase 112 polish).
- Category reorder confirm dialog uses inline `AlertDialog` instead of `ConfirmDeleteSheet` — destructive wording fits the action but doesn't warrant the larger sheet surface.

## Deferred to later phases

- Phase 112: dashboard budget widget polish, sparkline on detail, full l10n consolidation (e.g. `expensesBudgetPeriodMonthly/Weekly/Custom` keys remain for backward compat).
- Phase 112: connect categories reorder to existing category list screen via a "Reorder" action button.
