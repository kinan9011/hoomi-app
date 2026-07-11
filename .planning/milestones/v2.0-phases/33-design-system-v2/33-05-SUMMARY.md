---
phase: 33-design-system-v2
plan: "05"
subsystem: core/theme + core/app + settings/ui
tags: [design-system, app-theme, riverpod, v2-tokens, convergence]
dependency_graph:
  requires:
    - 33-01 (HoomiShadows v2, HoomiDensityTokens v2, Env keys)
    - 33-02 (HoomiColors v2 with forAccent factory)
    - 33-03 (HoomiTypography v2, AppearanceState, AppearanceNotifier, appearanceNotifierProvider)
    - 33-04 (HoomiCard v2 ConsumerWidget — HoomiCardStyle in hoomi_spacing.dart)
  provides:
    - AppTheme.buildTheme() — pure function replacing static lightTheme/darkTheme
    - app.dart wired to appearanceNotifierProvider for live app-wide repaints
    - End-to-end v2 token system — accent palette switch triggers MaterialApp rebuild
  affects:
    - All screens (MaterialApp theme propagation — transparent to call sites)
tech_stack:
  added: []
  patterns:
    - Pure function theme builder (AppTheme.buildTheme) instead of static getters
    - ref.watch(appearanceNotifierProvider) for reactive MaterialApp theme rebuild
    - ColorScheme.fromSeed + copyWith pattern for v2 color overrides
    - HoomiTypography instance constructed per-build (non-const, runtime colors)
key_files:
  created: []
  modified:
    - lib/core/theme/app_theme.dart
    - lib/core/app.dart
decisions:
  - "AppTheme.buildTheme() is a pure function — no side effects, no global state reads; all inputs are typed enum fields (T-33-06 accepted)"
  - "HoomiShadows import removed from app_theme.dart — shadows are used in hoomi_card.dart, not needed at theme-build time"
  - "theme_selector_tile.dart required no changes — Plan 33-03 already migrated it to appearanceNotifierProvider.notifier"
  - "Merged master (fast-forward to 73ae6ef) at execution start to bring in all wave 1-4 changes"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-18"
  tasks_completed: 2
  files_modified: 2
---

# Phase 33 Plan 05: AppTheme.buildTheme() + app.dart wiring Summary

AppTheme.buildTheme() pure function replaces static lightTheme/darkTheme getters; app.dart now watches appearanceNotifierProvider and passes AppearanceState to buildTheme, enabling immediate app-wide repaints on accent palette and density changes.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Replace AppTheme static getters with buildTheme() pure function | 681ccfd | lib/core/theme/app_theme.dart |
| 2 | Wire app.dart to appearanceNotifierProvider + confirm theme_selector_tile.dart | 3258be0 | lib/core/app.dart |

## What Was Built

### Task 1 — AppTheme.buildTheme()

`AppTheme` class changes:
- Removed `static ThemeData get lightTheme` and `static ThemeData get darkTheme`
- Added `static ThemeData buildTheme({required AppearanceState state, required Brightness brightness})`

Implementation:
1. `HoomiColors.forAccent(state.accentPalette, brightness)` — computes all 17 OKLCH-based tokens
2. `ColorScheme.fromSeed(seedColor: colors.accent, brightness: brightness).copyWith(...)` with v2 overrides: `primary: colors.accent`, `onPrimary: colors.accentInk`, `primaryContainer: colors.accentSoft`, `surface: colors.surface`, `onSurface: colors.ink`, `outline: colors.hairline`, `error: colors.danger`
3. `HoomiTypography(fontFamily: 'Plus Jakarta Sans', ...)` with all 4 semantic fields using density-shifted font sizes
4. `HoomiTypography.buildTextTheme(brightness: brightness, fontShift: state.density.fontShift, inkColor: colors.ink, inkSoftColor: colors.inkSoft)`
5. `ListTileThemeData(minVerticalPadding: state.density.rowPad)`
6. `ThemeData(useMaterial3: true, colorScheme, textTheme, listTileTheme, extensions: [colors, typography])` — extensions are NOT const

### Task 2 — app.dart wiring

`app.dart` changes:
- Import: `theme_mode_notifier.dart` → `appearance_notifier.dart`
- `final appearance = ref.watch(appearanceNotifierProvider)` (was `ref.watch(themeModeNotifierProvider)`)
- `theme: AppTheme.buildTheme(state: appearance, brightness: Brightness.light)`
- `darkTheme: AppTheme.buildTheme(state: appearance, brightness: Brightness.dark)`
- `themeMode: appearance.themeMode`

`theme_selector_tile.dart`: No changes required — Plan 33-03 already migrated to `appearanceNotifierProvider.notifier`.

## Success Criteria Verification

| Criterion | Status |
|-----------|--------|
| AppTheme.buildTheme() implemented | PASS |
| static lightTheme/darkTheme removed | PASS |
| app.dart watches appearanceNotifierProvider | PASS |
| app.dart passes AppearanceState to buildTheme | PASS |
| theme_selector_tile.dart uses appearanceNotifierProvider.notifier | PASS (Plan 33-03) |
| grep -rn 'AppTheme\.lightTheme\|AppTheme\.darkTheme' lib/ → 0 | PASS |
| grep -rn 'themeModeNotifierProvider\.notifier' lib/ → 0 | PASS |
| flutter analyze lib/core/theme/app_theme.dart: No issues | PASS |
| flutter analyze lib/core/app.dart: No issues | PASS |
| flutter analyze lib/ returns zero errors | PASS (59 pre-existing info warnings only) |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Merged master before execution to bring in wave 1-4 changes**
- **Found during:** Pre-execution setup
- **Issue:** Worktree branched before Plans 33-01 through 33-04 were merged to master. `app_theme.dart` in the worktree lacked the v2 API (HoomiColors.forAccent, HoomiTypography with 4 semantic fields, AppearanceNotifier).
- **Fix:** `git merge master` — fast-forward to 73ae6ef (Plan 33-04 merge commit)

**2. [Rule 1 - Bug] Removed unused hoomi_shadows.dart import from app_theme.dart**
- **Found during:** Task 1 — flutter analyze reported `unused_import`
- **Issue:** Plan template listed `hoomi_shadows.dart` as an import, but shadows are used in `hoomi_card.dart` not `app_theme.dart`. The `buildTheme()` function does not reference `HoomiShadows`.
- **Fix:** Removed `import 'hoomi_shadows.dart'`
- **Files modified:** `lib/core/theme/app_theme.dart`
- **Commit:** 681ccfd

**3. [Observation] theme_selector_tile.dart already migrated**
- Plan 33-05 listed migrating `theme_selector_tile.dart` as part of Task 2. Plan 33-03 already performed this migration (Rule 1 bug fix). No changes were needed. This is documented, not a deviation.

## Known Stubs

None — buildTheme() is fully implemented with live OKLCH token computation and density-shifted typography.

## Threat Flags

None — no new network endpoints, auth paths, file access, or trust boundary changes. All buildTheme() inputs are enum-typed (T-33-06 accepted).

## Self-Check: PASSED

- lib/core/theme/app_theme.dart — FOUND, contains buildTheme, no lightTheme/darkTheme
- lib/core/app.dart — FOUND, contains appearanceNotifierProvider, AppTheme.buildTheme (×2)
- commit 681ccfd — FOUND
- commit 3258be0 — FOUND
- flutter analyze lib/ — No errors (59 pre-existing info only)
