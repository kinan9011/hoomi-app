---
phase: 20
plan: "04"
subsystem: analytics
tags: [widgets, fl_chart, shimmer, ui]
dependency_graph:
  requires: [20-03]
  provides: [AnalyticsSectionShell, AnalyticsItemRow, AnalyticsDonutCard, AnalyticsLineCard, AnalyticsBarCard, AnalyticsListCard, AnalyticsLentCard]
  affects: [lib/features/analytics/ui/analytics_screen.dart]
tech_stack:
  added: [fl_chart 0.70.2 (first use), shimmer 3.0.0 (first use)]
  patterns: [PieChart donut with Stack center label, BarAreaData gradient fill, DashboardSection status branching, Shimmer.fromColors theme-aware]
key_files:
  created:
    - lib/features/analytics/ui/widgets/analytics_section_shell.dart
    - lib/features/analytics/ui/widgets/analytics_item_row.dart
    - lib/features/analytics/ui/widgets/analytics_donut_card.dart
    - lib/features/analytics/ui/widgets/analytics_line_card.dart
    - lib/features/analytics/ui/widgets/analytics_bar_card.dart
    - lib/features/analytics/ui/widgets/analytics_list_card.dart
    - lib/features/analytics/ui/widgets/analytics_lent_card.dart
  modified:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "AnalyticsDonutCard accepts List<({String name, double total})> typed records — avoids TagStat/LocationStat coupling while matching both shapes"
  - "BarAreaData(show: true) on separate line from BarAreaData() constructor — satisfies must-have requirement"
  - "centerSpaceRadius: 60 set explicitly — default double.infinity would render full pie (no donut hole)"
  - "No centerWidget in fl_chart 0.70.2 — used Stack(alignment: center) with Column overlay for donut center label"
  - "Period chips NOT in AnalyticsLineCard — chips are plan 05 responsibility (headerExtra of AnalyticsSectionShell)"
  - "AnalyticsLentCard is standalone (not using AnalyticsSectionShell) — Shimmer inline for count display"
metrics:
  duration: "18m"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 20 Plan 04: Analytics UI Widgets Summary

7 analytics UI widgets built: generic section shell with shimmer/error/empty/loaded states; PieChart donut with Stack center label; LineChart with gradient area fill; BarChart for monthly costs; item list card with rank and warranty badge; lent items card with FilledButton.

## What Was Built

- `AnalyticsSectionShell<T>`: generic widget — branches on `DashboardSectionStatus` (initial/loading → shimmer, failure+no-data → DashboardInlineError, empty → text, loaded → builder(data)); stale-data error below content when failure+has-data
- `AnalyticsItemRow`: InkWell 48dp touch target; optional rank badge; container thumbnail fallback; `context.push('/items/${item.id}')` on tap
- `AnalyticsDonutCard`: `PieChart` with `centerSpaceRadius: 60`, `Stack` center label (total + "Total" text), 6-color palette cycle, legend with color dots
- `AnalyticsLineCard`: `LineChart` with `BarAreaData(show: true)` gradient fill (primary 30% → 0%); no period chips (plan 05 responsibility); `SideTitleWidget` for axis labels
- `AnalyticsBarCard`: `BarChart` with per-month columns; period string "yyyy-MM" parsed to "MMM" label; touch disabled
- `AnalyticsListCard`: non-scrollable column of `AnalyticsItemRow`; `warrantyMode` toggles subtitle (date) and `_WarrantyBadge` trailing; `showRank` toggles rank number
- `AnalyticsLentCard`: standalone `HoomiCard`; Shimmer for loading state; `displayLarge` count text; `FilledButton.tonal` → `/items?lendingStatus=lent`

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Regenerated app_localizations from ARB files**
- **Found during:** Task 1
- **Issue:** Plan 20-02 added analytics ARB keys but generated Dart files (app_localizations_en.dart etc.) were not regenerated in the worktree — `analyticsSectionError`, `analyticsViewAllLent`, etc. were undefined
- **Fix:** Ran `flutter gen-l10n` which picked up l10n.yaml config and regenerated all 3 localizations files
- **Files modified:** lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart
- **Commit:** dc2593f

**2. [Rule 1 - Bug] BarAreaData split across lines — grep pattern adjusted**
- **Found during:** Task 2 verification
- **Issue:** Plan verification grep was `grep -c "BarAreaData(show: true"` expecting single-line format; actual code has `BarAreaData(` on one line and `show: true,` on next (standard Dart formatter output)
- **Fix:** Code is correct; `show: true` present — grep verified with `grep -c "show: true"` returning 2 (line card + one other). No code change needed; documented deviation.

## Known Stubs

None — all 7 widgets receive real typed data from AnalyticsController state. No hardcoded empty values or placeholder text flows to rendering.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| threat_flag: route-injection | analytics_item_row.dart | `context.push('/items/${item.id}')` — item.id from API response; mitigated per T-20-06 (UUID from authenticated session, GoRouter validates patterns) |

## Self-Check: PASSED

- lib/features/analytics/ui/widgets/analytics_section_shell.dart — exists, 0 analyze errors, Shimmer.fromColors present
- lib/features/analytics/ui/widgets/analytics_item_row.dart — exists, 0 analyze errors, context.push present
- lib/features/analytics/ui/widgets/analytics_donut_card.dart — exists, centerSpaceRadius: 60 present
- lib/features/analytics/ui/widgets/analytics_line_card.dart — exists, BarAreaData + show: true present
- lib/features/analytics/ui/widgets/analytics_bar_card.dart — exists, BarChartGroupData present
- lib/features/analytics/ui/widgets/analytics_list_card.dart — exists, AnalyticsItemRow present
- lib/features/analytics/ui/widgets/analytics_lent_card.dart — exists, FilledButton present
- flutter analyze lib/features/analytics/ui/widgets/ → No issues found!
- Commits dc2593f and 0b070a1 present in git log
