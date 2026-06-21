# Phase 84: Expenses Advanced - Context

**Gathered:** 2026-06-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 84 completes the Expenses module with two remaining features: CSV import/export for bulk transaction management, and a home dashboard widget surfacing wallet balances, monthly income/expense totals, and budget status. No new entity types — this phase extends the existing expenses data layer and adds one new dashboard widget.

</domain>

<decisions>
## Implementation Decisions

### CSV Import UX & API
- Import entry point: FAB menu item "Import CSV" in the transaction list screen — avoids a new route for an infrequent operation
- Bad CSV rows: skip invalid rows, import valid ones, show SnackBar summary "N imported, M skipped"
- API contract: POST multipart/form-data (file upload) to new `/api/v1/expenses/transactions/import` endpoint
- Post-import feedback: SnackBar "X transactions imported" + list refresh — consistent with other form action completions

### CSV Export UX
- Export entry point: overflow menu (⋮) in transaction list screen → "Export CSV" → filter bottom sheet
- Filter UI: modal bottom sheet with date range (this month / last month / custom), wallet picker, category multi-select
- Filename: `expenses_{walletName}_{YYYY-MM-DD}.csv`
- CSV columns: date, type, amount, currency, description, category, wallet, notes — matches existing transaction model fields

### Dashboard Widget Design
- Data source: new `expensesDashboardSummaryProvider` aggregating from existing `walletListControllerProvider` + current-month transaction totals — no new API endpoint needed
- Budget status indicator: text line "N of M budgets on track" with amber/red color when any are over — minimal and scannable
- Widget tap target: taps to expenses transactions screen (`AppRoutes.expensesTransactions`)
- Empty state: show "Set up expenses →" CTA card when no wallets exist — consistent with pantry widget empty state pattern

### Claude's Discretion
- Column mapping UI design during import preview step (exact layout of the mapping table)
- CSV field validation rules (how to detect a "bad row")
- Exact color tokens for over-budget badge (amber vs red threshold)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `file_picker: ^8.0.3` — already in pubspec, use for CSV file selection
- `share_plus: ^10.1.4` — already in pubspec, use for post-export share sheet
- `path_provider: ^2.1.5` — available for temp file writes before sharing
- `HoomiCard` widget — wraps all dashboard widget cards
- `PantryExpiryWidget` — template for dashboard widget pattern (ConsumerWidget, HoomiCard, tap to navigate)
- `UtilitiesDashboardWidget` — most recent dashboard widget addition, use as reference
- `walletListControllerProvider` — existing provider to watch wallet list
- `transactionListControllerProvider` — existing provider to watch transactions
- `ExpensesApiPaths` — extend with `/api/v1/expenses/transactions/import` and `/api/v1/expenses/transactions/export`
- `AppRoutes.expensesTransactions` — existing route for navigation

### Established Patterns
- Dashboard widgets: `ConsumerWidget` in `lib/features/{module}/ui/widgets/`, imported into `dashboard_screen.dart`
- Repository methods: `Future<T>` returning via `_dio.{method}`, wrapped in `withRetry` + `ApiErrorMapper`
- Controllers: `StateNotifier` with `@riverpod`, async state via `AsyncValue`
- Form actions (e.g. wallet archive): show SnackBar on success, ErrorView on failure
- `SectionHeader` widget used in dashboard for section titles

### Integration Points
- `dashboard_screen.dart` — add `ExpensesDashboardWidget` alongside `UtilitiesDashboardWidget` and `PantryExpiryWidget`
- `expenses_transaction_list_screen.dart` — add import/export menu items
- `expenses_repository.dart` — add `importTransactionsCsv()` and `exportTransactionsCsv()` methods
- `ExpensesApiPaths` — add `transactionsImport` and `transactionsExport` constants
- `app_en.arb` / `app_ar.arb` — add localization keys for import/export UI strings and dashboard widget labels

</code_context>

<specifics>
## Specific Ideas

No specific design references — open to standard approaches following the utilities dashboard widget pattern for the widget, and standard mobile file-picker → preview → confirm pattern for import.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
