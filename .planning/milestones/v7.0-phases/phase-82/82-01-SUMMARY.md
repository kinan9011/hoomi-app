---
phase: "82"
plan: "01"
subsystem: expenses
tags: [models, api-paths, l10n, freezed]
dependency_graph:
  requires: [phase-81]
  provides: [TransactionOut, TransactionCreate, TransactionUpdate, FxTransferCreate, TransactionType, transaction-api-paths, transaction-l10n-keys]
  affects: [expenses-repository, expenses-controllers, expenses-screens]
tech_stack:
  added: []
  patterns: [freezed-models, json-serialization, arb-localization]
key_files:
  created: []
  modified:
    - lib/features/expenses/models/expenses_models.dart
    - lib/features/expenses/models/expenses_models.freezed.dart
    - lib/features/expenses/models/expenses_models.g.dart
    - lib/core/api/expenses_api_paths.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "TransactionType enum uses @JsonValue annotations (not @freezed); values: income/expense/transfer/fxTransfer"
  - "FxTransferCreate all 5 core fields non-nullable required (no nullable fxRate footgun)"
  - "TransactionUpdate is full patch model — all fields nullable"
metrics:
  duration: "~8 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 6
---

# Phase 82 Plan 01: Expenses Core Transactions — Data Contracts Summary

TransactionType enum + 4 @freezed models + 5 API paths + 63 l10n keys (EN+AR) for expenses transaction layer.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | TransactionType enum + 4 @freezed models in expenses_models.dart | c612b9a |
| 2 | 5 new ExpensesApiPaths members + 63 l10n keys in both ARBs | 9a0c165 |
| - | Regenerated freezed/g.dart | 1233591 |

## What Was Built

**expenses_models.dart** — appended before Private Serialization Helpers:
- `TransactionType` enum: income, expense, transfer, fxTransfer (with @JsonValue snake_case)
- `TransactionOut` — 13-field read model (wallet_id, amount, type, category_id, payee, notes, attachment_url, dest_wallet_id, dest_amount, fx_rate, date, createdAt)
- `TransactionCreate` — 7-field create payload (walletId+amount+type required, rest optional)
- `TransactionUpdate` — 7-field patch model (all nullable)
- `FxTransferCreate` — 7-field FX model (sourceWalletId/destWalletId/sourceAmount/destAmount/fxRate all required non-nullable)

**expenses_api_paths.dart** — 5 new members:
- `transactions` (const String)
- `transaction(String id)` (method)
- `walletTransactions(String walletId)` (method)
- `transactionAttachment(String id)` (method)
- `transactionsFxTransfer` (const String)

**app_en.arb + app_ar.arb** — 63 keys each with prefix `expensesTransaction*` / `expensesCalculator*`:
- CRUD flow, type labels, form fields, attachment, FX transfer, calculator

## Deviations from Plan

None — plan executed exactly as written.

## Threat Surface Scan

No new network endpoints introduced (paths are constants only, not wired yet). No new auth paths. T-82-01 and T-82-02 addressed by Freezed generated code (unknown JSON values throw) and non-nullable fxRate requirement respectively.

## Self-Check

- [x] `grep -c "enum TransactionType" lib/features/expenses/models/expenses_models.dart` → 1
- [x] `grep -c "class FxTransferCreate" lib/features/expenses/models/expenses_models.dart` → 1
- [x] `grep -c "transactionsFxTransfer" lib/core/api/expenses_api_paths.dart` → 1
- [x] ARBs valid JSON (python3 verified)
- [x] `flutter analyze` → No issues found
- [x] `build_runner` → wrote 3 outputs, no errors

## Self-Check: PASSED
