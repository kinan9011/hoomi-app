# Phase 101 — Path + DTO Foundational Fixes

**Goal:** Rename Wallet → Account everywhere; delete invented endpoints (recurring-rules, debts, events, archive/unarchive, fx-transfer, attachment); align core models with backend DTO shapes.

**Requirements:** BFIX-01..05, MOD-01..03, API-01
**Depends on:** nothing (foundational)
**Plans:** 4 plans

## Plans

- **101-01**: Path constants rewrite — `ExpensesApiPaths` (wallets→accounts, delete archive/unarchive/fx-transfer/attachment paths, add accounts/balance, accounts/move-transactions, accounts/reconciliation paths).
- **101-02**: Model rename + alignment — Wallet* → Account* classes with full backend field set (currencyCode, bankName, accountRef, archived, includeInTotals, creditLimit, statementDay, notes, icon, color, type enum). Add AccountBalanceOut, MoveTransactionsRequest, ReconciliationStatement, ReconciliationRow. Delete WalletCreate/Update/Out, RecurringRule*, Debt*, FinanceEvent* models.
- **101-03**: Repository rewrite — 7 wallet methods → 7 account methods + 3 new (balance, move-tx, reconciliation). Delete 6 recurring-rule methods, 6 debt methods, 7 event methods (or fold into transaction tags). FX transfer folds into regular createTransaction. Attachment folds into pictures.
- **101-04**: Controller + screen rename + UI surface cleanup — Wallet* controllers → Account* (rename, add balance/move-tx controllers). Wallet screens → Account screens with balance widget. Delete Recurring/Debt/Event controllers + screens + tests. Flutter analyze clean.

**Tests (~30):**
- Repository unit: 7 account methods + 3 new (10 tests)
- Model serialization parity: 8 Account* + 3 sub (11 tests)
- Controller state: balance, move-tx, reconciliation (3 tests)
- Path validity test: assert every constant resolves to mounted backend route (1 test, ~80 asserts)
- Widget smoke: account list + account detail with balance (2 tests)
- Negative: archive/unarchive paths deleted (3 tests asserting 404)