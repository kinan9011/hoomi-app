---
phase: "82"
plan: "04"
subsystem: expenses/ui
tags: [expenses, fx-transfer, ui, screen, calculator, routing, l10n]
dependency_graph:
  requires: [82-02, 82-03]
  provides: [fx-transfer-form-screen, fx-transfer-route, expenses-transaction-fx-create-constant]
  affects: [expenses/ui (future plans)]
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget, DropdownButtonFormField, showModalBottomSheet, GoRoute, TextEditingController listeners]
key_files:
  created:
    - lib/features/expenses/ui/expenses_transaction_fx_form_screen.dart
  modified:
    - lib/core/routing/app_router.dart
decisions:
  - DropdownButtonFormField uses initialValue (not value) to avoid deprecated_member_use warning in Flutter 3.33+
  - _CalculatorModal copied verbatim into S4 file (private class cannot be imported from S3 file)
  - _autoComputeRate uses toStringAsFixed(6) for rate precision; displayed as-is in live rate label
metrics:
  duration: "~10 min"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 1
  files_modified: 1
---

# Phase 82 Plan 04: Expenses Core Transactions — FX Form Summary

**One-liner:** FX transfer form screen with dual calculators and auto-rate computation + fx-transfer GoRoute wired between create and :txId.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Create FX transfer form screen | d0d68f3 | expenses_transaction_fx_form_screen.dart |
| 2 | Wire FX route + AppRoutes constant | 329b48d | app_router.dart |

## What Was Built

### S4 — FX Transfer Form Screen

`ExpensesTransactionFxFormScreen({walletId?})` as `ConsumerStatefulWidget`. Features:

- Source wallet `DropdownButtonFormField` (pre-selected from `walletId` query param via `initState`)
- Source amount `TextFormField` + calculator `IconButton` suffix → `showModalBottomSheet(_CalculatorModal)`
- Dest wallet `DropdownButtonFormField` (filters out sourceWallet to prevent same-wallet FX — T-82-13)
- Dest amount `TextFormField` + calculator `IconButton` suffix
- FX rate field (auto-computed via listeners on both amount fields; user can override)
- Live rate display: `expensesTransactionFxRateDisplay(srcCurrency, rate, dstCurrency)`
- Notes (optional, maxLines 3) + date picker ListTile
- `_autoComputeRate()`: fires on source/dest amount change; sets rate = sourceAmount / destAmount (only if finite and > 0)
- `_validate()`: 5-field validation — sourceAmount > 0, destAmount > 0, fxRate > 0, sourceWallet non-null, destWallet non-null and != source
- `_submit()`: saves via `fxTransferFormControllerProvider(null).notifier.save()` → invalidates both `transactionListControllerProvider` instances → snackbar + pop
- Private `_CalculatorModal` (local copy; identical to S3 version)

### App Router

- Import added: `expenses_transaction_fx_form_screen.dart`
- Route: `expenses/transactions/fx-transfer` inserted between `create` and `:txId`
- `AppRoutes.expensesTransactionFxCreate({String? walletId})` constant added

## Route Ordering Verification

```
748:                path: 'expenses/transactions/create',
754:                path: 'expenses/transactions/fx-transfer',
760:                path: 'expenses/transactions/:txId',
```

Line numbers in ascending order: 748 < 754 < 760. Literal routes precede parameterized route — no GoRouter collision.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] DropdownButtonFormField.value deprecated in Flutter 3.33+**
- **Found during:** Task 1, first analyze run
- **Issue:** `DropdownButtonFormField(value: ...)` triggers `deprecated_member_use` info. Flutter 3.33+ introduces `initialValue` parameter to replace `value` for setting initial selection state.
- **Fix:** Changed both source and dest wallet dropdowns from `value:` to `initialValue:`.
- **Files modified:** expenses_transaction_fx_form_screen.dart
- **Commit:** d0d68f3 (fixed before commit)

## Verification

- `flutter analyze lib/features/expenses/ui/expenses_transaction_fx_form_screen.dart`: No issues found.
- `flutter analyze lib/core/routing/app_router.dart`: 3 pre-existing infos (lines 197, 1011, 1015 — not in new code). Zero errors, zero warnings.
- `flutter test test/app_smoke_test.dart`: All 3 tests passed.

## Self-Check: PASSED

Files created:
- lib/features/expenses/ui/expenses_transaction_fx_form_screen.dart — FOUND

Commits:
- d0d68f3 — feat(82-04): create expenses FX transfer form screen — FOUND
- 329b48d — feat(82-04): wire FX transfer route and AppRoutes constant — FOUND
