---
phase: 19-calendar-screen
plan: "03"
subsystem: ui
tags: [flutter, go_router, l10n, arb, calendar, navigation]

requires:
  - phase: 19-02
    provides: CalendarScreen widget and CalendarEventCard
  - phase: 19-01
    provides: CalendarRepository and CalendarController

provides:
  - /calendar route registered with auth guard in app_router.dart
  - Calendar entry in pinnedModuleDestinations navigation
  - 12 ARB keys for EN and AR locales (calendar screen strings)
  - AppLocalizations regenerated via flutter gen-l10n
  - 7 unit tests for CalendarController (cache, merge, UTC normalization)
  - 5 widget tests for CalendarScreen (loading, error, empty, events states)

affects: []

tech-stack:
  added: []
  patterns:
    - "Auth-guarded route via _protectedPaths list in app_router.dart"
    - "ICU placeholder syntax in ARB keys for parameterized strings"

key-files:
  created:
    - test/features/calendar/calendar_controller_test.dart
    - test/features/calendar/calendar_screen_test.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/core/routing/navigation_destinations.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb

key-decisions:
  - "Calendar positioned as 5th pinned module after inventory, locations, maintenance, templates"
  - "Icons.calendar_today_outlined used for nav icon"
  - "pump() used instead of pumpAndSettle() for infinite CircularProgressIndicator animations in tests"
  - "Duplicate table_calendar removed from pubspec.yaml (already declared by parent)"

patterns-established:
  - "Test pattern: mocktail Mock for repository, pump() for infinite loading animations"

requirements-completed:
  - CAL-07
  - CAL-08
  - CAL-01
  - CAL-02
  - CAL-03
  - CAL-04
  - CAL-05
  - CAL-06

duration: 45min
completed: 2026-05-16
---

# Phase 19-03: Routing, Navigation, ARB Keys, Widget Tests Summary

**Calendar wired end-to-end: /calendar route with auth guard, 5th nav entry, 12 ARB keys (EN+AR), 12 tests (7 unit + 5 widget) all passing**

## Performance

- **Duration:** ~45 min (worktree execution + manual merge)
- **Completed:** 2026-05-16
- **Tasks:** 4
- **Files modified:** 7

## Accomplishments
- Registered `/calendar` in `_protectedPaths` with `CalendarScreen()` factory — unauthenticated users redirected
- Added `HoomiNavigationDestination` for Calendar to `pinnedModuleDestinations` (position 5, after Templates)
- Added 12 ARB keys to both `app_en.arb` and `app_ar.arb` including 2 ICU placeholder keys (`calendarEventsForDay`, `calendarNoDayEvents`)
- Regenerated `AppLocalizations` via `flutter gen-l10n`
- 12 tests passing: 7 `CalendarController` unit tests (cache/merge/UTC) + 5 `CalendarScreen` widget tests (loading/error/empty/events/appbar)

## Task Commits

1. **Task 1: ARB keys** — included in `14b3285` (feat(19-03))
2. **Task 2: Route registration** — included in `14b3285` (feat(19-03))
3. **Task 3: Navigation destination** — included in `14b3285` (feat(19-03))
4. **Task 4: Tests** — included in `14b3285` (feat(19-03))

**Single merge commit:** `14b3285` feat(19-03): wire /calendar route, nav destination, 11 ARB keys, 12 tests

## Files Created/Modified
- `lib/core/routing/app_router.dart` — Added `/calendar` to `_protectedPaths`, `CalendarScreen()` factory
- `lib/core/routing/navigation_destinations.dart` — Added Calendar `HoomiNavigationDestination`
- `lib/l10n/app_en.arb` — 12 calendar string keys added
- `lib/l10n/app_ar.arb` — 12 calendar string keys (Arabic) added
- `test/features/calendar/calendar_controller_test.dart` — 7 unit tests created
- `test/features/calendar/calendar_screen_test.dart` — 5 widget tests created
- `pubspec.yaml` — Duplicate `table_calendar` dependency removed

## Decisions Made
- Calendar positioned as 5th pinned module in the drawer (after inventory, locations, maintenance, templates), before pantry
- `pump()` instead of `pumpAndSettle()` for widget tests — `CircularProgressIndicator` animation never settles
- All 19-03 tasks committed as a single feat commit due to worktree→master manual cherry-pick merge

## Deviations from Plan

### Auto-fixed Issues

**1. Duplicate table_calendar dependency**
- **Found during:** Pre-merge validation
- **Issue:** pubspec.yaml had duplicate `table_calendar` entry from worktree staging
- **Fix:** Removed duplicate declaration
- **Verification:** `flutter pub get` succeeds, no warnings

**2. Merge conflict resolution**
- **Found during:** Cherry-pick from worktree to master
- **Issue:** app_router.dart and navigation_destinations.dart had conflicts due to worktree branching from Phase 13 commit (predates Phase 16/17/18)
- **Fix:** Manual merge with 6 Edit operations preserving all calendar additions alongside existing maintenance/templates/locations wiring
- **Verification:** `flutter analyze` shows no issues

---

**Total deviations:** 2 auto-fixed
**Impact on plan:** Deviations were housekeeping (duplicate dep) and merge process (worktree age gap). No scope changes.

## Issues Encountered
- Worktree was branched from Phase 13 commit, predating Phase 16/17/18 master evolution → required manual merge strategy instead of clean cherry-pick
- Python string replacement used for ARB file patching (cleaner than Edit for large JSON with escaping)

## Self-Check: PASSED

- ✅ `/calendar` in `_protectedPaths` (`app_router.dart`)
- ✅ `CalendarScreen` in route factory
- ✅ Calendar `HoomiNavigationDestination` in `pinnedModuleDestinations`
- ✅ 12 ARB keys in `app_en.arb` and `app_ar.arb`
- ✅ `flutter gen-l10n` regenerated
- ✅ 12/12 tests passing (7 unit + 5 widget)
- ✅ `flutter analyze` clean

## Next Phase Readiness
- Phase 19 (Calendar Screen) fully wired — data layer, UI, routing, l10n, tests all complete
- Ready for Phase 20 (Analytics Screen)

---
*Phase: 19-calendar-screen*
*Completed: 2026-05-16*
