---
phase: 34
plan: "02"
subsystem: routing/shell
tags: [navigation, fab, shell, adaptive_shell]
dependency_graph:
  requires:
    - 34-01 (primaryDestinations 4-entry list, AppRoutes.scan)
  provides:
    - Scan FAB on compact shell (heroTag: scan-fab)
    - bgRaised + hairlineSoft styled NavigationBar
  affects:
    - lib/core/routing/adaptive_shell.dart
tech_stack:
  added: []
  patterns:
    - FloatingActionButtonLocation.centerFloat for raised FAB
    - DecoratedBox wrapping NavigationBar for custom border/background
    - Theme.of(context).extension<HoomiColors>()! for design tokens
key_files:
  created: []
  modified:
    - lib/core/routing/adaptive_shell.dart
decisions:
  - "FAB uses hoomiColors.accent/accentInk directly from theme extension — no appearanceNotifierProvider watch needed"
  - "_primaryRailDestinations already cleanly maps primaryDestinations — Task 2 required no code change"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-18"
  tasks_completed: 2
  files_changed: 1
---

# Phase 34 Plan 02: Scan FAB + Styled NavigationBar Summary

**One-liner:** Compact shell gains accent-colored scan FAB (centerFloat) and bgRaised NavigationBar with hairlineSoft 0.5dp top border via DecoratedBox wrapping.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add Scan FAB and styled NavigationBar to compact Scaffold | 64d2921 | lib/core/routing/adaptive_shell.dart |
| 2 | Verify NavigationRail (medium breakpoint) — no change needed | 64d2921 | (no code change — verified clean map) |

## Deviations from Plan

None — plan executed exactly as written. Task 2 was verification-only as anticipated; `_primaryRailDestinations` is already a clean `.map()` over `primaryDestinations` with no hardcoded indices.

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced. T-34-02-02 (hero tag conflict) mitigated by explicit `heroTag: 'scan-fab'`.

## Self-Check: PASSED

- `grep "heroTag: 'scan-fab'"` → 1 match
- `grep "FloatingActionButtonLocation.centerFloat"` → 1 match
- `grep "DecoratedBox"` → 1 match (compact only)
- `grep "backgroundColor: Colors.transparent"` → 1 match
- `grep "hoomiColors.bgRaised"` → 1 match
- `grep "hoomiColors.hairlineSoft"` → 1 match
- `grep -c "FloatingActionButton"` → 2 (widget declaration + location property, both in compact block at lines 91-100)
- `flutter analyze lib/core/routing/adaptive_shell.dart` → No issues found
- Commit 64d2921 exists
