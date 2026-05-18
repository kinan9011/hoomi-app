---
phase: 34
plan: "04"
subsystem: settings/appearance
tags: [ui, settings, appearance, riverpod, flutter]
dependency_graph:
  requires: [34-01]
  provides: [AppearanceScreen at lib/features/settings/ui/appearance_screen.dart]
  affects: [appearance route /appearance, AppearanceNotifier]
tech_stack:
  added: []
  patterns: [ConsumerWidget, SegmentedButton, ThemeExtension, switch expression]
key_files:
  created:
    - lib/features/settings/ui/appearance_screen.dart
  modified: []
decisions:
  - "_sectionHeader as instance method (not static) — avoids unused HoomiColors warning while keeping signature clean"
  - "switch expression for palette display name — exhaustive, no default branch needed"
metrics:
  duration: "5 minutes"
  completed: "2026-05-18"
  tasks_completed: 1
  tasks_total: 1
---

# Phase 34 Plan 04: AppearanceScreen Summary

AppearanceScreen ConsumerWidget with 5 sections wired to AppearanceNotifier (Phase 33) — theme mode, accent swatch tiles, card style, density, language.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Create AppearanceScreen with all 5 sections | 288a927 | lib/features/settings/ui/appearance_screen.dart |

## What Was Built

Single file `lib/features/settings/ui/appearance_screen.dart` (153 lines):

- `AppearanceScreen` — ConsumerWidget Scaffold; AppBar title from `l10n.appearance`
- `_sectionHeader()` — uppercase 11sp/w700/inkMuted helper with 0.6 letterSpacing
- `_AccentSwatchTile` — ConsumerWidget ListTile with CircleAvatar(radius:16), checkmark when selected, calls `setAccentPalette()`
- Sections A–E wired to `appearanceNotifierProvider` with live-preview (state updates trigger immediate repaint)

## Deviations from Plan

None — plan executed exactly as written.

## Verification

- `flutter analyze lib/features/settings/ui/appearance_screen.dart` → No issues found
- `class AppearanceScreen extends ConsumerWidget` — 1 match
- `class _AccentSwatchTile extends ConsumerWidget` — 1 match
- `HoomiAccentPalette.` references — 5 (terracotta, forest, indigo, graphite, tan)
- `HoomiColors.forAccent` — 1 match
- `SegmentedButton<HoomiCardStyle>` — 1 match
- `SegmentedButton<HoomiDensity>` — 1 match
- `appearanceNotifierProvider` — 6 matches (watch×2, notifier reads×4)
- `ThemeSelectorTile` + `LanguageSelectorTile` — 2 matches

## Self-Check: PASSED

- File exists: lib/features/settings/ui/appearance_screen.dart ✓
- Commit 288a927 exists ✓
