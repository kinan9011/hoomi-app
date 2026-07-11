---
phase: 35-new-and-missing-screens
plan: 02
subsystem: ui
tags: [go_router, routing, flutter, riverpod, dio]

# Dependency graph
requires:
  - phase: 34-shell-and-navigation
    provides: GoRouter shell structure, AppRoutes class, _isProtectedPath pattern
provides:
  - AppRoutes.onboarding, AppRoutes.tags, AppRoutes.locationDetail(id), AppRoutes.tagDetail(id) constants
  - /onboarding top-level GoRoute (unauthenticated, not in _protectedPaths)
  - /locations/:id child route under /locations GoRoute
  - /tags GoRoute with /tags/:id child in items+locations shell branch
  - _isProtectedPath extended to cover /locations/* and /tags/*
  - LocationsRepository.getLocation(String id) via _guard + _dio.get
affects:
  - 35-03-splash-screen (uses /loading route, firstRunProvider)
  - 35-04-onboarding-screen (navigates to AppRoutes.onboarding)
  - 35-06-location-detail-screen (replaces SizedBox.shrink() placeholder)
  - 35-07-tag-detail-screen (replaces SizedBox.shrink() placeholder)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Forward-reference placeholder: SizedBox.shrink() with TODO comment for screens not yet created"
    - "_isProtectedPath extended with startsWith guards for new detail routes"

key-files:
  created: []
  modified:
    - lib/core/routing/app_router.dart
    - lib/features/locations/data/locations_repository.dart

key-decisions:
  - "Used SizedBox.shrink() placeholder builders for LocationDetailScreen and TagDetailScreen (not yet created in Plans 35-06/35-07) to keep router compilable"
  - "/tags GoRoute placed in items+locations shell branch (branch 1) — consistent with /locations placement; plan description of 'branch 2' referred to semantic grouping, not branch index"
  - "getLocation(String id) added immediately after fetchLocationTree() per plan spec using identical _guard() pattern"

patterns-established:
  - "Forward-reference placeholder: import omitted, builder returns const SizedBox.shrink() with TODO(plan-id) comment pointing to the plan that will wire the real screen"

requirements-completed:
  - SCR-01
  - SCR-02
  - SCR-04
  - SCR-05

# Metrics
duration: 12min
completed: 2026-05-19
---

# Phase 35 Plan 02: Router Extensions & Repository Method Summary

**4 new AppRoutes constants/methods, 3 new GoRoute registrations, _isProtectedPath guards for /locations/* and /tags/*, and LocationsRepository.getLocation(id) enabling all Wave 2/3 detail screen plans**

## Performance

- **Duration:** 12 min
- **Started:** 2026-05-19T00:00:00Z
- **Completed:** 2026-05-19T00:12:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments
- Extended AppRoutes with onboarding, tags, locationDetail(id), tagDetail(id) — foundational constants for all Phase 35 screens
- Registered /onboarding (top-level, unauthenticated), /locations/:id (child), /tags + /tags/:id (new branch route) in GoRouter
- Protected /locations/* and /tags/* via _isProtectedPath startsWith checks (threat T-35-03 mitigated)
- Added LocationsRepository.getLocation(String id) following existing _guard + _dio.get pattern

## Task Commits

Each task was committed atomically:

1. **Task 1: Add AppRoutes constants and GoRoute entries for Phase 35 screens** - `fdfc682` (feat)
2. **Task 2: Add getLocation(String id) to LocationsRepository** - `cdbca51` (feat)

## Files Created/Modified
- `lib/core/routing/app_router.dart` - 4 new AppRoutes constants/methods, /onboarding top-level GoRoute, /locations/:id child route, /tags GoRoute with /tags/:id child, _isProtectedPath extended
- `lib/features/locations/data/locations_repository.dart` - getLocation(String id) method added

## Decisions Made
- Used `SizedBox.shrink()` placeholder builders for LocationDetailScreen and TagDetailScreen (created in Plans 35-06/35-07) rather than importing non-existent files. Avoids compile errors while plans execute in parallel.
- /tags GoRoute placed alongside /locations in the items+locations shell branch (branch 1). The plan's reference to "branch 2" matched the semantic grouping; actual branch index is 1.
- /onboarding GoRoute is intentionally NOT added to `_protectedPaths` or `_authOnlyPaths` (D-05, T-35-02 mitigated).

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing Critical] Omitted non-existent screen imports to prevent compile failure**
- **Found during:** Task 1
- **Issue:** Plan instructed importing `location_detail_screen.dart` and `tag_detail_screen.dart` which don't exist yet (created in Plans 35-06/35-07). Importing non-existent files would fail compilation for all other plans in the wave.
- **Fix:** Used SizedBox.shrink() placeholder builders with TODO comments (explicitly allowed as alternative in the plan spec). Imports omitted until files are created.
- **Files modified:** lib/core/routing/app_router.dart
- **Verification:** flutter analyze lib/core/routing/app_router.dart — No issues found
- **Committed in:** fdfc682 (Task 1 commit)

---

**Total deviations:** 1 auto-fixed (Rule 2 — forward-reference import prevention)
**Impact on plan:** No scope change. Placeholder approach explicitly documented in plan as acceptable alternative. Real screens wired by Plans 35-06/35-07.

## Issues Encountered
None.

## Threat Mitigation Confirmed
- T-35-02 (Elevation of Privilege — /onboarding): /onboarding NOT in _protectedPaths. Verified by grep.
- T-35-03 (Elevation of Privilege — /locations/:id, /tags/:id): _isProtectedPath extended with startsWith guards. Verified at line 599-600.

## Next Phase Readiness
- All Phase 35 route constants available for import by all subsequent plans
- Wave 2/3 plans (35-03 through 35-07) can navigate to these routes without additional router changes
- Plans 35-06 and 35-07 must replace SizedBox.shrink() placeholders with real screen widgets once created

---
*Phase: 35-new-and-missing-screens*
*Completed: 2026-05-19*
