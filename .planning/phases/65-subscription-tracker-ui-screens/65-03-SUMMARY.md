---
phase: 65-subscription-tracker-ui-screens
plan: "03"
subsystem: subscription-tracker-ui
tags: [flutter, widgets, fl_chart, subscription-tracker]
dependency_graph:
  requires:
    - 65-01  # l10n keys, edit route
    - 65-02  # CategoryBadge, BillingCycleBadge, StatsGrid, SpendBreakdownChart
  provides:
    - MonthlyExpenseChart widget
    - SubscriptionCard widget
  affects:
    - 65-05  # expenses screen consumes MonthlyExpenseChart
    - 65-06  # list screen consumes SubscriptionCard
tech_stack:
  added: []
  patterns:
    - fl_chart BarChart (mirrors ShoppingSpendingChart pattern)
    - HoomiCard with density.cardPad padding
    - Semantics wrappers for accessibility
    - NumberFormat.currency() with fallback
key_files:
  created:
    - lib/features/subscription_tracker/ui/widgets/monthly_expense_chart.dart
    - lib/features/subscription_tracker/ui/widgets/subscription_card.dart
  modified: []
decisions:
  - "Used MonthlySpend.total field (not .amount — model uses total)"
  - "nextBilling is required DateTime (not nullable) — removed null guard"
  - "HoomiDensity passed as parameter (HoomiDensityTokens is an extension, not a type)"
  - "subTrackerMonthlyHistory l10n key used for chart title (subTrackerLastMonthsChart does not exist)"
metrics:
  duration: "15m"
  completed: "2026-05-22"
  tasks_completed: 2
  files_created: 2
---

# Phase 65 Plan 03: Chart + Card Widgets Summary

**One-liner:** fl_chart BarChart widget (MonthlyExpenseChart) and list card widget (SubscriptionCard) for subscription tracker UI.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | MonthlyExpenseChart widget | f004401 | monthly_expense_chart.dart |
| 2 | SubscriptionCard widget | 3279498 | subscription_card.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Model field mismatch: MonthlySpend uses `.total` not `.amount`**
- **Found during:** Task 1
- **Issue:** Plan specified `e.value.amount` but the model's field is `total`
- **Fix:** Used `e.value.total` in BarChartRodData
- **Files modified:** monthly_expense_chart.dart

**2. [Rule 1 - Bug] Model field mismatch: TrackedSubscriptionOut uses `nextBilling` (required DateTime)**
- **Found during:** Task 2
- **Issue:** Plan specified `nextBillingDate` (nullable) but model has `nextBilling` (required DateTime)
- **Fix:** Used `subscription.nextBilling` directly without null guard
- **Files modified:** subscription_card.dart

**3. [Rule 1 - Bug] HoomiDensityTokens is an extension not a type**
- **Found during:** Task 1 implementation
- **Issue:** Plan specified `HoomiDensityTokens density` in constructor but `HoomiDensityTokens` is an extension on `HoomiDensity`
- **Fix:** Constructor accepts `HoomiDensity density` and uses `density.cardPad` (extension method)
- **Files modified:** monthly_expense_chart.dart, subscription_card.dart

**4. [Rule 3 - Blocking] Worktree branch missing lib/ files from ba749f7a**
- **Found during:** Task 1 analyze
- **Issue:** Worktree branch was on a different history (commit 233a603) that didn't include phase 64-65 foundation files (models, l10n, theme)
- **Fix:** `git checkout ba749f7a -- lib/` to populate working tree with correct foundation; only task files committed
- **Impact:** No functional change; worktree can now analyze against correct codebase

**5. [Rule 1 - Bug] l10n key `subTrackerLastMonthsChart` does not exist**
- **Found during:** Task 1 analyze
- **Issue:** Plan specified `l10n.subTrackerLastMonthsChart` but this key is not in AppLocalizations
- **Fix:** Used `l10n.subTrackerMonthlyHistory` (existing key with equivalent meaning)
- **Files modified:** monthly_expense_chart.dart

## Known Stubs

None — both widgets fully implement their contracts with real data fields.

## Threat Flags

T-65-06 mitigated: `NumberFormat.currency()` wrapped in try/catch with fallback `'${currency} ${amount.toStringAsFixed(2)}'` as specified.

## Self-Check

- [x] monthly_expense_chart.dart exists at lib/features/subscription_tracker/ui/widgets/monthly_expense_chart.dart
- [x] subscription_card.dart exists at lib/features/subscription_tracker/ui/widgets/subscription_card.dart
- [x] Commit f004401 exists (MonthlyExpenseChart)
- [x] Commit 3279498 exists (SubscriptionCard)
- [x] `flutter analyze lib/features/subscription_tracker/ui/widgets/ --no-fatal-infos` exits 0

## Self-Check: PASSED
