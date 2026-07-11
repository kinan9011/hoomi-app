# Phase 112: Expenses UI Design Contract

**Gathered:** 2026-07-11
**Status:** Approved (autonomous mode — no interactive review)
**Scope:** Dashboard widgets + final UI polish for the expenses module.

---

## Design tokens (reference, do not redefine)

Read first: `lib/theme/` tokens. All colors, spacing, radii, shadows come from there. Specifically:

- Surface tokens: `surface`, `surfaceRaised`, `surfaceOverlay`
- Accent: `accent` (semantic), per-domain accents as established (printing=cyan, food=orange, pantry=lime, **expenses=indigo** — to be locked in phase 112 if not already).
- Type ramp: `displayLarge`, `headlineMedium`, `titleLarge`, `bodyMedium`, `labelLarge`, `labelSmall`.
- Spacing: 4 / 8 / 12 / 16 / 20 / 24 / 32 grid.
- Radii: 8 / 12 / 16 / 24.

**Verify indigo accent exists** before using; if not, this phase locks it (it does — established in phase 101).

---

## Surfaces to design

### 1. `ExpensesDashboardSection` (new)

A horizontal section in the existing home dashboard, between the analytics cards and the recent items section. Title: "Expenses".

**Composition:**
- Header row: title `Expenses`, see-all chevron → navigates to `ExpensesTransactionListScreen`.
- 3-column stat grid below header:
  - **Net this month** (currency value, label "This month")
  - **Active budgets** (count with progress dots, label "Budgets")
  - **Lowest account balance** (currency value, label "Lowest balance")
- Tap any cell → drill-down (transactions filter / budgets list / accounts list filtered by balance).

**States:**
- Loading: 3 skeleton cells (animated shimmer).
- Empty: small inline card "No transactions yet — tap + to add".
- Error: `DashboardInlineError` widget with retry.
- Gated (no collection): hidden entirely.

**API dependencies:**
- `GET /expenses/statistics/amounts?period=month` → net this month
- `GET /expenses/budgets?active=true` → active budget count + progress
- `GET /expenses/accounts` → lowest balance

### 2. `RecentTransactionsWidget` (new)

Vertical list of the 5 most recent transactions.

**Composition:**
- Header: "Recent" + "See all" link.
- 5 rows, each: icon (category color), payee label, amount (red for expense / green for income), relative date.
- Tap row → `ExpensesTransactionDetailScreen`.

**States:** loading / empty ("No transactions") / error / data.

**API:** `GET /expenses/transactions?limit=5&order=date:desc`.

### 3. `BudgetProgressWidget` (new)

A single card showing the top 3 active budgets by proximity to limit (most-used first).

**Composition:**
- Header: "Budgets" + "Manage" link.
- 3 rows, each: category label, `ProgressBar` (accent=indigo, fill=remaining/spent), percent label.
- Tap row → `ExpensesBudgetDetailScreen`.

**States:** loading / empty ("No active budgets") / error / data.

**API:** `GET /expenses/budgets?active=true&order=spent:desc&limit=3`.

### 4. `LowBalanceAlertWidget` (new, conditional)

Only renders if any account balance is below its `creditLimit` (for credit) or `0` (for cash/bank/savings/investment/other).

**Composition:**
- Inline alert: warning icon + "Low balance on {account label}: {amount}".
- Tap → account detail.

**States:** only renders when condition is met; otherwise invisible.

**API:** derived from `GET /expenses/accounts` + per-account `GET /expenses/accounts/{id}/balance`.

### 5. UI polish (UI-01..16)

Final pass on existing screens:
- Verify all loading states use the standard `SkeletonList` pattern (not custom spinners).
- Verify all error states show `DashboardInlineError` with retry action.
- Verify all empty states have a CTA (`ElevatedButton.icon` with `+ icon`).
- Verify input forms use `TextField` with `inputDecoration` from theme.
- Verify all dialogs use `AdaptiveDialog` (not raw `AlertDialog`).
- Verify all currency values render with `CurrencyFormatter` (respects locale).

---

## Integration

### Where the dashboard widgets go

`lib/features/dashboard/ui/widgets/` — co-located with existing widgets. New file names:

- `expenses_dashboard_section.dart`
- `recent_transactions_widget.dart`
- `budget_progress_widget.dart`
- `low_balance_alert_widget.dart`

### Where the dashboard section is wired in

`lib/features/dashboard/ui/dashboard_screen.dart` — insert `ExpensesDashboardSection` between `DashboardStatsGrid` and `RecentItemsSection`.

### Where l10n keys go

`lib/l10n/app_en.arb` (+ de, ar). New keys follow existing pattern: `expensesDashboard*`, `expensesRecent*`, `expensesBudgets*`, `expensesLowBalance*`, plus the ~80 for new features from phases 102-111.

### Where tests go

`test/features/dashboard/widgets/expenses_*.dart` — widget smoke tests for each new widget. Render in isolation with `ProviderScope` overrides for the relevant repositories.

---

## Accessibility

- All tap targets ≥ 44pt.
- All currency values have semantic labels (`"Net this month: 1234 dollars and 56 cents"`).
- Progress bars have `Semantics(value: "75 percent")`.
- Color is never the sole signal — expense/income uses icon + color.

---

## Anti-patterns to avoid

- Don't introduce a new dashboard framework — reuse the bento grid.
- Don't introduce a new color palette — use the indigo accent established in phase 101.
- Don't introduce a new loading pattern — reuse `SkeletonList`.
- Don't put currency formatting inline — always `CurrencyFormatter`.

---

## Open questions for the next phase

None — all decisions locked in CONTEXT.md. This UI-SPEC is implementation-ready.