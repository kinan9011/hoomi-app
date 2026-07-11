---
phase: 44-locations-tags-templates
plan: "04"
subsystem: locations-ui
tags: [locations, floor-plan, items-list, routing, navigation]
dependency_graph:
  requires: [44-03]
  provides: [LOC-01, LOC-03]
  affects: [app_router, location_detail_screen]
tech_stack:
  added: []
  patterns: [ConsumerWidget, GoRouter nested route, PopupMenuButton, FloatingActionButton.extended, SliverList pagination]
key_files:
  created: []
  modified:
    - lib/features/locations/ui/location_detail_screen.dart
    - lib/core/routing/app_router.dart
decisions:
  - "Used _openFloorPlan helper that accepts locationName param to pass as extra to GoRouter"
  - "Upload floor plan button shown via state.floorPlan == null conditional sliver"
  - "LocationDeleteDialog.show requires childCount and itemCount — sourced from state"
metrics:
  duration: "8 minutes"
  completed: "2026-05-20T10:46:08Z"
  tasks_completed: 2
  files_changed: 2
---

# Phase 44 Plan 04: LocationDetailScreen + Floor Plan Route Summary

**One-liner:** LocationDetailScreen completed with items list/pagination, FAB, PopupMenuButton CRUD, floor plan wiring, and GoRouter floor-plan nested route added to app_router.dart.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add floor-plan route to app_router.dart | 97ef4f6 | lib/core/routing/app_router.dart |
| 2 | Update LocationDetailScreen — items list, FAB, PopupMenu, floor plan | 6347a96 | lib/features/locations/ui/location_detail_screen.dart |

## What Was Built

**app_router.dart:**
- Added `import '../../features/locations/ui/floor_plan_screen.dart'`
- Added nested `GoRoute(path: 'floor-plan')` under the `/locations/:id` route, building `FloorPlanScreen(locationId, locationName: state.extra as String?)`
- Added `AppRoutes.floorPlan(String locationId)` static method returning `/locations/$locationId/floor-plan`

**location_detail_screen.dart:**
- Added `PopupMenuButton<String>` in AppBar actions with "Edit location" (opens `LocationFormSheet`) and "Delete location" (opens `LocationDeleteDialog`) items
- Added `FloatingActionButton.extended` — "Create item here" — navigating to `/items/new?locationId=<id>`
- Replaced `_openFloorPlan` SnackBar stub with `context.push(AppRoutes.floorPlan(locationId), extra: locationName)`
- Added "Upload floor plan" `OutlinedButton.icon` sliver shown when `state.floorPlan == null`
- Added "ITEMS AT THIS LOCATION" section header with `state.total` count
- Added items loading state (`CircularProgressIndicator` when items empty + loading)
- Added items empty state (`EmptyStateView`)
- Added `SliverList` of `ItemCard` widgets with tap → `AppRoutes.itemDetail(item.id)` navigation
- Added pagination footer: `LinearProgressIndicator` during `isLoadingMore`, `TextButton("Load more items")` when `hasMore` and not loading

## Deviations from Plan

None — plan executed exactly as written.

## Verification Results

- `dart analyze lib/features/locations/ui/location_detail_screen.dart` → 0 errors
- `dart analyze lib/core/routing/app_router.dart` → 0 errors
- `grep -c "ItemCard" location_detail_screen.dart` → 1
- `grep -c "floatingActionButton" location_detail_screen.dart` → 1
- `grep -c "floorPlan|floor-plan|FloorPlanScreen" app_router.dart` → 3

## Known Stubs

None.

## Threat Flags

None — all changes are pure UI routing/navigation with no new network endpoints, auth paths, or schema changes.

## Self-Check: PASSED

- lib/features/locations/ui/location_detail_screen.dart: FOUND
- lib/core/routing/app_router.dart: FOUND
- Commit 97ef4f6: FOUND
- Commit 6347a96: FOUND
