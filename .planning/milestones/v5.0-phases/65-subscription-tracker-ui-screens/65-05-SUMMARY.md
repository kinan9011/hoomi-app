---
phase: 65-subscription-tracker-ui-screens
plan: "05"
subsystem: subscription-tracker-ui
tags: [flutter, riverpod, list-screen, expenses-screen, search, filter, chart]
dependency_graph:
  requires: [65-02, 65-03]
  provides: [subscription_tracker_list_screen, subscription_tracker_expenses_screen]
  affects: []
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget, ConsumerWidget, AsyncValue.when, ListView.separated, FilterChip, PopupMenuButton]
key_files:
  created:
    - lib/features/subscription_tracker/ui/subscription_tracker_list_screen.dart
    - lib/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart
  modified:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_ar.dart
    - lib/l10n/app_localizations_en.dart
decisions:
  - "Status filter maps string to bool? active + bool pausedOnly — controller has no 'status' string param, uses active:bool? + setPausedOnly()"
  - "Removed density param from _buildBody; pass density directly to SubscriptionCard"
  - "MonthlySpend.total (not .amount) — actual generated field name from freezed model"
metrics:
  duration_minutes: 35
  completed_date: "2026-05-22"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 65 Plan 05: List Screen + Expenses Screen Summary

Implemented searchable/filterable subscription list and expenses analytics screen with 12-month bar chart, subscriptions cost table, and stubbed export menu.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | SubscriptionTrackerListScreen | 5b471c5 | subscription_tracker_list_screen.dart, l10n files |
| 2 | SubscriptionTrackerExpensesScreen | cb0d7ae | subscription_tracker_expenses_screen.dart |

## What Was Built

**SubscriptionTrackerListScreen** (`ConsumerStatefulWidget`):
- Search field with `setSearchQuery()` debounced listener
- Horizontal scrolling filter chips: status (All/Active/Paused/Cancelled) + category (6 options) with VerticalDivider separator
- Sort `PopupMenuButton`: Name A-Z / Next billing (soonest) / Amount (highest) — client-side sort
- 4 state guards: loading+empty, error+empty, empty (filtered variant), list
- `ListView.separated` with `SubscriptionCard(density:)` + `Divider(hairlineSoft)`; onTap → `AppRoutes.subscriptionTrackerDetail(sub.id)`
- Add button → `AppRoutes.subscriptionTrackerCreate`

**SubscriptionTrackerExpensesScreen** (`ConsumerWidget`):
- Export `PopupMenuButton` with 3 items all `enabled: false` (D-04 honored)
- `expensesAsync` from `subscriptionTrackerMonthlyHistoryProvider` (FutureProvider.autoDispose)
- `listState` from `subscriptionTrackerListControllerProvider` for subscriptions table
- 4 state guards via `AsyncValue.when`; empty check: `monthlyData.every((e) => e.total == 0)`
- Data view: `SectionHeader` + `MonthlyExpenseChart(expenses, density)` + `SectionHeader` + `_ExpenseTable`
- `_ExpenseTable`: header row (Name/Monthly/Annual) + per-subscription rows with billing cycle conversion (quarterly÷3, yearly÷12, weekly×52÷12)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Wrong controller method name**
- Found during: Task 1
- Issue: Plan specified `notifier.search()` but controller exposes `setSearchQuery()`
- Fix: Used `setSearchQuery()` in listener
- Files: subscription_tracker_list_screen.dart

**2. [Rule 1 - Bug] Wrong applyFilters signature**
- Found during: Task 1
- Issue: Plan specified `applyFilters(status: String?)` but controller uses `active: bool?` + `setPausedOnly(bool)`
- Fix: Map status string → `active: bool?` + call `setPausedOnly()` for paused state
- Files: subscription_tracker_list_screen.dart

**3. [Rule 1 - Bug] Wrong model field names**
- Found during: Task 2
- Issue: Plan referenced `MonthlySpend.amount` (doesn't exist) and `TrackedSubscriptionOut.nextBillingDate` (doesn't exist)
- Fix: `MonthlySpend.total` and `TrackedSubscriptionOut.nextBilling`
- Files: subscription_tracker_expenses_screen.dart, subscription_tracker_list_screen.dart

**4. [Rule 1 - Bug] HoomiTypography not static**
- Found during: Task 2
- Issue: Plan's suggested `HoomiTypography.valueFigure(theme)` is an instance property
- Fix: `theme.extension<HoomiTypography>()!.valueFigure`
- Files: subscription_tracker_expenses_screen.dart

**5. [Rule 3 - Blocker] l10n keys not generated**
- Found during: Task 1 verification
- Issue: ARB file had new keys but generated Dart was stale
- Fix: Ran `flutter gen-l10n` to generate all new `subTracker*` keys
- Files: app_localizations.dart, app_localizations_ar.dart, app_localizations_en.dart

## Known Stubs

- Export menu (CSV/JSON/PDF): all 3 items `enabled: false` with `inkMuted` style — intentional per plan decision D-04; future plan will implement actual export

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes introduced.

## Self-Check

- [x] `subscription_tracker_list_screen.dart` exists at correct path
- [x] `subscription_tracker_expenses_screen.dart` exists at correct path
- [x] Commit 5b471c5 exists (Task 1)
- [x] Commit cb0d7ae exists (Task 2)
- [x] `flutter analyze --no-fatal-infos` exits 0

## Self-Check: PASSED
