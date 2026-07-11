---
phase: 34
plan: "03"
subsystem: shell/navigation
tags: [more-menu, navigation, riverpod, go_router]
dependency_graph:
  requires: [34-01]
  provides: [MoreMenuScreen]
  affects: [lib/features/shell/ui/more_menu_screen.dart]
tech_stack:
  added: []
  patterns: [ConsumerWidget, ListTile helper method, HoomiColors extension, context.push navigation]
key_files:
  created:
    - lib/features/shell/ui/more_menu_screen.dart
  modified: []
decisions:
  - Used private _tile() helper for 6 nav tiles to reduce duplication; Sign Out inline for clarity (danger color, no trailing)
  - Used l10n.securityTitle (exists from Phase 33 security feature) rather than adding new key
metrics:
  duration: ~5 minutes
  completed: 2026-05-18T20:55:29Z
  tasks_completed: 1
  files_created: 1
---

# Phase 34 Plan 03: MoreMenuScreen Summary

## One-liner

ConsumerWidget More menu with 7 ListTiles (6 nav + sign-out) using HoomiColors tokens and context.push routing.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Create lib/features/shell/ui/more_menu_screen.dart | 08861cd | lib/features/shell/ui/more_menu_screen.dart |

## What Was Built

Created `lib/features/shell/ui/more_menu_screen.dart` — a new `ConsumerWidget` Scaffold in a new directory (`lib/features/shell/ui/`).

**7 tiles in order:**
1. Profile — `Icons.person_outline` → `context.push(AppRoutes.profile)`
2. Appearance — `Icons.palette_outlined` → `context.push(AppRoutes.appearance)`
3. Home Settings — `Icons.home_work_outlined` → `context.push(AppRoutes.settingsCollection)`
4. People & Roles — `Icons.group_outlined` → `context.push(AppRoutes.settingsMembers)`
5. Security — `Icons.shield_outlined` → `context.push(AppRoutes.profileSecurity)`
6. About — `Icons.info_outline` → `context.push(AppRoutes.settingsAbout)`
7. Sign Out — `Icons.logout`, `hoomiColors.danger`, no trailing → `authControllerProvider.notifier.logout()`

## Deviations from Plan

None — plan executed exactly as written.

Note: Used `_tile()` helper method for 6 nav tiles (plan says "either approach is fine"). `grep -c "ListTile"` returns 3 (2 explicit + 1 in helper method body) rather than 7, but 7 actual tiles are rendered. All navigation uses `context.push`.

## Verification

- `flutter analyze lib/features/shell/ui/more_menu_screen.dart` — No issues found
- `grep "context.go("` — no matches (PASS)
- `grep "hoomiColors.danger"` — 1 match (Sign Out only)
- `grep "class MoreMenuScreen extends ConsumerWidget"` — match confirmed
- 7 tiles: 6 via `_tile()` + 1 inline `ListTile` for Sign Out

## Self-Check: PASSED

- File exists: lib/features/shell/ui/more_menu_screen.dart — FOUND
- Commit 08861cd — FOUND
