# Phase 83: Expenses Planning - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning
**Mode:** Auto-generated (--auto flag, all recommendations accepted)

<domain>
## Phase Boundary

Users can plan and track financial obligations: budgets per category (with spend tracking and alerts), recurring transaction rules (auto-posted by backend), debt entries (I owe / owed to me) with settlement flow, and finance events (trip/party/project) with linked transactions.

This phase delivers EXP-05, EXP-06, EXP-07, EXP-08.

**Out of scope:** CSV import/export (Phase 84), dashboard widget (Phase 84).

</domain>

<decisions>
## Implementation Decisions

### API Endpoints
[auto] New API paths follow existing expenses pattern (`/api/v1/expenses/...`):
- Budgets: `/api/v1/expenses/budgets` (list/create), `/api/v1/expenses/budgets/{id}` (get/update/delete)
- Recurring rules: `/api/v1/expenses/recurring-rules` (list/create), `/api/v1/expenses/recurring-rules/{id}` (get/update/delete/pause)
- Debts: `/api/v1/expenses/debts` (list/create), `/api/v1/expenses/debts/{id}` (get/update/delete), `/api/v1/expenses/debts/{id}/settle` (POST — mark settled)
- Finance events: `/api/v1/expenses/events` (list/create), `/api/v1/expenses/events/{id}` (get/update/delete), `/api/v1/expenses/events/{id}/transactions` (list linked transactions), `/api/v1/expenses/events/{id}/transactions/{txId}` (POST/DELETE — link/unlink)

### Budget Spend Tracking
[auto] Backend provides `current_amount` (current spend) on `BudgetOut`. Client-side summation avoided — backend is source of truth for budget utilization. Client shows `LinearProgressIndicator(value: currentAmount / limit)`.

### Budget Progress UX
[auto] Progress bar color thresholds: green (< 75%), amber (75–100%), red (> 100%). Budget period: monthly / weekly / custom (start+end dates). Alert threshold stored as a percentage (e.g., 80 = alert at 80% spend).

### Recurring Rules
[auto] Backend handles scheduling (cron-side auto-post). App is CRUD-only for rules. RecurringRuleOut shows `lastPosted` and `nextPostDate` fields. App does NOT trigger posting — only manages rule definitions. User can pause/resume via PATCH `{is_paused: true/false}`.

### Debt Settlement
[auto] `POST /api/v1/expenses/debts/{id}/settle` handled entirely by backend (records a settlement transaction internally). App calls `settleDebt(id)` on repository, backend returns updated `DebtOut` with `isSettled: true` and `settledAt` date. No client-side transaction creation.

### Event-Transaction Linking
[auto] Linking is a separate action: `POST /api/v1/expenses/events/{id}/transactions/{txId}`. `TransactionOut` gets an optional `eventId` field (add to existing model). Event detail screen fetches linked transactions via `/api/v1/expenses/events/{id}/transactions` (separate from the main transaction list).

### Wave / Plan Structure
[auto] 5 plans following Phase 82 pattern:
- Plan 01: Models + API paths + repository extensions (all 4 features: budget, recurring, debt, event)
- Plan 02: Budget screens (BudgetListScreen, BudgetFormScreen, budget detail with progress bar)
- Plan 03: Recurring rules + debt screens (RecurringRuleListScreen, RecurringRuleFormScreen, DebtListScreen, DebtFormScreen)
- Plan 04: Finance events screens (EventListScreen, EventFormScreen, EventDetailScreen with linked transactions + link flow)
- Plan 05: Integration sweep (build_runner + analyze + test)

### TransactionOut Extension
[auto] Add `@JsonKey(name: 'event_id') String? eventId` to existing `TransactionOut` @freezed class. Requires build_runner re-run (handled in Plan 01).

### Claude's Discretion
- Exact card layouts for budget/recurring/debt/event list items
- Period label formatting (e.g., "Oct 2026" for monthly budgets)
- Debt direction indicator (owe vs owed-to-me color coding: red = I owe, green = owed to me)
- Event icon default: `Icons.event_outlined`

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `expenses_models.dart` — add new @freezed models here (keep single-file pattern)
- `expenses_api_paths.dart` — add new path constants
- `expenses_repository.dart` — extend with budget/recurring/debt/event methods
- Phase 82 screens — follow ConsumerStatefulWidget + _validate() + _submitting pattern
- `HoomiColors` — `success`, `warning`, `danger` for budget progress thresholds
- `LinearProgressIndicator` — built-in Flutter, no new deps needed

### Established Patterns
- Family StateNotifierProvider per list/detail/form controller (Phase 82 pattern)
- `AsyncValue<void>` for form controllers, custom State class for list controllers
- `url_launcher` — already in pubspec (for debt settlement confirmation)
- GoRouter: literal routes before parameterized, relative paths, no leading slashes in routes list

### Integration Points
- `transactionListControllerProvider` — invalidate after debt settlement creates a transaction
- `walletDetailControllerProvider` — invalidate after event/budget changes that affect balance
- Existing `expenses/wallets` route hierarchy — add budget/recurring/debt/event as sibling top-level routes
</code_context>

<specifics>
## Specific Ideas

- Budget list groups active vs archived budgets
- Recurring rule shows next scheduled date prominently
- Debt list has two tabs: "I Owe" and "Owed to Me"
- Finance event detail shows total spend aggregate

</specifics>

<deferred>
## Deferred Ideas

- Budget notifications/push alerts (Phase 84 or later — requires workmanager)
- Recurring rule conflict detection (same category, overlapping schedules)
- Split debt among multiple people
- Event budget limits

</deferred>

<canonical_refs>
## Canonical Refs

- `.planning/ROADMAP.md` — Phase 83 success criteria (lines ~1215–1240)
- `lib/core/api/expenses_api_paths.dart` — extend with new paths
- `lib/features/expenses/models/expenses_models.dart` — extend with new models
- `lib/features/expenses/data/expenses_repository.dart` — extend with new methods
- `.planning/phases/phase-82/82-02-SUMMARY.md` — controller patterns to replicate
- `.planning/phases/phase-82/82-03-SUMMARY.md` — UI screen patterns to replicate
</canonical_refs>
