---
plan: 19-02
phase: 19
subsystem: calendar/ui
tags: [calendar, table_calendar, riverpod, flutter, widget]
requires: [19-01]
provides: [CalendarScreen, CalendarEventCard]
affects: []
tech-stack:
  added: []
  patterns: [ConsumerStatefulWidget, TableCalendar custom builders, markerBuilder, format toggle AppBar action]
key-files:
  created:
    - lib/features/calendar/ui/calendar_screen.dart
    - lib/features/calendar/ui/widgets/calendar_event_card.dart
  modified:
    - pubspec.yaml (table_calendar: ^3.1.3 added — worktree was missing it)
    - pubspec.lock
decisions:
  - "CalendarEventCard uses VoidCallback onTap — navigation (context.go) lives in CalendarScreen, not in card"
  - "StatusBadge uses Chip widget (same as MaintenanceEntryCard) with warningContainer/successContainer colors"
  - "markerBuilder resolves HoomiColors via Theme.of(context) — avoids static access error since primary/success are instance members"
  - "Hardcoded English strings used — ARB keys wired in plan 19-03"
  - "Data files (calendar_controller, calendar_repository, maintenance_repository) copied into worktree from main repo (worktree at phase 13 predates phase 19-01 merge)"
metrics:
  duration: "~3 minutes"
  completed: "2026-05-16"
  tasks: 2
  files: 4
---

# Phase 19 Plan 02: CalendarScreen UI — TableCalendar, event list, all states Summary

**One-liner:** TableCalendar-powered CalendarScreen with month/week format toggle, custom colored dot markers (primary=scheduled, success=completed), 4 UI states, and read-only CalendarEventCard navigating to /items/:id.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | CalendarEventCard widget | ba0d62e | lib/features/calendar/ui/widgets/calendar_event_card.dart (+ data files copied) |
| 2 | CalendarScreen ConsumerStatefulWidget | 16f51ac | lib/features/calendar/ui/calendar_screen.dart, pubspec.yaml, pubspec.lock |

## Verification Results

```
flutter analyze lib/features/calendar/ui/
→ No issues found! (ran in 1.2s)

outsideDaysVisible: false — PRESENT (line 174)
formatButtonVisible: false — PRESENT (line 166)
onFormatChanged: null — PRESENT (line 159)

DateTime.utc occurrences: 4 (firstDay, lastDay, eventLoader, dayList lookup) ✓
CalendarFormat.month + CalendarFormat.week — BOTH PRESENT ✓
context.go('/items/...') — in CalendarScreen._buildDayEventList ✓
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Added table_calendar to worktree pubspec.yaml**
- **Found during:** Task 2 (analyze step)
- **Issue:** Worktree is at phase 13 baseline; table_calendar was added in plan 19-01 to the main repo but not merged into this worktree branch.
- **Fix:** Added `table_calendar: ^3.1.3` to pubspec.yaml, ran `flutter pub get`.
- **Files modified:** pubspec.yaml, pubspec.lock
- **Commit:** 16f51ac

**2. [Rule 3 - Blocking] Copied 19-01 data files into worktree**
- **Found during:** Task 1 (calendar_controller import would fail)
- **Issue:** calendar_controller.dart, calendar_repository.dart, and maintenance_repository.dart created in plan 19-01 exist on main repo's master branch but not in the worktree (branched from phase 13).
- **Fix:** Copied all three files from main repo into worktree before creating UI files. Staged in Task 1 commit.
- **Files modified:** lib/features/calendar/data/calendar_controller.dart, lib/features/calendar/data/calendar_repository.dart, lib/features/maintenance/data/maintenance_repository.dart
- **Commit:** ba0d62e

**3. [Rule 1 - Bug] Removed unused go_router import from CalendarEventCard**
- **Found during:** Task 1 (flutter analyze)
- **Issue:** go_router import added but unused — CalendarEventCard uses VoidCallback, not context.go.
- **Fix:** Removed import.
- **Commit:** ba0d62e

**4. [Rule 1 - Bug] Fixed HoomiColors static access in _markerBuilder**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** `HoomiColors.primary` and `HoomiColors.success` are instance members, not statics; referenced incorrectly.
- **Fix:** Resolved colors inside the builder via `Theme.of(context).extension<HoomiColors>()`.
- **Commit:** 16f51ac

## Architecture Notes

- `CalendarScreen` mirrors `MaintenanceScreen` pattern: `ConsumerStatefulWidget`, `addPostFrameCallback` for initial load trigger.
- `_eventLoader` uses `ref.read` (not `ref.watch`) to avoid TableCalendar subscribing to provider rebuilds on each visible day cell.
- `_onPageChanged` updates `_focusedDay` directly without `setState` — avoids unnecessary rebuild; only triggers `loadMonth`.
- Empty month detection: `calState.eventsByDay.isEmpty` (whole map empty) vs `events.isEmpty` (only selected day empty) — two distinct states with different UX.
- `withValues(alpha: 0.85)` used instead of deprecated `withOpacity(0.85)` per Dart 3.x lint.

## Known Stubs

- **StatusBadge labels** ("Scheduled", "Completed"): Hardcoded strings — plan 19-03 will replace with `l10n.maintenanceStatusScheduled` / `l10n.maintenanceStatusCompleted` or add dedicated calendar ARB keys.
- **AppBar title** ("Calendar"): Hardcoded — plan 19-03 adds `l10n.calendarModule`.
- **Format toggle tooltips**, **section heading**, **empty state texts**, **error message**, **retry label**: All hardcoded English — plan 19-03 adds all 11 ARB keys.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced. Widget layer reads from calendarControllerProvider (already validated). `context.go('/items/$itemId')` uses server-provided UUID (T-19-04 accepted in plan threat model).

## Self-Check: PASSED

- lib/features/calendar/ui/calendar_screen.dart — FOUND
- lib/features/calendar/ui/widgets/calendar_event_card.dart — FOUND
- Commit ba0d62e (Task 1) — FOUND
- Commit 16f51ac (Task 2) — FOUND
- flutter analyze lib/features/calendar/ui/: 0 errors — PASSED
