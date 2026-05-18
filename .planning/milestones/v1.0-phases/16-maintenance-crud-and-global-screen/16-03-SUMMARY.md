---
phase: 16-maintenance-crud-and-global-screen
plan: "03"
subsystem: routing-and-navigation
tags: [go_router, navigation, maintenance, routing]
dependency_graph:
  requires:
    - maintenanceRepositoryProvider (16-01)
    - MaintenanceScreen widget (16-02)
  provides:
    - GoRoute /maintenance inside StatefulShellRoute branch 0
    - AppRoutes.maintenance constant
    - pinnedModuleDestinations maintenance entry
  affects:
    - lib/core/routing/app_router.dart
    - lib/core/routing/navigation_destinations.dart
tech_stack:
  added: []
  patterns:
    - GoRoute inside existing StatefulShellBranch (no new branch)
    - String literal in navigation_destinations.dart to avoid circular import
key_files:
  created: []
  modified:
    - lib/core/routing/app_router.dart
    - lib/core/routing/navigation_destinations.dart
decisions:
  - Used string literal '/maintenance' in navigation_destinations.dart instead of AppRoutes.maintenance to avoid circular import (app_router.dart already imports navigation_destinations.dart)
  - GoRoute added inside branch 0 routes list (after collections), not as a new StatefulShellBranch — branch count remains 5
metrics:
  duration: ~8 minutes
  completed: 2026-05-15
  tasks_completed: 2
  tasks_total: 2
  checkpoint_auto_approved: 1
---

# Phase 16 Plan 03: Routing and Navigation Wiring Summary

Wire MaintenanceScreen into GoRouter branch 0 and module drawer via pinnedModuleDestinations.

## Tasks Completed

### Task 1: Wire router — AppRoutes, GoRoute, _protectedPaths

- Added `import '../../features/maintenance/ui/maintenance_screen.dart'` (alphabetically after locations import)
- Added `static const maintenance = '/maintenance'` to AppRoutes class (after collections)
- Added `GoRoute(path: AppRoutes.maintenance, builder: ... MaintenanceScreen())` inside branch 0's routes list (after collections GoRoute)
- Added `AppRoutes.maintenance` to `_protectedPaths` const set (T-16-06 threat mitigation)
- StatefulShellRoute branch count remains exactly 5 (verified with grep)
- `flutter analyze lib/core/routing/app_router.dart` — No issues found

**Commit:** 2b6e14b

### Task 2: Add maintenance to navigation destinations

- Inserted maintenance `HoomiNavigationDestination` into `pinnedModuleDestinations` after 'locations', before 'pantry'
- Used string literal `'/maintenance'` as route value (circular import prevention — app_router.dart imports navigation_destinations.dart)
- Icon: `Icons.build_outlined`
- Added `_maintenanceModuleLabel` function at bottom of file: `l10n.maintenanceModule`
- `flutter analyze lib/core/routing/` — No issues found

**Commit:** c3aec02

### Task 3: Human Verification Checkpoint

⚡ Auto-approved (AUTO_MODE=true): human verification deferred to device testing

_What was built:_
- GoRoute /maintenance wired into branch 0 of the StatefulShellRoute
- Maintenance entry added to pinnedModuleDestinations (drawer), position: after locations, before pantry
- AppRoutes.maintenance constant added and _protectedPaths entry added (auth guard active)
- flutter analyze clean on all routing files

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Circular Import Prevention] Used string literal for route in navigation_destinations.dart**
- **Found during:** Task 2
- **Issue:** app_router.dart imports navigation_destinations.dart. Importing app_router.dart from navigation_destinations.dart would create a circular dependency.
- **Fix:** Used the string literal `'/maintenance'` instead of `AppRoutes.maintenance` in the navigation destination's route field. This matches the pattern already used by all other existing destinations in the file (e.g., `route: '/items'`, `route: '/locations'`).
- **Files modified:** lib/core/routing/navigation_destinations.dart
- **Commit:** c3aec02

## Verification Results

- `flutter analyze lib/core/routing/app_router.dart` — No issues found
- `flutter analyze lib/core/routing/navigation_destinations.dart lib/core/routing/` — No issues found
- `flutter analyze` (full project) — 82 pre-existing issues in test files only (items_list_screen_test.dart missing `viewMode` parameter from Phase 15); zero issues in routing files
- `flutter gen-l10n` — Ran successfully
- StatefulShellRoute branch count: 5 (unchanged)

## Known Stubs

None — this plan is wiring only; no new UI or data stubs introduced.

## Threat Flags

None — T-16-06 (auth guard) and T-16-07 (branch alignment) both addressed per threat model.

## Self-Check: PASSED

- [x] lib/core/routing/app_router.dart modified with 4 changes (import, constant, GoRoute, _protectedPaths)
- [x] lib/core/routing/navigation_destinations.dart modified with 2 changes (destination entry, label function)
- [x] Commit 2b6e14b exists (Task 1)
- [x] Commit c3aec02 exists (Task 2)
- [x] 5 StatefulShellBranch entries confirmed
- [x] No new STATE.md or ROADMAP.md modifications
