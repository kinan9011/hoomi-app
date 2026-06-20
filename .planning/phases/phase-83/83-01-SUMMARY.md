---
phase: "83"
plan: "01"
subsystem: expenses
tags: [data-layer, models, api-paths, repository, l10n]
dependency_graph:
  requires: []
  provides:
    - BudgetPeriod enum + BudgetCreate/Update/Out models
    - RecurringSchedule enum + RecurringRuleCreate/Update/Out models
    - DebtDirection enum + DebtCreate/Update/Out models
    - FinanceEventCreate/Update/Out models
    - ExpensesApiPaths budget/recurringRule/debt/event path constants
    - ExpensesRepository 25 new CRUD + action methods
    - 140+ l10n keys in app_en.arb and app_ar.arb
  affects:
    - lib/features/expenses/models/expenses_models.dart
    - lib/core/api/expenses_api_paths.dart
    - lib/features/expenses/data/expenses_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
tech_stack:
  added: []
  patterns:
    - "@freezed with @JsonKey and @Default annotations"
    - "_guard-wrapped Dio repository methods"
    - "ARB l10n with placeholder metadata"
key_files:
  created: []
  modified:
    - lib/features/expenses/models/expenses_models.dart
    - lib/features/expenses/models/expenses_models.freezed.dart
    - lib/features/expenses/models/expenses_models.g.dart
    - lib/core/api/expenses_api_paths.dart
    - lib/features/expenses/data/expenses_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "Used @JsonValue on plain Dart enums (not @freezed) for BudgetPeriod, RecurringSchedule, DebtDirection — matching existing TransactionType pattern"
  - "settleDebt / pauseRecurringRule post empty body ({}) and return server-confirmed Out objects to prevent client-side state tampering (T-83-02)"
  - "linkTransactionToEvent uses POST to eventTransaction path with empty body; unlink uses DELETE — symmetric REST pattern"
metrics:
  duration: "~5 min"
  completed: "2026-06-20T23:36:13Z"
  tasks_completed: 2
  files_changed: 7
---

# Phase 83 Plan 01: Expenses Planning Data Layer Summary

Data contracts for all 4 Phase 83 planning entities: 4 enums, 12 @freezed models, 16 API path constants/methods, 25 repository methods, and 140+ localization keys.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | 4 enums + 12 @freezed models in expenses_models.dart | f9bbcc4 |
| 2 | API paths + repository + l10n for all 4 entities | 2837855 |

## What Was Built

**Task 1 — expenses_models.dart (305 lines added):**
- `BudgetPeriod` enum (monthly/weekly/custom) + `BudgetCreate`, `BudgetUpdate`, `BudgetOut`
- `RecurringSchedule` enum (daily/weekly/monthly/yearly) + `RecurringRuleCreate`, `RecurringRuleUpdate`, `RecurringRuleOut`
- `DebtDirection` enum (iOwe/owedToMe) + `DebtCreate`, `DebtUpdate`, `DebtOut`
- `FinanceEventCreate`, `FinanceEventUpdate`, `FinanceEventOut`
- All DateTime fields use `_nullableDateTimeFromJson`/`_nullableDateTimeToJson` helpers

**Task 2 — API paths, repository, l10n:**
- `ExpensesApiPaths`: 12 new members — `budgets`, `budget(id)`, `recurringRules`, `recurringRule(id)`, `recurringRulePause(id)`, `debts`, `debt(id)`, `debtSettle(id)`, `events`, `event(id)`, `eventTransactions(eventId)`, `eventTransaction(eventId, txId)`
- `ExpensesRepository`: 25 new `_guard`-wrapped methods across 4 sections (Budgets: 5, Recurring Rules: 6, Debts: 6, Finance Events: 8)
- `app_en.arb`: ~140 new keys across `expensesBudget*`, `expensesRecurring*`, `expensesDebt*`, `expensesEvent*` namespaces
- `app_ar.arb`: matching Arabic translations for all new keys
- `build_runner` regenerated `expenses_models.freezed.dart` + `expenses_models.g.dart`

## Deviations from Plan

None — plan executed exactly as written.

## Verification

```
flutter analyze lib/features/expenses/models/ lib/core/api/expenses_api_paths.dart lib/features/expenses/data/expenses_repository.dart
# No issues found!
```

build_runner ran clean with 3 outputs written (freezed + g + combining).

## Known Stubs

None — data layer only, no UI.

## Threat Flags

No new threat surface beyond what was declared in the plan's threat model.

## Self-Check: PASSED

- lib/features/expenses/models/expenses_models.dart: FOUND
- lib/core/api/expenses_api_paths.dart: FOUND
- lib/features/expenses/data/expenses_repository.dart: FOUND
- lib/l10n/app_en.arb: FOUND
- lib/l10n/app_ar.arb: FOUND
- Commit f9bbcc4: FOUND
- Commit 2837855: FOUND
