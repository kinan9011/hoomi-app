---
phase: 21-reports-screen
plan: "05"
subsystem: routing
tags: [flutter, go_router, navigation, riverpod, tdd, reports, routing]

dependency_graph:
  requires:
    - 21-04
  provides:
    - /reports route (GoRoute in app_router.dart)
    - AppRoutes.reports constant
    - Reports entry in pinnedModuleDestinations
    - RPT-05 GREEN
  affects:
    - human verification (plan 05 checkpoint)

tech-stack:
  added: []
  patterns:
    - MockAuthTokenStore extends Mock implements AuthTokenStore — avoids FlutterSecureStorage constructor in routing tests
    - _StubAuthController extends AuthController with pre-set state — clean route test setup without broken _MemoryStorage pattern
    - Null-Dio repository stubs (_NullDashboardRepository, _NullLocationsRepository, etc.) — load()/refresh() overrides prevent network calls in tests

key-files:
  created: []
  modified:
    - lib/core/routing/app_router.dart
    - lib/core/routing/navigation_destinations.dart
    - test/core/routing/reports_route_test.dart

key-decisions:
  - "RPT-05 test avoids _MemoryStorage anti-pattern (pre-existing breakage in app_router_test.dart) — uses mocktail Mock implements AuthTokenStore instead of concrete fake"
  - "Pre-existing test failures (app_smoke_test, adaptive_shell_test, app_router_test, module_drawer_test, etc.) are out of scope — confirmed failing on baseline before plan-05 changes"
  - "/reports route added to StatefulShellBranch[0] (same branch as /calendar, /maintenance, /templates) — consistent with established pattern"
  - "Reports drawer entry inserted after calendar in pinnedModuleDestinations — alphabetical grouping within module list"

requirements-completed: [RPT-05]

duration: ~25min
completed: 2026-05-16
---

# Phase 21 Plan 05: Routing, Drawer, RPT-05 Summary

**GoRoute /reports registered in StatefulShellBranch, Reports drawer entry added, AppRoutes.reports in _protectedPaths, RPT-05 GREEN using mocktail-based stub pattern**

## Performance

- **Duration:** ~25 min
- **Started:** 2026-05-16T11:00:00Z
- **Completed:** 2026-05-16T11:25:00Z
- **Tasks:** 2 auto (+ 1 checkpoint pending human verify)
- **Files modified:** 3

## Accomplishments

- Registered GoRoute(path: AppRoutes.reports, builder: → const ReportsScreen()) in StatefulShellBranch
- Added AppRoutes.reports constant ('/reports') and added to _protectedPaths (T-21-11 threat mitigation)
- Added HoomiNavigationDestination(id: 'reports', icon: Icons.summarize_outlined) to pinnedModuleDestinations
- Added _reportsModuleLabel function referencing l10n.reportsModule
- Replaced fail() stub in reports_route_test.dart with real widget test — RPT-05 PASSES
- All 5 RPT tests GREEN confirmed (RPT-01..05)
- flutter analyze --no-fatal-infos: 0 errors project-wide

## Task Commits

| Task | Name | Commit | Type |
|------|------|--------|------|
| 1 | Register /reports route, constant, _protectedPaths, drawer entry | 2674b88 | feat |
| 2 | Implement RPT-05 test | f62abfe | feat |

## Files Created/Modified

- `lib/core/routing/app_router.dart` — /reports GoRoute, AppRoutes.reports constant, _protectedPaths entry
- `lib/core/routing/navigation_destinations.dart` — reports HoomiNavigationDestination in pinnedModuleDestinations, _reportsModuleLabel function
- `test/core/routing/reports_route_test.dart` — RPT-05 widget test: find.byType(ReportsScreen) at /reports with authenticated state

## Decisions Made

- RPT-05 test uses `_MockAuthTokenStore extends Mock implements AuthTokenStore` (mocktail) to avoid the broken `_MemoryStorage → FlutterSecureStorage` pattern that pre-exists in app_router_test.dart, adaptive_shell_test.dart, module_drawer_test.dart, and app_smoke_test.dart
- Test uses `_StubAuthController extends AuthController` with pre-set state to bypass `checkSession()` without needing a working token store

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Avoided broken _MemoryStorage pattern for RPT-05**
- **Found during:** Task 2 (RPT-05 test compilation)
- **Issue:** All existing routing tests (app_router_test.dart, adaptive_shell_test.dart, module_drawer_test.dart) use `_FakeTokenStore() : super(_MemoryStorage())` which fails with "The argument type '_MemoryStorage' can't be assigned to the parameter type 'FlutterSecureStorage'". Pre-existing breakage — baseline confirmed failing before plan-05 changes.
- **Fix:** RPT-05 test written with `_MockAuthTokenStore extends Mock implements AuthTokenStore` (mocktail) — compiles and passes
- **Files modified:** test/core/routing/reports_route_test.dart
- **Commit:** f62abfe

### Out-of-Scope Pre-existing Failures (logged, not fixed)

The following test files fail to load in the main repo on baseline (before plan-05 changes). They are out of scope per deviation rule scope boundary:
- test/app_smoke_test.dart — `_MemoryStorage → FlutterSecureStorage` + `ItemsState.viewMode`
- test/core/routing/app_router_test.dart — same
- test/core/routing/adaptive_shell_test.dart — `_MemoryStorage → FlutterSecureStorage`
- test/core/routing/module_drawer_test.dart — same
- test/features/auth/auth_app_flow_test.dart — same
- test/features/auth/login_screen_test.dart — same
- test/features/auth/two_factor_screen_test.dart — same
- test/features/auth/register_screen_test.dart — same
- test/features/dashboard/dashboard_screen_test.dart — `ItemsState.viewMode`
- test/features/items/items_list_screen_test.dart — likely same
- test/features/maintenance/maintenance_controller_test.dart — same

These are tracked in deferred-items.md for future resolution.

## Test Results

- RPT-01: GREEN (reports_screen_test.dart)
- RPT-02: GREEN (insurance_report_controller_test.dart)
- RPT-03: GREEN (label_sheet_controller_test.dart, 6 sub-tests)
- RPT-04: GREEN (bom_report_controller_test.dart, 4 sub-tests)
- RPT-05: GREEN (reports_route_test.dart) ← this plan

## Known Stubs

None — all routing and navigation wiring is fully implemented.

## Checkpoint Pending

Task 3 is a `checkpoint:human-verify` — human must run `flutter run`, open the module drawer, navigate to Reports, and verify the 3 report cards are visible and functional.

## Threat Surface Scan

- T-21-11 mitigated: AppRoutes.reports added to _protectedPaths — unauthenticated access to /reports redirects to /login via GoRouter guard
- T-21-12 accepted: Reports drawer entry visible to all authenticated users; no new network surface introduced by routing registration

## Self-Check: PASSED

- lib/core/routing/app_router.dart: FOUND, contains AppRoutes.reports + GoRoute + _protectedPaths entry
- lib/core/routing/navigation_destinations.dart: FOUND, contains id: 'reports' + _reportsModuleLabel
- test/core/routing/reports_route_test.dart: FOUND, no fail() call, real assertion present
- Commit 2674b88: FOUND
- Commit f62abfe: FOUND
- flutter analyze --no-fatal-infos: 0 errors CONFIRMED
- RPT-05 GREEN: CONFIRMED (main repo test run +17 passed)

---
*Phase: 21-reports-screen*
*Completed: 2026-05-16*
