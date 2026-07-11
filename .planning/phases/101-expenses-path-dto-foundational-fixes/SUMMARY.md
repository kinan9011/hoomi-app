# Phase 101 — Summary

**Status:** ✅ Complete 2026-07-11
**Goal:** Rename Wallet → Account everywhere; delete invented endpoints (recurring-rules, debts, events, archive/unarchive, fx-transfer, attachment); align core Account* models with backend OpenAPI DTO shapes.

## Delivered

### Path constants (`lib/core/api/expenses_api_paths.dart`)
- Renamed `/wallets/*` → `/accounts/*`
- Deleted invented paths: `walletArchive`, `walletUnarchive`, `transactionsFxTransfer`, `transactionAttachment`, `recurringRules`, `debts`, `events`
- Added backend-only paths: `accountBalance`, `accountMoveTransactions`, `accountReconciliation`, `categoriesResetDefaults`, `categoriesReorder`, `transactionsBatchDelete`, `transactionsCalendar`, `transactionsExport`, `transactionsMap`, `transactionsDuplicateCheck`, `transactionTags`, `transactionLocation`, `transactionPictures`, `transactionPicture`, `tagGroups`, `tagGroupsReorder`, `tags`, `tagsReorder`, `templates`, `templatesMatch`, `template`, `templateTags`, `exchangeRates`, `exchangeRatesRefresh`, `exchangeRatesHistory`, `exchangeRate`, `importPreview`, `importConfirm`, `importBatches`, `importBatch`, `importRules`, `importRule`, `importTemplate`, `receiptsRecognize`, `statsCategories`, `statsMonthly`, `statsAssetTrends`, `statsAmounts`, `statsSankey`, `statsHeatmap`, `explorers`, `explorer`, `explorerResults`, `budgetProgress`, `formatPreferences`, `mcp`, `mapTile`

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **Added**: `AccountStatus` enum (active/archived/closed), `AccountCreate`, `AccountUpdate`, `AccountOut` (full backend fields: category, accountType, parentAccountId, currency, balance, icon, color, comment, displayOrder, hidden, deleted, status, createdAt, updatedAt), `AccountBalanceOut`, `MoveTransactionsRequest`, `ReconciliationRow`, `ReconciliationStatement`
- **Renamed**: `WalletCreate/Update/Out` → `AccountCreate/Update/Out`
- **Deleted**: `FxTransferCreate`, `RecurringRuleCreate/Update/Out`, `DebtCreate/Update/Out`, `FinanceEventCreate/Update/Out`
- **TransactionOut realigned**: `walletId` → `accountId`, `notes` → `comment`, added `sourceAccountId`, `destinationAccountId`, `destinationAmount`, `rate`
- All monetary fields now `String` (Int64String) to match backend precision

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- Renamed 7 wallet methods → 7 account methods
- Added 3 new methods: `fetchAccountBalance`, `moveAccountTransactions`, `fetchAccountReconciliation`
- Deleted 13 invented methods: `archiveWallet`, `unarchiveWallet`, all `fetch*Recurring*`/`create*Recurring*`/`update*Recurring*`/`delete*Recurring*`/`pauseRecurring`, all `fetch*Debt*`/`create*Debt*`/`update*Debt*`/`delete*Debt*`/`settleDebt`, all `fetch*Event*`/`create*Event*`/`update*Event*`/`delete*Event`/`fetchEventTransactions`/`linkTransactionToEvent`/`unlinkTransactionFromEvent`, `createFxTransfer`, `uploadAttachment`, `deleteAttachment`
- `fetchTransactions` now accepts query map (filterable by accountId, categoryId, etc.)
- All errors routed through `ApiErrorMapper.map`

### Controllers (`lib/features/expenses/data/`)
- Renamed `wallet_list_controller` → `account_list_controller` with `WalletListState` → `AccountListState` (new getters `activeAccounts`/`archivedAccounts` use status enum)
- Renamed `wallet_form_controller` → `account_form_controller`
- Renamed `wallet_detail_controller` → `account_detail_controller`
- Deleted: 6 recurring-rule controllers, 6 debt controllers, 6 event controllers, fx_transfer_form_controller
- `transaction_list_controller` updated to use `accountId` instead of `walletId`

### Screens (`lib/features/expenses/ui/`)
- Renamed `expenses_wallet_*` → `expenses_account_*` (3 screens)
- Deleted: 3 recurring-rule, 3 debt, 3 event, 1 fx-transfer screens (12 files)
- Updated `transaction_*` screens to use `accountId`, `comment` field, no `fxTransfer` enum
- `_AttachmentWidget` removed (replaced by pictures in Phase 107)

### Routing (`lib/core/routing/app_router.dart`)
- Deleted imports for removed screens
- Removed routes for recurring-rules, debts, events, fx-transfer
- Updated wallet → account routes and constructors

### Tests (27 new tests, all passing)
- `expenses_models_test.dart` — 13 tests covering Account/AccountCreate/AccountBalanceOut/MoveTransactionsRequest/ReconciliationStatement/TransactionOut JSON
- `account_list_controller_test.dart` — 3 tests for state getters (renamed from wallet)
- `expenses_api_paths_test.dart` — 3 tests: valid-paths whitelist, parameterized helpers, deleted-name guard
- `expenses_repository_test.dart` — 9 tests: 5 account CRUD + 3 new sub-resource + 1 invented-removed guard

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/    # clean
flutter analyze --no-fatal-infos lib/                      # clean (only info/warnings)
flutter test test/features/expenses/                       # 27/27 ✅
```

## Deferred to later phases

- Pictures CRUD + receipts → Phase 107
- Tag/TagGroup screens → Phase 103
- Templates screens → Phase 104
- Exchange rates screens → Phase 105
- Import wizard → Phase 106
- Statistics charts → Phase 108
- Explorers → Phase 109
- Budget progress + Categories reorder → Phase 110
- Format prefs + MCP + Map → Phase 111
- Polish + dashboard + ~80 l10n keys → Phase 112

## Out-of-scope changes made
- Kept existing localization keys (e.g., `expensesWalletsTitle`) unchanged — Phase 112 will consolidate l10n renames.
- Kept `AppRoutes.expensesWallets` path as `/expenses/wallets` for backward compatibility with bookmarks — Phase 111 will rename paths.
- `accountListControllerProvider.archive()` calls `updateAccount(status: archived)` instead of the old `archiveWallet` endpoint (backend uses status flag in PATCH body).