---
phase: 16-maintenance-crud-and-global-screen
plan: "02"
subsystem: maintenance-ui-layer
tags: [flutter, riverpod, material3, tabbar, widget-tests]
dependency_graph:
  requires:
    - maintenanceControllerProvider
    - MaintenanceState
    - MaintenanceFilterStatus
    - MaintenanceEntrySummary
    - MaintenancePage
  provides:
    - MaintenanceEntryCard
    - MaintenanceScreen
  affects:
    - lib/features/maintenance/ui/maintenance_screen.dart
    - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
tech_stack:
  added: []
  patterns:
    - ConsumerWidget (card) + ConsumerStatefulWidget (screen + tab body)
    - AutomaticKeepAliveClientMixin on tab body
    - SingleTickerProviderStateMixin on screen state
    - addPostFrameCallback for lazy load trigger
    - TabController listener for switchTab
    - NotificationListener<ScrollNotification> for pagination
    - RefreshIndicator for pull-to-refresh
    - AlertDialog confirmation before destructive mutation
    - showModalBottomSheet + post-close .load() reload
key_files:
  created:
    - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
    - lib/features/maintenance/ui/maintenance_screen.dart
    - test/features/maintenance/maintenance_screen_test.dart
  modified: []
decisions:
  - "Used SingleTickerProviderStateMixin (not TickerProviderStateMixin) — screen has exactly 2 tabs, project convention uses Single where tabs are fixed"
  - "Reused existing MaintenanceFormSheet (item-scoped) for edit; after sheet pops global controller.load() refreshes the global list — no ProviderScope override needed"
  - "Made HoomiColors access null-safe (fallback to HoomiColors.light) so widget tests run without full theme wiring"
  - "mutationError snackbar differentiates: if entry is scheduled shows markCompleteErrorSnackbar, else deleteErrorSnackbar — acceptable per plan discretion"
metrics:
  duration: "~20 minutes"
  completed: "2026-05-15"
  tasks: 2
  files_created: 3
  files_modified: 0
---

# Phase 16 Plan 02: Maintenance UI Layer Summary

MaintenanceEntryCard (ConsumerWidget, full card anatomy with 3 action buttons) and MaintenanceScreen (ConsumerStatefulWidget, TabBar + TabBarView, AutomaticKeepAliveClientMixin per tab, all state branches) built against HoomiColors/HoomiSpacing tokens, consuming maintenanceControllerProvider from Plan 01. 5 widget test stubs added — all 15 maintenance tests pass.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | MaintenanceEntryCard widget | 6d49f3a | maintenance_entry_card.dart |
| 2 | MaintenanceScreen + widget test stubs | 260fdcf | maintenance_screen.dart, maintenance_screen_test.dart |

## Verification Results

- `flutter analyze --no-fatal-infos lib/features/maintenance/`: No issues found
- `flutter test test/features/maintenance/`: 15/15 passing (10 controller + 5 widget)

## Deviations from Plan

### Auto-fixed: HoomiColors null safety for tests

**Rule 2 - Missing critical functionality**

**Found during:** Task 2

**Issue:** `Theme.of(context).extension<HoomiColors>()!` crashes with null check operator in widget tests because `MaterialApp` in tests does not register `HoomiColors` as a theme extension.

**Fix:** Changed `!` to `?? HoomiColors.light` fallback in both `maintenance_screen.dart` and `maintenance_entry_card.dart`. Production apps always have `HoomiColors` registered; fallback is defense-in-depth for tests and error boundary.

**Files modified:** maintenance_screen.dart, maintenance_entry_card.dart

**Commit:** 6d49f3a, 260fdcf

### Test 3 timer fix

**Rule 1 - Bug fix**

**Found during:** Task 2

**Issue:** Original Test 3 used `Future.delayed(60s)` which left a pending timer causing a Flutter test invariant assertion failure.

**Fix:** Changed to a 100ms delay and added `await tester.pump(200ms)` at end to drain timers before test teardown.

**Files modified:** maintenance_screen_test.dart

## Known Stubs

None — MaintenanceScreen and MaintenanceEntryCard wire directly to `maintenanceControllerProvider` and render real data from the API.

## Threat Flags

None — UI layer only; no new network endpoints. Card navigation uses `entry.itemId` from API response (T-16-04 accepted). Pagination guard present (T-16-05 mitigated).

## Self-Check: PASSED

- lib/features/maintenance/ui/widgets/maintenance_entry_card.dart: FOUND
- lib/features/maintenance/ui/maintenance_screen.dart: FOUND
- test/features/maintenance/maintenance_screen_test.dart: FOUND
- Commits 6d49f3a and 260fdcf: FOUND
- flutter analyze: No issues
- flutter test: 15/15 passing
