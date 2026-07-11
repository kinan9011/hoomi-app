---
phase: 34
plan: "01"
subsystem: routing/l10n
tags: [navigation, l10n, go_router, routing]
dependency_graph:
  requires: []
  provides:
    - AppRoutes.more
    - AppRoutes.appearance
    - primaryDestinations (4 entries)
    - l10n keys: home, more, appearance, homeSettings, peopleAndRoles, appearance*
  affects:
    - lib/core/routing/app_router.dart
    - lib/core/routing/navigation_destinations.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
tech_stack:
  added: []
  patterns:
    - top-level GoRoute for pushed screens (scan, appearance)
    - StatefulShellBranch for tab destinations
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/core/routing/navigation_destinations.dart
    - lib/core/routing/app_router.dart
decisions:
  - "Dashboard tab uses Icons.home_outlined and l10n.home label (not dashboard)"
  - "/scan is a top-level pushed route, not a tab branch"
  - "/profile routes live in dashboard branch (index 0)"
  - "MoreMenuScreen and AppearanceScreen are forward imports — Wave 2 creates them"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-18"
  tasks_completed: 3
  files_changed: 4
---

# Phase 34 Plan 01: Shell & Navigation Foundation Summary

**One-liner:** Routing and l10n foundation — 4-tab shell (home/items/analytics/more), /scan and /appearance as top-level GoRoutes, 19 new l10n keys for Phase 34 UI.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add 19 l10n keys to app_en.arb and app_ar.arb | 99e5e6a | lib/l10n/app_en.arb, lib/l10n/app_ar.arb |
| 2 | Restructure navigation_destinations.dart — 4 primary destinations | fcd9836 | lib/core/routing/navigation_destinations.dart |
| 3 | Restructure app_router.dart — 4 branches, /scan and /appearance top-level | 50e248c | lib/core/routing/app_router.dart |

## Deviations from Plan

### Forward Imports (Expected — Plan-Acknowledged)

**[Plan-Acknowledged] MoreMenuScreen and AppearanceScreen forward imports**
- **Found during:** Task 3
- **Issue:** `flutter analyze` reports 4 errors for missing `more_menu_screen.dart` and `appearance_screen.dart`
- **Status:** Expected — plan explicitly states "Since Plans 02/03/04 run in parallel (Wave 2), this is expected." Acceptance criteria reads "exits with 0 errors (ignoring unresolved MoreMenuScreen/AppearanceScreen imports — those are Wave 2 files)"
- **Resolution:** Forward imports committed; Wave 2 plans 03 and 04 will create these files

## Known Stubs

None — this plan only modifies routing and l10n infrastructure, no UI stubs.

## Threat Flags

None — /more and /appearance added to `_protectedPaths` as required by T-34-01. /profile routes remain protected via both `_protectedPaths` membership and `_isProtectedPath` prefix check (`path.startsWith('/profile/')`).

## Self-Check: PASSED

- lib/l10n/app_en.arb: 19 keys added, confirmed by flutter gen-l10n exit 0
- lib/l10n/app_ar.arb: 19 keys added
- navigation_destinations.dart: 4 primaryDestinations, id 'more' present, Icons.home_outlined present, no scan/profile entries — flutter analyze: 0 issues
- app_router.dart: 4 StatefulShellBranches confirmed (grep -c = 4), AppRoutes.more/appearance constants present, /scan top-level GoRoute, /profile in dashboard branch, both in _protectedPaths
- Commits: 99e5e6a, fcd9836, 50e248c all exist
