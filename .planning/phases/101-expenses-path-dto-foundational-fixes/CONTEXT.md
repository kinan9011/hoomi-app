# Phase 101 — Context

**Source of truth:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`
**Audit:** `/home/kinan/Other/Develope/hoomi_app/.planning/milestones/v7.4-expenses-parity/AUDIT.md`

**Backend DTOs (ground truth):**
- `AccountCreate`, `AccountUpdate`, `AccountOut`, `AccountBalanceOut`
- `MoveTransactionsRequest`, `ReconciliationStatement`, `ReconciliationRow`

**Backend routes (mounted in `routes_expenses.go`):**
- `GET/POST /accounts`
- `GET/PATCH/DELETE /accounts/{id}`
- `GET /accounts/{id}/balance`
- `POST /accounts/{id}/move-transactions`
- `GET /accounts/{id}/reconciliation`

**Flutter current state (broken):**
- `lib/core/api/expenses_api_paths.dart` uses `/wallets/*` + invented `/archive`, `/unarchive`
- `lib/features/expenses/models/expenses_models.dart` has `Wallet*` classes missing backend fields
- `lib/features/expenses/data/expenses_repository.dart` calls `walletArchive(id)`, `walletUnarchive(id)` (404 against backend)
- `lib/features/expenses/data/expenses_repository.dart` has 6 invented methods for recurring-rules, 6 for debts, 7 for events (all 404)
- 19 controllers and 20 screens for invented entities exist

**Constraints:**
- No backend changes — consume API as-is
- All previous tests must still pass after rename
- `flutter analyze --no-fatal-infos` must remain clean
- Freezed model names map 1:1 (use `@JsonSerializable(fieldRename: FieldRename.snake)`)

**Lock decisions:**
1. Rename Flutter `Wallet*` → `Account*` (matches backend)
2. Drop invented endpoints entirely (don't keep aliases)
3. New `Account*` models mirror backend `AccountOut` field-for-field with `currencyCode`, `bankName`, `accountRef`, `archived`, `includeInTotals`, `creditLimit`, `statementDay`, `notes`, `icon`, `color`, `type` enum (cash/bank/savings/credit/investment/other)
4. New account type enum: `AccountType { cash, bank, savings, credit, investment, other }`