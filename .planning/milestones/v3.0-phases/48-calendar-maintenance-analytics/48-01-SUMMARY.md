---
phase: 48-calendar-maintenance-analytics
plan: "01"
subsystem: calendar
tags: [calendar, list-mode, agenda, toggle, ui]
dependency_graph:
  requires: []
  provides: [CAL-01-list-mode]
  affects: [lib/features/calendar/ui/calendar_screen.dart]
tech_stack:
  added: []
  patterns: [list-mode toggle, date-grouped ListView, month filter]
key_files:
  modified:
    - lib/features/calendar/ui/calendar_screen.dart
decisions:
  - "Use bool _isListMode instead of CalendarFormat field — simpler, no table_calendar enum dependency"
  - "Lock TableCalendar to CalendarFormat.month permanently; week mode was vestigial"
  - "Reuse existing _buildBody decomposition pattern for branching"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-20T15:00:44Z"
  tasks_completed: 1
  tasks_total: 1
  files_modified: 1
---

# Phase 48 Plan 01: Calendar List/Agenda Mode Toggle Summary

Replaced the week-format toggle with a list/agenda mode toggle and implemented `_buildMonthEventList` — delivering CAL-01 with zero controller changes.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Replace format toggle with list mode toggle and add _buildMonthEventList | 6582e85 | lib/features/calendar/ui/calendar_screen.dart |

## What Was Built

- `bool _isListMode = false` state field in `_CalendarScreenState`
- `_buildFormatToggle()` updated: `Icons.view_list_outlined` (month mode) / `Icons.calendar_month_outlined` (list mode); tooltip "Switch to list view" / "Switch to month view"
- `_buildBody()` branched: `_isListMode` true → shows `_buildMonthEventList`; false → existing calendar + day-event list
- `_buildMonthEventList()`: filters `eventsByDay` by `_focusedDay.year` and `_focusedDay.month`, sorts ascending, builds flat list of date-group headers (`DateFormat('EEEE, d MMMM')` + `titleSmall` style) and `CalendarEventCard` widgets with `context.go('/items/${entry.itemId}')` on tap
- `CalendarFormat.month` hardcoded in `TableCalendar`; `CalendarFormat.week` removed

## Deviations from Plan

None — plan executed exactly as written.

The worktree version of `calendar_screen.dart` used a `Column`/`AppBar`/`_buildBody` decomposition (not `CustomScrollView`/`SliverAppBar` as shown in the plan's interface docs). All plan requirements were met by adapting to the actual file structure — `_buildMonthEventList` returns a `Widget` (not `Sliver`) consistent with the `Column`-based layout, and empty state uses `EmptyStateView` directly instead of `SliverFillRemaining`.

## Known Stubs

None.

## Threat Flags

No new trust boundaries introduced. The month filter (`e.key.year == _focusedDay.year && e.key.month == _focusedDay.month`) mitigates T-48-01 (unintended month disclosure) as specified.

## Self-Check: PASSED

- `_isListMode` bool: present (line 26)
- `_buildMonthEventList` method: present (line 303)
- `Icons.view_list_outlined`: present (line 74)
- `Icons.calendar_month_outlined`: present (line 73)
- `CalendarFormat.week`: 0 occurrences
- `flutter analyze`: No issues found
- Commit 6582e85: verified
