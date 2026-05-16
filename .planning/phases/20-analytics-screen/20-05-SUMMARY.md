---
phase: 20
plan: 05
subsystem: analytics
tags: [flutter, riverpod, fl_chart, widget-tests]
dependency_graph:
  requires: [20-04]
  provides: [analytics-screen-complete]
  affects: []
tech_stack:
  added: []
  patterns: [ConsumerWidget, StateNotifier, DashboardSection, LayoutBuilder-breakpoint]
key_files:
  created: []
  modified:
    - lib/features/analytics/ui/analytics_screen.dart
    - lib/features/analytics/ui/widgets/analytics_section_shell.dart
    - test/features/analytics/analytics_screen_test.dart
decisions:
  - "Used AppTheme.lightTheme in test wrapper to satisfy HoomiColors theme extension (donut card requires it)"
  - "scrollUntilVisible not usable for period chips (multiple matches); used ensureVisible on .first instead"
  - "headerExtra renders outside shimmer/error gate so chips stay interactive during reload"
metrics:
  duration: ~15 min
  completed: 2026-05-16
---

# Phase 20 Plan 05: Analytics Screen Assembly Summary

Full ConsumerWidget analytics screen assembled; all 8 ANLT tests green.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Replace analytics_screen.dart placeholder with ConsumerWidget | a9197da | analytics_screen.dart, analytics_section_shell.dart |
| 2 | Fix ANLT-06..08 screen tests + run full test gate | 54de5bb | analytics_screen_test.dart |

## What Was Built

- `AnalyticsScreen` converted from `StatelessWidget` to `ConsumerWidget` watching `analyticsControllerProvider`
- 7 section cards in order per UI-SPEC: Category donut, Location donut, Total Value Over Time (with period chips), Maintenance Costs, Most Expensive Items, Upcoming Warranties, Lent Items
- `AnalyticsSectionShell` updated with `headerExtra: Widget?` param rendered between title row and status branch
- Period chips (1M/3M/6M/1Y/All) rendered as `headerExtra` in the Value Over Time section — stays visible during reload
- `RefreshIndicator` connected to `controller.refresh`; `LinearProgressIndicator` shown while `isRefreshing`
- Responsive horizontal padding via `constraints.breakpoint` switch (compact/medium/expanded)
- `ConstrainedBox(maxWidth: 1120)` on expanded breakpoint (matches dashboard pattern)

## Test Gate

```
flutter test test/features/analytics/ --no-pub → 8/8 PASSED (ANLT-01..08)
flutter analyze lib/features/analytics/ --no-fatal-infos → 2 infos only (pre-existing), 0 errors
dart run build_runner build --delete-conflicting-outputs → clean exit
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] ItemSummary constructor mismatch in tests**
- **Found during:** Task 2
- **Issue:** Plan's `ItemSummary(id:, name:, thumbnailUrl:, ...)` used non-existent `thumbnailUrl` param; actual model requires `assetId`, `quantity`, `createdAt`, `updatedAt`
- **Fix:** Updated test data to use correct required fields
- **Files modified:** test/features/analytics/analytics_screen_test.dart

**2. [Rule 1 - Bug] HoomiColors extension null in test environment**
- **Found during:** Task 2 test run
- **Issue:** `AnalyticsDonutCard` calls `theme.extension<HoomiColors>()!` which crashes when `MaterialApp` uses default theme
- **Fix:** Added `theme: AppTheme.lightTheme` to test wrapper
- **Files modified:** test/features/analytics/analytics_screen_test.dart

**3. [Rule 1 - Bug] Period chip tap off-screen in ANLT-08**
- **Found during:** Task 2 test run
- **Issue:** 3rd section card is below the 600px test viewport; chip at Y=769 couldn't receive tap
- **Fix:** Used `ensureVisible(find.widgetWithText(FilterChip, '1M').first)` before tapping; used `.first` because `scrollUntilVisible` threw "Too many elements" on the multiple chip matches
- **Files modified:** test/features/analytics/analytics_screen_test.dart

## Known Stubs

None — all 7 sections wire real controller state.

## Threat Flags

None — no new network endpoints or trust boundaries introduced. Screen is read-only display.

## Self-Check: PASSED

- `lib/features/analytics/ui/analytics_screen.dart` — exists, contains `analyticsControllerProvider`
- `lib/features/analytics/ui/widgets/analytics_section_shell.dart` — exists, contains `headerExtra`
- `test/features/analytics/analytics_screen_test.dart` — exists, 3 real test bodies
- Commits a9197da, 54de5bb — verified in git log
