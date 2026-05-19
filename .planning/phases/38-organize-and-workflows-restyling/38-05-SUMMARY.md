---
phase: 38
plan: "05"
subsystem: maintenance-ui
tags: [sliver-appbar, tab-bar, card-restyle, 3-state-badge]
dependency_graph:
  requires: []
  provides: [MaintenanceScreen-sliver-layout, MaintenanceEntryCard-3state-badge]
  affects: [lib/features/maintenance/ui/]
tech_stack:
  added: []
  patterns: [SliverAppBar+TabBar, SliverFillRemaining, 3-state badge Container]
key_files:
  created: []
  modified:
    - lib/features/maintenance/ui/maintenance_screen.dart
    - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
decisions:
  - Used 'Overdue' string constant for overdue badge label (no l10n key exists)
  - withValues(alpha:) used instead of deprecated withOpacity()
metrics:
  duration: 8m
  completed_date: "2026-05-19"
---

# Phase 38 Plan 05: Maintenance Screen & Card Restyle Summary

MaintenanceScreen converted to SliverAppBar(bottom: TabBar) + SliverFillRemaining(TabBarView); MaintenanceEntryCard restyled with surfaceAlt container, 3-state status badge (scheduled/overdue/completed), and OutlinedButton quick-complete action.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 38-05-T1 | Convert MaintenanceScreen AppBar to SliverAppBar + TabBar | c1e97b8 |
| 38-05-T2 | Restyle MaintenanceEntryCard with 3-state badge and OutlinedButton | 90e7a5f |

## Changes

### maintenance_screen.dart
- Removed `appBar:` from Scaffold
- Body is now `CustomScrollView` with two slivers
- `SliverAppBar(pinned: true)` with title 28/w800/ink; bottom `TabBar` with `indicatorColor: colors.accent`, `labelColor: colors.ink`, `unselectedLabelColor: colors.inkMuted`, 13/w700 label / 13/w400 unselected
- `SliverFillRemaining` wraps TabBarView for correct full-height tab content
- `_MaintenanceTabBody` with `AutomaticKeepAliveClientMixin` completely unchanged

### maintenance_entry_card.dart
- Card replaced with `Container(color: colors.surfaceAlt, borderRadius: HoomiSpacing.radiusMd)`
- `_StatusBadge` replaced with `_EntryStatusBadge` — 3-state logic:
  - Overdue: `scheduledDate != null && scheduledDate.isBefore(DateTime.now()) && completedDate == null`
  - Completed: `completedDate != null`
  - Scheduled: default
- Badge backgrounds: accentSoft / `danger.withValues(alpha: 0.12)` / transparent
- Badge text colors: accent / danger / inkMuted
- Item name: 16/w700/ink; metadata text: 13/w400/inkMuted
- Quick-complete `IconButton` replaced with `OutlinedButton(foregroundColor: accent, side: BorderSide(color: accent))`
- `ref.listenManual` snackbar logic in `initState` preserved exactly

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Deprecation] Replaced `withOpacity` with `withValues(alpha:)`**
- Found during: Task 2 (flutter analyze)
- Issue: `colors.danger.withOpacity(0.12)` triggers deprecated_member_use
- Fix: Changed to `colors.danger.withValues(alpha: 0.12)`
- Files modified: maintenance_entry_card.dart
- Commit: 90e7a5f

## Known Stubs

None.

## Threat Flags

None.

## Self-Check: PASSED

- lib/features/maintenance/ui/maintenance_screen.dart — contains SliverAppBar, no Scaffold appBar, SliverFillRemaining
- lib/features/maintenance/ui/widgets/maintenance_entry_card.dart — contains _EntryStatusBadge, colors.accentSoft, colors.surfaceAlt, OutlinedButton
- Commits c1e97b8 and 90e7a5f verified in git log
- `flutter analyze lib/features/maintenance/` — No issues found
