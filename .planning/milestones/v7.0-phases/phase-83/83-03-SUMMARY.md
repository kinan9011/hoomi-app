---
phase: "83"
plan: "03"
subsystem: expenses
status: complete
tags: [expenses, recurring-rules, debts, controllers, screens, routing]
dependency_graph:
  requires:
    - 83-01 (models: RecurringRuleOut, DebtOut, enums)
    - 83-02 (budget controllers/screens pattern established)
  provides:
    - recurringRuleListControllerProvider
    - recurringRuleFormControllerProvider
    - debtListControllerProvider
    - debtFormControllerProvider
    - ExpensesRecurringRuleListScreen
    - ExpensesRecurringRuleFormScreen
    - ExpensesRecurringRuleDetailScreen
    - ExpensesDebtListScreen
    - ExpensesDebtFormScreen
    - ExpensesDebtDetailScreen
  affects:
    - lib/core/routing/app_router.dart (8 new routes + AppRoutes helpers)
tech_stack:
  added: []
  patterns:
    - in-place state replacement (togglePause / settle via list.map)
    - settlement confirmation bottom sheet (_SettleConfirmSheet via showModalBottomSheet<bool>)
    - StateNotifierProvider.family<Controller, AsyncValue<void>, String?> for forms
key_files:
  created:
    - lib/features/expenses/data/recurring_rule_list_controller.dart
    - lib/features/expenses/data/recurring_rule_form_controller.dart
    - lib/features/expenses/data/debt_list_controller.dart
    - lib/features/expenses/data/debt_form_controller.dart
    - lib/features/expenses/ui/expenses_recurring_rule_list_screen.dart
    - lib/features/expenses/ui/expenses_recurring_rule_form_screen.dart
    - lib/features/expenses/ui/expenses_recurring_rule_detail_screen.dart
    - lib/features/expenses/ui/expenses_debt_list_screen.dart
    - lib/features/expenses/ui/expenses_debt_form_screen.dart
    - lib/features/expenses/ui/expenses_debt_detail_screen.dart
  modified:
    - lib/core/routing/app_router.dart
decisions:
  - Recurring rule type dropdown restricted to income/expense only (T-83-09); transfer types excluded
  - Settlement uses _SettleConfirmSheet bottom sheet before API call (T-83-08); no optimistic update
  - Delete action disabled (null onPressed) when debt.isPaid == true (T-83-10)
  - Used generic l10n.cancel for delete cancel buttons (no plan-specific expensesRecurringDeleteCancel/expensesDebtDeleteCancel keys existed)
  - togglePause returns RecurringRuleOut and replaces in-place; settle returns DebtOut with isPaid: true
metrics:
  duration: ~25 minutes
  completed: "2026-06-20"
  tasks_completed: 2
  tasks_total: 2
  files_created: 10
  files_modified: 1
---

# Phase 83 Plan 03: Recurring Rules + Debt Screens Summary

4 controllers + 6 screens + route registrations for recurring transaction scheduling (pause/resume) and debt tracking (settlement confirmation).

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Create 4 controllers | 970bb91 | recurring_rule_list/form, debt_list/form controllers |
| 2 | Create 6 screens + wire routes | dad0769 | 6 UI screens + app_router.dart |

## What Was Built

### Controllers (Task 1)

**recurring_rule_list_controller.dart**
- `RecurringRuleListController` (StateNotifierProvider, no family)
- `load()`, `delete(id)`, `togglePause(id)` — togglePause replaces matching entry in state.rules in-place
- Returns updated `RecurringRuleOut` from `repository.pauseRecurringRule(id)`

**recurring_rule_form_controller.dart**
- `RecurringRuleFormController` (StateNotifierProvider.family<..., String?>)
- `saveCreate(RecurringRuleCreate)` → `RecurringRuleOut`
- `saveEdit(id, RecurringRuleUpdate)` → `RecurringRuleOut`

**debt_list_controller.dart**
- `DebtListController` (StateNotifierProvider, no family)
- `load()`, `delete(id)`, `settle(id)` — settle replaces matching entry with isPaid: true
- Returns updated `DebtOut` from `repository.settleDebt(id)`

**debt_form_controller.dart**
- `DebtFormController` (StateNotifierProvider.family<..., String?>)
- `saveCreate(DebtCreate)` → `DebtOut`
- `saveEdit(id, DebtUpdate)` → `DebtOut`

### Screens (Task 2)

- **RecurringRuleListScreen**: Per-tile pause/resume IconButton, delete on long-press
- **RecurringRuleFormScreen**: Wallet/amount/type/category/schedule/payee/notes; type restricted to income+expense only
- **RecurringRuleDetailScreen**: Status chip + ElevatedButton (resume) / OutlinedButton (pause) toggle; delete sheet
- **DebtListScreen**: Direction chip, settled badge, long-press delete (disabled when settled)
- **DebtFormScreen**: SegmentedButton for direction, amount/currency/counterparty validation
- **DebtDetailScreen**: Settlement via `_SettleConfirmSheet` (showModalBottomSheet<bool>); delete disabled when isPaid

### Routes Added (app_router.dart)

```
/expenses/recurring-rules               → RecurringRuleListScreen
/expenses/recurring-rules/create        → RecurringRuleFormScreen(ruleId: null)
/expenses/recurring-rules/:ruleId       → RecurringRuleDetailScreen
/expenses/recurring-rules/:ruleId/edit  → RecurringRuleFormScreen(ruleId: id)
/expenses/debts                         → DebtListScreen
/expenses/debts/create                  → DebtFormScreen(debtId: null)
/expenses/debts/:debtId                 → DebtDetailScreen
/expenses/debts/:debtId/edit            → DebtFormScreen(debtId: id)
```

AppRoutes helpers added: `recurringRuleList/Create/Detail/Edit`, `debtList/Create/Detail/Edit`.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Missing l10n keys for delete cancel buttons**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** Plan referenced `l10n.expensesRecurringDeleteCancel` and `l10n.expensesDebtDeleteCancel` — neither key exists in ARB files
- **Fix:** Used generic `l10n.cancel` ("Cancel") which exists and is semantically correct
- **Files modified:** expenses_recurring_rule_list_screen.dart, expenses_recurring_rule_detail_screen.dart, expenses_debt_list_screen.dart, expenses_debt_detail_screen.dart
- **Commit:** dad0769

**2. [Rule 1 - Bug] Unused _scheduleError field**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** `_scheduleError` declared but never used — schedule dropdown cannot be invalid (always has a selected value)
- **Fix:** Removed the unused field; schedule is never in an invalid state
- **Files modified:** expenses_recurring_rule_form_screen.dart
- **Commit:** dad0769

### Pre-existing info-level issues (not caused by this plan)

The following `info` items existed before this plan and are present in committed files from Plan 02:
- `deprecated_member_use` for `DropdownButtonFormField(value:)` — same pattern used in expenses_budget_form_screen.dart, expenses_category_form_screen.dart
- `curly_braces_in_flow_control_structures` in app_router.dart line 206
- `unnecessary_underscores` in app_router.dart

None are errors or warnings — analyzer clean at error/warning level.

## Threat Model Coverage

| Threat | Status |
|--------|--------|
| T-83-07: Negative amount in DebtFormScreen | Mitigated — `_validate()` rejects amount <= 0 with `expensesDebtAmountInvalid` |
| T-83-08: Settle without confirmation | Mitigated — `_SettleConfirmSheet` returns bool; settle() only called when `confirmed == true` |
| T-83-09: Transfer type in recurring rule | Mitigated — dropdown shows only `income` and `expense` DropdownMenuItem entries |
| T-83-10: Delete settled debt | Mitigated — delete IconButton has `onPressed: null` when `debt.isPaid == true`; long-press in list also disabled |

## Known Stubs

None — all screens wire to real controllers and repository methods. No hardcoded empty data flows to UI rendering.

## Self-Check: PASSED

Files created:
- lib/features/expenses/data/recurring_rule_list_controller.dart ✓
- lib/features/expenses/data/recurring_rule_form_controller.dart ✓
- lib/features/expenses/data/debt_list_controller.dart ✓
- lib/features/expenses/data/debt_form_controller.dart ✓
- lib/features/expenses/ui/expenses_recurring_rule_list_screen.dart ✓
- lib/features/expenses/ui/expenses_recurring_rule_form_screen.dart ✓
- lib/features/expenses/ui/expenses_recurring_rule_detail_screen.dart ✓
- lib/features/expenses/ui/expenses_debt_list_screen.dart ✓
- lib/features/expenses/ui/expenses_debt_form_screen.dart ✓
- lib/features/expenses/ui/expenses_debt_detail_screen.dart ✓

Commits:
- 970bb91 feat(83-03): add recurring rule and debt list/form controllers ✓
- dad0769 feat(83-03): add recurring rule and debt screens + wire routes ✓
