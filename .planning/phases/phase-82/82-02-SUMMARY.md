---
phase: "82"
plan: "02"
subsystem: expenses/data
tags: [expenses, transactions, controllers, repository, riverpod]
dependency_graph:
  requires: [82-01]
  provides: [transaction-list-controller, transaction-detail-controller, transaction-form-controller, fx-transfer-form-controller, expenses-repository-transactions]
  affects: [expenses/ui (plans 03, 04)]
tech_stack:
  added: []
  patterns: [StateNotifierProvider.family, AsyncValue, CancelToken, FormData/MultipartFile]
key_files:
  created:
    - lib/features/expenses/data/transaction_list_controller.dart
    - lib/features/expenses/data/transaction_detail_controller.dart
    - lib/features/expenses/data/transaction_form_controller.dart
    - lib/features/expenses/data/fx_transfer_form_controller.dart
  modified:
    - lib/features/expenses/data/expenses_repository.dart
decisions:
  - FxTransferFormController validates fxRate/sourceAmount/destAmount > 0 via ArgumentError before any API call (T-82-04 mitigation)
  - TransactionDetailController exposes reload() for post-attachment-upload refresh
  - TransactionListController.delete uses optimistic removal from state list
metrics:
  duration: "~10 min"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 4
  files_modified: 1
---

# Phase 82 Plan 02: Expenses Core Transactions — Controllers Summary

**One-liner:** 8 repository transaction/attachment methods + 4 family StateNotifier controllers (list, detail, form, fx-form) wiring expenses data layer for UI plans 03/04.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Extend ExpensesRepository with 8 transaction/attachment methods | 9bc8199 | expenses_repository.dart |
| 2 | Create 4 transaction controllers | c857579 | transaction_list_controller.dart, transaction_detail_controller.dart, transaction_form_controller.dart, fx_transfer_form_controller.dart |

## What Was Built

### ExpensesRepository (extended)

8 new methods in the `// ─── Transactions ───` section before the guard:

- `fetchTransactions(walletId)` — GET walletTransactions, returns `List<TransactionOut>`
- `fetchTransaction(id)` — GET transaction(id), returns `TransactionOut`
- `createTransaction(request)` — POST transactions, returns `TransactionOut`
- `updateTransaction(id, request)` — PATCH transaction(id), returns `TransactionOut`
- `deleteTransaction(id)` — DELETE transaction(id), void
- `createFxTransfer(request)` — POST transactionsFxTransfer, returns `TransactionOut`
- `uploadAttachment(txId, filePath, fileName)` — POST multipart FormData, returns `TransactionOut`
- `deleteAttachment(txId)` — DELETE transactionAttachment(txId), void

### Controllers

**transactionListControllerProvider** — `StateNotifierProvider.family<..., String>` (walletId key). Auto-loads on construction. `load()` fetches full list. `delete(id)` removes optimistically from state after server delete.

**transactionDetailControllerProvider** — `StateNotifierProvider.family<..., String>` (txId key). Starts with `AsyncValue.loading()`. `load()` fetches single transaction. `reload()` resets to loading then re-fetches (used after attachment upload).

**transactionFormControllerProvider** — `StateNotifierProvider.family<..., String?>` (null=create, non-null=edit). `saveCreate`, `saveEdit`, `uploadAttachment` methods. Exposes `transactionId` getter.

**fxTransferFormControllerProvider** — `StateNotifierProvider.family<..., String?>` (null=create). `save(request)` validates `fxRate > 0 && sourceAmount > 0 && destAmount > 0` via `ArgumentError` before API call. Exposes `transactionId` getter.

## Deviations from Plan

None — plan executed exactly as written.

## Verification

- `flutter analyze lib/features/expenses/data/` — No issues found
- `flutter test test/app_smoke_test.dart` — All tests passed (3/3)
- 8 repository methods confirmed by grep count
- `MultipartFile.fromFile` present in uploadAttachment
- All 4 provider names confirmed (grep -c = 1 each)
- `String` (non-nullable) family key for list/detail providers
- `String?` (nullable) family key for form providers
- `ArgumentError` + `fxRate > 0` validation in FxTransferFormController

## Self-Check: PASSED

Files created:
- lib/features/expenses/data/transaction_list_controller.dart — FOUND
- lib/features/expenses/data/transaction_detail_controller.dart — FOUND
- lib/features/expenses/data/transaction_form_controller.dart — FOUND
- lib/features/expenses/data/fx_transfer_form_controller.dart — FOUND

Commits:
- 9bc8199 — feat(82-02): extend ExpensesRepository — FOUND
- c857579 — feat(82-02): create 4 transaction controllers — FOUND
