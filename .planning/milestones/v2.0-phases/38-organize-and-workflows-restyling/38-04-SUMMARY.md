---
phase: 38
plan: "38-04"
subsystem: calendar
tags: [restyle, sliver-appbar, dot-indicator, hoomi-colors]
dependency_graph:
  requires: []
  provides: [calendar-event-card-dot-pattern, calendar-sliver-appbar]
  affects: [CalendarScreen, CalendarEventCard]
tech_stack:
  added: []
  patterns: [SliverAppBar, BoxShape.circle dot status, inline TextStyle]
key_files:
  created: []
  modified:
    - lib/features/calendar/ui/calendar_screen.dart
    - lib/features/calendar/ui/widgets/calendar_event_card.dart
decisions:
  - Restructured _buildBody into individual Sliver methods to avoid Expanded inside SliverToBoxAdapter
  - Used Material widget instead of Card for surfaceAlt background (Card clips to surfaceVariant by default)
  - Overdue check evaluates completedDate first (completed → overdue → scheduled priority order)
metrics:
  duration: "~10 minutes"
  completed: "2026-05-19T13:31:31Z"
  tasks_completed: 2
  files_modified: 2
requirements: [WORK-01]
---

# Phase 38 Plan 04: Calendar SliverAppBar + EventCard Dot Restyle Summary

CalendarScreen converted to SliverAppBar (pinned, 28/w800/ink) and CalendarEventCard _StatusBadge chip replaced with 8dp colored dot + status text using HoomiColors type ramp.

## Tasks Completed

| # | Title | Commit | Files |
|---|-------|--------|-------|
| 1 | Convert CalendarScreen AppBar → SliverAppBar | ccfa9a0 | calendar_screen.dart |
| 2 | Restyle CalendarEventCard — replace StatusBadge with dot | 0b6831a | calendar_event_card.dart |

## What Changed

### Task 1: CalendarScreen SliverAppBar

- Removed `Scaffold(appBar: AppBar(...))` — replaced with `Scaffold(body: CustomScrollView(...))`
- Added `SliverAppBar(pinned: true, backgroundColor: colors.surface, surfaceTintColor: Colors.transparent, elevation: 0)` with title `TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)`
- Refactored `_buildBody` into Sliver-compatible methods: loading/error states use `SliverFillRemaining`, calendar widget uses `SliverToBoxAdapter`, event list uses `SliverPadding` + `SliverList`
- Format toggle action preserved in SliverAppBar actions

### Task 2: CalendarEventCard Dot Restyle

- Removed `_StatusBadge` Chip class entirely
- Added `_dotColor(HoomiColors)` helper: `completedDate != null` → `colors.inkMuted`, `scheduledDate < now && completedDate == null` → `colors.danger`, default → `colors.accent`
- Added `_statusLabel()` helper returning `'Completed'` / `'Overdue'` / `'Scheduled'`
- Card title: `TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: colors.ink)`
- Meta text (item name, date): `TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: colors.inkMuted)`
- Card background: `colors.surfaceAlt` via `Material` widget, `BorderRadius.circular(HoomiSpacing.radiusMd)`, elevation 0
- Removed all `textTheme.*` references
- Tap behavior (`InkWell.onTap`) preserved

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Structural] Refactored body to Sliver-compatible structure**
- **Found during:** Task 1
- **Issue:** Original `_buildBody` returned a Column with `Expanded` child — unusable inside `SliverToBoxAdapter`
- **Fix:** Split into discrete Sliver widgets: calendar header in `SliverToBoxAdapter`, event list as `SliverList`/`SliverFillRemaining` depending on state
- **Files modified:** calendar_screen.dart
- **Commit:** ccfa9a0

**2. [Rule 2 - Pattern] Used Material instead of Card for surfaceAlt**
- **Found during:** Task 2
- **Issue:** `Card` widget has built-in color token behavior that overrides custom color in some themes; `Material` is the correct low-level widget for a custom-colored, elevated-0 container
- **Fix:** Replaced `Card(color: ...)` with `Material(color: colors.surfaceAlt, ...)`
- **Files modified:** calendar_event_card.dart
- **Commit:** 0b6831a

## Verification

```
flutter analyze lib/features/calendar/
No issues found! (ran in 1.3s)
```

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- [x] `lib/features/calendar/ui/calendar_screen.dart` exists and contains `SliverAppBar`
- [x] `lib/features/calendar/ui/widgets/calendar_event_card.dart` exists and contains `BoxShape.circle`
- [x] No `_StatusBadge` in calendar_event_card.dart
- [x] No `textTheme.` references in calendar_event_card.dart
- [x] Commits ccfa9a0 and 0b6831a present in git log
- [x] `flutter analyze` passes with no errors
