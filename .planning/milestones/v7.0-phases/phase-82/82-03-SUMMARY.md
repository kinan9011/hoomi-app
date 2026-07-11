---
phase: "82"
plan: "03"
subsystem: expenses/ui
tags: [expenses, transactions, ui, screens, calculator, attachment, routing, l10n]
dependency_graph:
  requires: [82-02]
  provides: [transaction-list-screen, transaction-detail-screen, transaction-form-screen, calculator-modal, wallet-detail-view-transactions, transaction-routes]
  affects: [expenses/ui (plan 04 - FX transfer screen)]
tech_stack:
  added: []
  patterns: [ConsumerWidget, ConsumerStatefulWidget, GoRouter nested routes, StatefulWidget modal, showModalBottomSheet, FilePicker, ImagePicker, url_launcher]
key_files:
  created:
    - lib/features/expenses/ui/expenses_transaction_list_screen.dart
    - lib/features/expenses/ui/expenses_transaction_detail_screen.dart
    - lib/features/expenses/ui/expenses_transaction_form_screen.dart
  modified:
    - lib/features/expenses/ui/expenses_wallet_detail_screen.dart
    - lib/core/routing/app_router.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - l10n keys for transactions existed in ARB files but not in generated dart files; added manually to abstract class and en/ar implementations to avoid regeneration destroying pre-existing manually-added keys
  - Wallet field in transaction form uses plain TextFormField (pre-filled from walletId) since walletListControllerProvider integration is Plan 04+ scope
  - _CalculatorModal uses left-to-right evaluation with no operator precedence per RESEARCH.md A1
  - Category field uses plain TextFormField for categoryId (category dropdown integration deferred)
metrics:
  duration: "~25 min"
  completed: "2026-06-20"
  tasks_completed: 5
  files_created: 3
  files_modified: 5
---

# Phase 82 Plan 03: Expenses Core Transactions — UI Screens Summary

**One-liner:** 3 transaction screens (list/detail/form+calculator+attachment) + wallet detail View Transactions tile + 4 GoRouter routes + 61 l10n keys wired.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Create S1 transaction list screen | 6cbca8b | expenses_transaction_list_screen.dart |
| 2 | Create S2 transaction detail screen | 6cbca8b | expenses_transaction_detail_screen.dart |
| 3 | Create S3 transaction form screen with calculator modal | b418a71 | expenses_transaction_form_screen.dart |
| 4 | Add View Transactions to wallet detail screen | 474e7c7 | expenses_wallet_detail_screen.dart |
| 5 | Wire routes + AppRoutes constants + l10n | 06e3a19 | app_router.dart, app_localizations*.dart |

## What Was Built

### S1 — Transaction List Screen

`ExpensesTransactionListScreen(walletId)` as `ConsumerWidget`. Watches `transactionListControllerProvider(walletId)`. Shows:
- Loading/error/empty states with retry
- `ListView.separated` with `_TransactionTile` per transaction
- Colored CircleAvatar icon (green=income, red=expense, blue=transfer/fxTransfer)
- Relative date via `_formatDate` helper (Today/Yesterday/DateFormat.yMMMd)
- Colored amount with +/- prefix
- FAB navigates to `expensesTransactionCreate?walletId=...`

### S2 — Transaction Detail Screen

`ExpensesTransactionDetailScreen(transactionId)` as `ConsumerWidget`. Watches `transactionDetailControllerProvider(transactionId)`. Shows:
- Amount card with type-colored large number
- Detail rows: type chip, wallet, date, category (if set), payee (if set), notes (if set)
- Attachment card: `Image.network` for image URLs, `ListTile` + `launchUrl` for other files
- AppBar actions: edit (navigates to edit form) + delete (confirm dialog → `transactionListControllerProvider(walletId).notifier.delete(id)` → pop)

### S3 — Transaction Form Screen + _CalculatorModal

`ExpensesTransactionFormScreen({walletId?, transactionId?})` as `ConsumerStatefulWidget`. Features:
- `SegmentedButton<TransactionType>` for Income/Expense/Transfer (3 types; fxTransfer is Plan 04)
- Amount TextFormField with calculator `IconButton` suffix → `showModalBottomSheet(_CalculatorModal)`
- Wallet, category, payee, notes fields; date picker ListTile
- Attachment section: Gallery/Camera (ImagePicker) + Document (FilePicker) pickers with file name chip
- `_validate()`: amount > 0, walletId non-null
- `_submit()`: saveCreate or saveEdit → uploadAttachment if file selected → invalidate list → pop(true)
- `_prefill()`: loads from `transactionDetailControllerProvider` in `addPostFrameCallback` for edit mode

`_CalculatorModal` (private StatefulWidget in same file):
- Numpad: 7 8 9 ÷ / 4 5 6 × / 1 2 3 − / C . 0 + / ⌫ =
- Left-to-right evaluation (no operator precedence)
- Confirm button calls `onConfirm(result)` then `Navigator.pop`

### Wallet Detail — View Transactions

Added `ListTile` with `Icons.receipt_long_outlined` labeled `expensesTransactionViewTransactions` to `_WalletDetailBody`. Placed after existing detail rows, navigates to `AppRoutes.expensesWalletTransactions(wallet.id)`.

### App Router

4 new routes added (relative paths, no leading `/`):
1. Nested under `expenses/wallets/:id`: `transactions` → `ExpensesTransactionListScreen(walletId: id)`
2. Sibling: `expenses/transactions/create` → `ExpensesTransactionFormScreen(walletId: queryParam)`
3. Sibling: `expenses/transactions/:txId` → `ExpensesTransactionDetailScreen(transactionId: txId)`
   - Nested: `edit` → `ExpensesTransactionFormScreen(transactionId: txId, walletId: queryParam)`

`create` declared before `:txId` to prevent GoRouter literal-vs-param collision.

4 AppRoutes constants:
- `expensesWalletTransactions(walletId)` → `/expenses/wallets/$walletId/transactions`
- `expensesTransactionCreate` → `/expenses/transactions/create`
- `expensesTransactionDetail(id)` → `/expenses/transactions/$id`
- `expensesTransactionEdit(id)` → `/expenses/transactions/$id/edit`

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] l10n transaction keys missing from generated dart files**
- **Found during:** Final verification (flutter test)
- **Issue:** Transaction l10n keys existed in `app_en.arb` / `app_ar.arb` but not in the generated `app_localizations.dart` / `_en.dart` / `_ar.dart`. Running `flutter analyze` triggered Flutter's l10n regeneration which actually stripped other manually-added keys from the generated files. Restored generated files from git HEAD and manually added the 61 transaction keys to the generated dart files (abstract + en + ar implementations).
- **Root cause:** Project stores l10n keys in ARB files but the generated dart files also contain manually-added keys not present in ARB. Regeneration destroys those manually-added keys.
- **Fix:** Manually added all 61 `expensesTransaction*` and `expensesCalculator*` keys to all three generated l10n files, matching ARB content.
- **Files modified:** lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart
- **Commit:** 06e3a19

**2. [Rule 2 - Missing functionality] l10n keys include FX transaction keys**
- **Found during:** Task 5 (l10n addition)
- **Issue:** ARB file contains FX-related transaction keys (`expensesTransactionFxRateDisplay` etc.) needed by Plan 04 screens. Added all of them proactively since they were in the ARB and the parametrized `expensesTransactionFxRateDisplay(source, rate, dest)` needed proper method signature.
- **Fix:** Added all FX transaction keys to generated l10n files (they were already in ARB).
- **Commit:** 06e3a19

**3. [Rule 1 - Bug] HoomiSpacing.radiusSm does not exist**
- **Found during:** Task 3, first analyze run
- **Issue:** Used `HoomiSpacing.radiusSm` in `_CalculatorModal` button shape. `radiusSm` is not defined — available constants are `radiusXs`, `radiusMd`, `radiusLg`, `radiusXl`, `radiusFull`.
- **Fix:** Replaced with `HoomiSpacing.radiusXs` (4.0).
- **Commit:** b418a71

## Verification

- `flutter analyze` on 5 changed files: 3 pre-existing infos in app_router.dart (lines 196, 1004, 1008 — not in new code). Zero errors, zero warnings.
- `flutter test test/app_smoke_test.dart`: All tests passed (3/3)

## Self-Check: PASSED

Files created:
- lib/features/expenses/ui/expenses_transaction_list_screen.dart — FOUND
- lib/features/expenses/ui/expenses_transaction_detail_screen.dart — FOUND
- lib/features/expenses/ui/expenses_transaction_form_screen.dart — FOUND

Commits:
- 6cbca8b — feat(82-03): create expenses transaction list and detail screens — FOUND
- b418a71 — feat(82-03): create expenses transaction form screen with calculator modal — FOUND
- 474e7c7 — feat(82-03): add View Transactions entry to wallet detail screen — FOUND
- 06e3a19 — feat(82-03): wire transaction routes and AppRoutes constants in app_router — FOUND
