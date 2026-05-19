---
phase: 35-new-and-missing-screens
plan: 06
subsystem: ui
tags: [flutter, riverpod, go_router, state-notifier, locations]

# Dependency graph
requires:
  - phase: 35-02
    provides: getLocation(String id) and fetchFloorPlan(String locationId) on LocationsRepository
provides:
  - LocationDetailController: StateNotifierProvider.family loading LocationSummary + FloorPlan
  - LocationDetailState: status enum (initial/loading/loaded/notFound/failure), location, floorPlan, error, isRefreshing
  - LocationDetailScreen: ConsumerWidget with breadcrumb, item count, floor plan link, child locations SliverList
  - /locations/:id route wired (replaces SizedBox.shrink placeholder)
affects:
  - 35-07-PLAN (TagDetailScreen — same pattern)
  - phase 38 (floor plan viewer — _openFloorPlan stub)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - StateNotifierProvider.family<Controller, State, String> for per-ID data loading
    - Inner try/catch around fetchFloorPlan so floor plan failure never blocks location load

key-files:
  created:
    - lib/features/locations/data/location_detail_controller.dart
    - lib/features/locations/ui/location_detail_screen.dart
  modified:
    - lib/core/routing/app_router.dart

key-decisions:
  - "Floor plan fetch wrapped in inner try/catch so fetchFloorPlan failure never blocks location data (T-35-14)"
  - "Child location rows omit item count (LocationRelationSummary only has id/name); Phase 38 ORG-01 will restyle"
  - "_openFloorPlan shows SnackBar stub — full viewer deferred to Phase 38"
  - "Route wired inline in Task 2 (deviation: plan said files_modified only data+ui, but router TODO was blocking SCR-04)"

patterns-established:
  - "LocationDetailController mirrors ItemDetailController: StateNotifier.family, load() on construction, mounted guards"

requirements-completed:
  - SCR-04

# Metrics
duration: 15min
completed: 2026-05-19
---

# Phase 35 Plan 06: LocationDetailScreen Summary

**LocationDetailController + LocationDetailScreen delivering SCR-04: location detail view with breadcrumb, item count, child list, and floor plan link via StateNotifierProvider.family**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-19T09:50Z
- **Completed:** 2026-05-19T10:05Z
- **Tasks:** 2
- **Files modified:** 3

## Accomplishments

- Created `LocationDetailController` (StateNotifierProvider.family) that calls `getLocation()` and `fetchFloorPlan()`, with inner try/catch protecting against floor plan failure (T-35-14 mitigated)
- Created `LocationDetailScreen` (ConsumerWidget) with loading/notFound/failure guards, breadcrumb row (parent.name + chevron + current.name), item count row, optional floor plan link, and child locations SliverList with push navigation
- Wired `/locations/:id` GoRoute to replace the TODO `SizedBox.shrink()` placeholder, making the route live

## Task Commits

1. **Task 1: Create LocationDetailController and LocationDetailState** - `f26a448` (feat)
2. **Task 2: Create LocationDetailScreen and wire locationDetail route** - `884ce20` (feat)

## Files Created/Modified

- `lib/features/locations/data/location_detail_controller.dart` - StateNotifier + state class + provider
- `lib/features/locations/ui/location_detail_screen.dart` - ConsumerWidget screen
- `lib/core/routing/app_router.dart` - Import + route builder wired for /locations/:id

## Decisions Made

- Floor plan fetch wrapped in inner try/catch so any fetchFloorPlan error results in `floorPlan = null` (non-blocking). The repository already handles NotFoundException internally and returns null, but a defensive catch prevents unexpected errors from blocking the location load.
- Child location trailing row omits item count: `LocationRelationSummary` only provides `id` and `name` (no `itemCount`), matching the UI spec note. Phase 38 ORG-01 will restyle.
- `_openFloorPlan` shows a SnackBar stub ("Floor plan viewer coming in Phase 38") — full floor plan viewer is out of scope for Phase 35.
- Route wired inline in Task 2 as a necessary deviation: the `/locations/:id` route had a `TODO(35-06)` placeholder that needed replacing for SCR-04 to actually be reachable.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed `context.maybePop()` to `Navigator.of(context).maybePop()`**
- **Found during:** Task 2 verification (`flutter analyze`)
- **Issue:** `maybePop` is not a method on `BuildContext` directly (it's a GoRouter extension that doesn't exist); other screens use `Navigator.of(context).maybePop()`
- **Fix:** Changed to `Navigator.of(context).maybePop()` matching the pattern in `item_detail_screen.dart`
- **Files modified:** `lib/features/locations/ui/location_detail_screen.dart`
- **Verification:** `flutter analyze` reports no issues
- **Committed in:** 884ce20 (Task 2 commit)

**2. [Rule 2 - Missing Critical] Wired GoRoute in app_router.dart**
- **Found during:** Task 2 (plan files_modified listed only ui + data files, but GoRoute needed wiring)
- **Issue:** Without router wiring, SCR-04 is unreachable despite the screen existing
- **Fix:** Added import for `location_detail_screen.dart` and replaced `SizedBox.shrink()` placeholder with `LocationDetailScreen(locationId: state.pathParameters['id']!)`
- **Files modified:** `lib/core/routing/app_router.dart`
- **Verification:** `flutter analyze` on app_router.dart passes cleanly
- **Committed in:** 884ce20 (Task 2 commit)

---

**Total deviations:** 2 auto-fixed (1 bug, 1 missing critical)
**Impact on plan:** Both fixes necessary for correctness. Router wiring was implicit in the plan's intent (SCR-04 requires the route to be live).

## Issues Encountered

None beyond the deviations documented above.

## User Setup Required

None — no external service configuration required.

## Known Stubs

- `_openFloorPlan` in `location_detail_screen.dart`: Shows SnackBar "Floor plan viewer coming in Phase 38". This is intentional — the floor plan link renders only when `floorPlan != null`, but the viewer itself is deferred. Phase 38 (ORG-01) will replace this stub.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundaries introduced beyond those documented in the plan's threat model.

## Next Phase Readiness

- LocationDetailScreen is live at `/locations/:id` and navigable from Locations screen location taps
- Plan 35-07 (TagDetailScreen) can follow the same StateNotifierProvider.family + ConsumerWidget pattern established here
- Phase 38 ORG-01 will replace `_openFloorPlan` stub with actual floor plan viewer

---
*Phase: 35-new-and-missing-screens*
*Completed: 2026-05-19*
