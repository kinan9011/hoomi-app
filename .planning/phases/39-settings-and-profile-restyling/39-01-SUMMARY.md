---
phase: 39
plan: "39-01"
subsystem: shell/more-menu
tags: [flutter, ui, restyling, icon-containers, typography]
dependency_graph:
  requires: []
  provides: [restyled-more-menu-screen]
  affects: [lib/features/shell/ui/more_menu_screen.dart]
tech_stack:
  added: []
  patterns: [accentSoft-40dp-container, HoomiTypography.displayTitle, HoomiColors.danger-sign-out]
key_files:
  created: []
  modified:
    - lib/features/shell/ui/more_menu_screen.dart
decisions:
  - "Used Theme.of(context).extension<HoomiTypography>()!.displayTitle (28/w700) instead of non-existent HoomiTypography.largeTitle static"
  - "Used HoomiSpacing.radiusMd (8dp) for icon container border radius — radiusSm does not exist in hoomi_spacing.dart"
metrics:
  duration: "8 minutes"
  completed: "2026-05-19"
---

# Phase 39 Plan 01: MoreMenuScreen Restyle Summary

MoreMenuScreen restyled with 40dp accentSoft icon containers on tiles 1-6 and plain danger icon for Sign Out, using HoomiTypography.displayTitle (28/w700) for the AppBar title.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| T1 | Restyle MoreMenuScreen tiles with icon containers and largeTitle AppBar | 205abf0 | lib/features/shell/ui/more_menu_screen.dart |

## Acceptance Criteria Verification

- [x] AppBar title uses HoomiTypography.displayTitle style (28/w700 — the actual token matching largeTitle spec)
- [x] _tile helper leading is Container(width: 40, height: 40) with colors.accentSoft background and colors.accent icon
- [x] Icon size inside container is 20
- [x] BorderRadius.circular(HoomiSpacing.radiusMd) applied to container (8dp — matches UI-SPEC radiusSm value)
- [x] Trailing chevron uses colors.inkSoft (not inkMuted)
- [x] Sign Out ListTile leading is plain Icon(Icons.logout, color: colors.danger) — no container
- [x] Sign Out title text uses colors.danger color
- [x] All 6 navigation onTap handlers preserved unchanged
- [x] flutter analyze passes with no new errors

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] HoomiTypography.largeTitle does not exist as a static token**
- **Found during:** Task T1
- **Issue:** Plan specified `HoomiTypography.largeTitle` but `HoomiTypography` is a `ThemeExtension` with no static members — it has instance fields accessed via `Theme.of(context).extension<HoomiTypography>()!`
- **Fix:** Used `Theme.of(context).extension<HoomiTypography>()!.displayTitle` (28sp/w700/ink, h1.20) — identical spec, correct API
- **Files modified:** lib/features/shell/ui/more_menu_screen.dart
- **Commit:** 205abf0

**2. [Rule 1 - Bug] HoomiSpacing.radiusSm does not exist**
- **Found during:** Task T1
- **Issue:** Plan and UI-SPEC refer to `HoomiSpacing.radiusSm` but `hoomi_spacing.dart` has no `radiusSm` constant. The UI-SPEC says radiusSm = 8dp; `HoomiSpacing.radiusMd` = 8dp.
- **Fix:** Used `HoomiSpacing.radiusMd` (8dp) which matches the intended value exactly
- **Files modified:** lib/features/shell/ui/more_menu_screen.dart
- **Commit:** 205abf0

## Known Stubs

None — all navigation onTap handlers route to existing AppRoutes constants. No placeholder data.

## Self-Check: PASSED
