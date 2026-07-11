# Phase 82: Expenses Core Transactions - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning
**Mode:** Auto-generated (--auto flag, all recommendations accepted)

<domain>
## Phase Boundary

Users can record and manage all transaction types — income, expense, same-currency transfer, and cross-currency FX transfer. Each transaction supports receipt/file attachments. An in-app calculator modal is available from any amount entry field. All new screens are localized in English and Arabic.

This phase delivers EXP-03, EXP-04, EXP-10, EXP-12.

**Out of scope:** Budgets, recurring rules, debts, finance events (Phase 83). CSV import/export (Phase 84). Dashboard widget (Phase 84).

</domain>

<decisions>
## Implementation Decisions

### Transaction Data Layer
- Model naming: `TransactionOut / TransactionCreate / TransactionUpdate` — mirrors wallet/category naming convention
- FX transfer uses a separate `FxTransferCreate` model (different field shape: sourceWalletId, destWalletId, sourceAmount, destAmount, fxRate — not nullable optionals)
- API paths: flat endpoints `/api/v1/expenses/transactions` (list/create), `/api/v1/expenses/transactions/{id}` (detail/update/delete), nested `/api/v1/expenses/wallets/{walletId}/transactions` (per-wallet list), `/api/v1/expenses/transactions/{id}/attachment` (receipt upload/delete), `/api/v1/expenses/transactions/fx-transfer` (FX transfer creation)
- Receipt attachment: multipart POST to `/api/v1/expenses/transactions/{id}/attachment` using Dio `FormData`; 2-step (create transaction, then attach receipt)
- `image_picker` for camera/gallery, `file_picker` for document attachments (both already in pubspec)

### Transaction State Management
- `TransactionListController.family(walletId)` — per-wallet transaction list, simple full-load (no pagination for now per ponytail)
- `TransactionDetailController.family(txId)` — single transaction detail
- `TransactionFormController.family(String? txId)` — null = create, non-null = edit
- Separate `FxTransferFormController.family(String? txId)` — FX has different validation (dual amounts, fxRate)
- All follow `_guard` pattern from expenses_repository.dart

### Transaction UI
- S1: `ExpensesTransactionListScreen` at route `/expenses/wallets/:walletId/transactions` — wallet-scoped list, FAB to create
- S2: `ExpensesTransactionDetailScreen` at route `/expenses/transactions/:id` — shows all fields + attachment preview
- S3: `ExpensesTransactionFormScreen` at route `/expenses/transactions/create?walletId=:id` and `/expenses/transactions/:id/edit` — single screen with SegmentedButton for type (Income / Expense / Transfer)
- S4: `ExpensesTransactionFxFormScreen` at route `/expenses/transactions/fx-transfer?walletId=:id` — separate screen for cross-currency transfer with dual amount entry
- Calculator: `_CalculatorModal` shown via `showModalBottomSheet`, isolated `StatefulWidget`, result passed back via callback — no Riverpod needed

### Receipt Attachments
- `FilePicker` for documents, `ImagePicker` for camera/gallery
- Two-step: create transaction first, then upload attachment
- On transaction form: attachment picker shown at bottom; after save, attachment uploaded if selected
- On detail screen: attachment shown as tappable card (image preview or file icon)

### Localization
- 40+ new l10n keys with `expensesTransaction*` prefix
- Manual append to ARBs (do NOT re-run flutter gen-l10n standalone — use build_runner which handles both)

### Claude's Discretion
- Exact transaction list card layout (amount color: green for income, red for expense, blue for transfer)
- Date formatting in list (relative: "Today", "Yesterday", then date)
- Calculator operations: +, −, ×, ÷, decimal, clear, backspace, confirm

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `expenses_repository.dart` — add 8+ new methods: `fetchTransactions(walletId)`, `fetchTransaction(id)`, `createTransaction`, `updateTransaction`, `deleteTransaction`, `createFxTransfer`, `uploadAttachment(txId, file)`, `deleteAttachment(txId)`
- `expenses_models.dart` — add new @freezed models to this file (keep single file pattern)
- `expenses_api_paths.dart` — add new path constants
- `expenses_wallet_list_screen.dart` / `expenses_wallet_detail_screen.dart` — UI patterns (card layout, modal sheets, FAB)
- `_hexToColor()` helper already in category screens — can copy to transaction screens

### Established Patterns
- `_guard` pattern: `try { ... } on DioException catch (e) { throw ApiErrorMapper.map(e); }`
- `.family` providers with nullable key: `walletFormControllerProvider` pattern
- `ConsumerStatefulWidget` for forms with text controllers
- `DefaultTabController(length: N)` for tabbed lists
- Relative GoRoute paths inside `StatefulShellBranch` (CRITICAL — learned from CR-01)
- `showModalBottomSheet` for confirmation sheets

### Integration Points
- `app_router.dart` — add wallet transaction routes under expenses shell branch
- `expenses_wallet_detail_screen.dart` — add "View Transactions" button/tile linking to S1
- `lib/features/expenses/data/` — new controllers
- `lib/features/expenses/ui/` — new screens
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` — new l10n keys

</code_context>

<specifics>
## Specific Ideas

- Transaction type enum: `TransactionType { income, expense, transfer, fxTransfer }` with JSON `'income' | 'expense' | 'transfer' | 'fx_transfer'`
- FX rate display: show computed rate as "1 USD = X.XX AED" below amount fields
- SegmentedButton for type selection on form — three segments: Income / Expense / Transfer (FX transfer accessed via FAB secondary action or "Cross-currency" toggle on transfer)
- Amount field shows currency symbol from selected wallet
- Attachment upload feedback: LinearProgressIndicator during upload

</specifics>

<deferred>
## Deferred Ideas

- Transaction search/filter within wallet list (Phase 82 just shows full list — search deferred to Phase 84 or later)
- Pagination / infinite scroll (full-load for now; paginate when needed)
- Split transactions across categories (EXP-F01 — future)
- Payee autocomplete (EXP-F02 — future)
- Batch import from CSV (Phase 84)

</deferred>
