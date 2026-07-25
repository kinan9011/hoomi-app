---
phase: hoomi_app-164-offline-ux-polish-attachment-sync
plan: 02
subsystem: offline-data
tags: [flutter, dart, drift, offline, cache, search, filtering, sorting]

# Dependency graph
requires:
  - phase: hoomi_app-164-offline-ux-polish-attachment-sync
    provides: Four-state app-wide offline/sync banner and independent empty-state feedback
provides:
  - Offline local query fallback for cached items, locations, food, and shopping repositories
  - Group-scoped search/filter/sort over cached rows with Drift and payload tombstone exclusion
  - Focused regression coverage for local query parity, ordering, empty results, and group isolation
affects: [OFFUX-02, cached-repositories, offline-list-views]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - Network-first cache decorators fall back to typed local query transforms only after a read failure
    - Cached row scans are scoped by active group and deduplicated by entity id
    - Existing response models and pagination contracts are preserved for offline results

key-files:
  created:
    - test/features/cached_repository_local_query_test.dart
  modified:
    - lib/features/items/data/cached_items_repository.dart
    - lib/features/locations/data/cached_locations_repository.dart
    - lib/features/food/data/cached_food_repository.dart
    - lib/features/shopping/data/cached_shopping_repository.dart

key-decisions:
  - "Keep online behavior unchanged: exact cache hits and successful inner-repository reads use the existing paths; local transforms run only after a non-cancelled read failure."
  - "Read only active-group CachedEntities rows, exclude Drift deleted=1 rows and payload tombstones, and deduplicate cached list/detail copies by entity id."
  - "Use existing query models and response types; preserve server/cache order where no client sort exists and reuse the existing item client sorter for item name/value ordering."

patterns-established:
  - "Local fallback returns an empty typed page/list when cached rows exist but filters match nothing, allowing existing controllers to select their normal empty state."
  - "Cancellation and original network errors remain observable when no usable local cache exists."

requirements-completed: [OFFUX-02]

# Metrics
duration: 45min
completed: 2026-07-25
---

# Phase 164 Plan 02: Offline Local Query Parity Summary

**Cached repositories now execute existing item, location, food, and shopping queries locally after offline misses, preserving filtering/order contracts without leaking deleted or cross-group rows.**

## Performance

- **Duration:** 45 min
- **Started:** 2026-07-25T15:40:00Z
- **Completed:** 2026-07-25T16:24:56Z
- **Tasks:** 1 logical plan task
- **Files modified:** 5

## Accomplishments

- Added local item search, archive/location/tag/photo/custom-field filtering, client ordering, and pagination over cached list/detail payloads.
- Added food search/category/location/expiry/low-stock filtering with offset/limit pagination, plus shopping list/item and location catalog fallback filtering.
- Enforced active-group and tombstone checks at both the Drift row and decoded payload levels while preserving existing repository APIs and online success paths.
- Added five focused tests covering offline query fallback, item sort parity, empty filtered results, group isolation, payload tombstones, and the Drift `deleted=1` column.

## Task Commits

Each implementation step was committed atomically:

1. **RED: Add local query fallback coverage** - `b2c53337` (test)
2. **Items local query fallback** - `84edb4b4` (feat)
3. **Food local query fallback** - `caed111d` (feat)
4. **Shopping local query fallback** - `023e1629` (feat)
5. **Locations local query fallback** - `519d0c5a` (feat)
6. **Row tombstone regression coverage** - `0566c32d` (test)

**Plan metadata:** pending summary commit.

## Files Created/Modified

- `lib/features/items/data/cached_items_repository.dart` - Local item candidate collection, query predicates, sorting, pagination, and tombstone-aware fallback.
- `lib/features/locations/data/cached_locations_repository.dart` - Local location list/tree catalog filtering with existing tree filter semantics.
- `lib/features/food/data/cached_food_repository.dart` - Local food search and category/location/expiry/stock predicates with pagination.
- `lib/features/shopping/data/cached_shopping_repository.dart` - Local shopping list status/template and list-item/store fallback filtering.
- `test/features/cached_repository_local_query_test.dart` - Offline repository parity and isolation regression suite.

## Decisions Made

- Kept the repository boundary unchanged; no new offline-only UI or query model was introduced.
- Preserved network-first behavior on list-cache misses and rethrew cancellation/original errors when no usable local rows were available.
- Kept the app-wide banner independent from repository result state so an empty local filter still reaches the existing empty-state rendering path.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing critical functionality] Preserved cancellation and failure semantics in local fallbacks**
- **Found during:** Repository fallback implementation
- **Issue:** Catching all inner read failures could swallow user cancellation or replace the original error when cache data was unavailable.
- **Fix:** Re-throw cancelled Dio requests immediately and rethrow the original error with its stack trace when no local result exists.
- **Files modified:** All four cached repository files
- **Verification:** Targeted analyzer and existing cached-repository regression suite passed.
- **Committed in:** `84edb4b4`, `caed111d`, `023e1629`, `519d0c5a`

**2. [Rule 1 - Bug] Tolerated malformed/partial cached payloads during local scans**
- **Found during:** Local row transform implementation
- **Issue:** One stale or legacy JSON payload must not prevent other cached rows from rendering offline.
- **Fix:** Decode and model-parse each row independently, skipping malformed candidates while retaining usable rows.
- **Files modified:** All four cached repository files
- **Verification:** Focused local-query suite and targeted analyzer passed.
- **Committed in:** `84edb4b4`, `caed111d`, `023e1629`, `519d0c5a`

---

**Total deviations:** 2 auto-fixed (1 Rule 1, 1 Rule 2)
**Impact on plan:** Both changes are directly required for dependable offline reads; no new dependency, endpoint, schema, or UI surface was added.

## Issues Encountered

- The installed `gsd-sdk` exposes only `run`, `auto`, and `init`; its requested `query` handlers are unavailable. The compatible local `gsd-tools.cjs` state/roadmap/requirements handlers were used for metadata updates where supported.
- A full `flutter test` run timed out after 600 seconds at approximately 1,843 passing tests with unrelated failures/errors, including the concurrent `item_detail_screen.dart` provider compile error and existing location/search widget failures. The plan-scoped suite and all cached-repository regression tests passed; unrelated failures were not modified.

## Deferred Issues

- Full-suite failures outside this plan remain for the owning phase/worktree: `lib/features/items/ui/item_detail_screen.dart` provider `.select` compile error and unrelated `locations_screen_test.dart`/`global_search_overlay_test.dart` failures observed during the global run.
- Existing repository-wide test debt and build-runner issues remain tracked in the phase deferred ledger; they do not involve the five files in this plan.

## Known Stubs

- `lib/features/items/data/cached_items_repository.dart:531` retains the pre-existing optimistic `placeholder` item used by the offline create path. It predates this plan and is intentional; it does not feed the local query fallback until the create mutation writes its cached row.

## Verification

- `flutter test test/features/cached_repository_local_query_test.dart` — passed, 5 tests.
- `flutter test test/features/items/cached_items_repository_test.dart test/features/food/cached_food_repository_test.dart test/features/locations/cached_locations_repository_test.dart test/features/shopping/cached_shopping_repository_test.dart test/features/supplies/cached_supplies_repository_test.dart test/features/recipes/cached_recipes_repository_test.dart` — passed, 36 tests.
- `flutter analyze lib/features/items/data/cached_items_repository.dart lib/features/locations/data/cached_locations_repository.dart lib/features/food/data/cached_food_repository.dart lib/features/shopping/data/cached_shopping_repository.dart test/features/cached_repository_local_query_test.dart` — passed with no issues.
- Full-suite command was attempted but timed out with out-of-scope failures documented above.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plan 164-03 can consume the existing repository APIs without changes; diagnostics/banner work remains independent of local empty-state results.
- OFFUX-02 is implemented and ready for phase-level verification alongside the remaining offline UX plans.

---
*Phase: hoomi_app-164-offline-ux-polish-attachment-sync*
*Completed: 2026-07-25*

## Self-Check: PASSED

- Summary file exists at the expected phase path.
- All six plan commits (`b2c53337`, `84edb4b4`, `caed111d`, `023e1629`, `519d0c5a`, `0566c32d`) exist in git history.
- Focused local-query tests, cached-repository regression tests, and targeted analyzer completed successfully.
