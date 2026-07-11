---
phase: 33-design-system-v2
plan: "03"
subsystem: core/theme + settings/data
tags: [design-system, typography, appearance, state-management, riverpod]
dependency_graph:
  requires:
    - 33-01 (Env keys, HoomiDensityTokens)
    - 33-02 (HoomiAccentPalette, HoomiColors v2)
  provides:
    - HoomiTypography v2 with displayTitle/valueFigure/labelStrong/mutedText
    - buildTextTheme(brightness, fontShift, inkColor, inkSoftColor)
    - AppearanceState (accentPalette, density, cardStyle, themeMode)
    - AppearanceNotifier (load/persist all 4 fields)
    - appearanceNotifierProvider (StateNotifierProvider)
    - themeModeNotifierProvider (Provider<ThemeMode> forwarding alias)
    - appPreferencesStoreProvider (moved from theme_mode_notifier.dart)
  affects:
    - lib/core/theme/app_theme.dart (Plan 05 will consume HoomiTypography + AppearanceState)
    - lib/core/app.dart (Plan 05 will consume appearanceNotifierProvider)
    - lib/features/settings/ui/widgets/theme_selector_tile.dart (fixed .notifier call)
tech_stack:
  added: []
  patterns:
    - ThemeExtension with runtime-computed TextStyle fields (non-const constructor)
    - StateNotifier + SharedPreferences persistence pattern (4-field expansion of ThemeModeNotifier)
    - Provider<ThemeMode> forwarding alias for backward-compat migration
    - Enum.name serialization for HoomiAccentPalette/HoomiDensity/HoomiCardStyle
    - switch expression for ThemeMode parse with default fallback
key_files:
  created:
    - lib/features/settings/data/appearance_notifier.dart
  modified:
    - lib/core/theme/hoomi_typography.dart
    - lib/features/settings/data/theme_mode_notifier.dart
    - lib/features/settings/ui/widgets/theme_selector_tile.dart
decisions:
  - "HoomiTypography non-const constructor — semantic fields require runtime Color values injected from AppTheme.buildTheme()"
  - "@immutable removed from HoomiTypography — consistent with HoomiColors v2 precedent"
  - "theme_mode_notifier.dart becomes re-export shim — preserves all existing imports without changes"
  - "theme_selector_tile.dart .notifier call updated to appearanceNotifierProvider.notifier (Rule 1 fix)"
  - "appPreferencesStoreProvider moved to appearance_notifier.dart; re-exported from theme_mode_notifier.dart"
  - "Worktree branched before wave 1 commits — merged master to bring in HoomiAccentPalette and Env keys"
metrics:
  duration: "~7 minutes"
  completed: "2026-05-18"
  tasks_completed: 2
  files_modified: 4
---

# Phase 33 Plan 03: HoomiTypography v2 + AppearanceNotifier Summary

HoomiTypography expanded to 5 fields with 4 semantic TextStyle additions; AppearanceNotifier created as single source of truth for all 4 appearance preferences with SharedPreferences persistence.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Expand HoomiTypography with semantic fields + update buildTextTheme | e8bb0e7 | lib/core/theme/hoomi_typography.dart |
| 2 | Create appearance_notifier.dart with AppearanceState + AppearanceNotifier + providers | 6d8f921 | lib/features/settings/data/appearance_notifier.dart, lib/features/settings/data/theme_mode_notifier.dart, lib/features/settings/ui/widgets/theme_selector_tile.dart |

## What Was Built

### Task 1 — HoomiTypography v2

`HoomiTypography` ThemeExtension expanded:
- Constructor now requires: `fontFamily`, `displayTitle`, `valueFigure`, `labelStrong`, `mutedText`
- `displayTitle`: 28sp/w700/lh1.20 — exempt from fontShift
- `valueFigure`: 13sp+fontShift/w700/lh1.25 — monetary emphasis
- `labelStrong`: 13sp+fontShift/w700/lh1.40 — inline strong labels
- `mutedText`: 11sp/w400/lh1.40 — muted/placeholder text, inkMuted color

`buildTextTheme()` updated:
- Signature: `{required Brightness brightness, double fontShift = 0.0, Color? inkColor, Color? inkSoftColor}`
- fontShift applied to: bodyLarge (16+shift), bodyMedium (13+shift), bodySmall (13+shift), labelSmall (11+shift)
- display roles fixed at 28sp — exempt from fontShift
- titleLarge updated to 16sp/w700 (was 20sp/w600)
- inkColor/inkSoftColor params; fallback to hardcoded hex for backward compat

Removed: `static const light`, `static const dark`, `@immutable`, unused `_fontFamily`
Updated: `copyWith()` and `lerp()` cover all 5 fields

### Task 2 — AppearanceNotifier + providers

`AppearanceState` @immutable class:
- `accentPalette: HoomiAccentPalette` (default: terracotta)
- `density: HoomiDensity` (default: comfortable)
- `cardStyle: HoomiCardStyle` (default: elevated)
- `themeMode: ThemeMode` (default: ThemeMode.system)
- `copyWith()` for all 4 fields

`AppearanceNotifier extends StateNotifier<AppearanceState>`:
- `load()`: reads all 4 SharedPreferences keys, parses with fallback, single state update in try/catch
- `setAccentPalette/setDensity/setCardStyle/setThemeMode`: persist then `copyWith()`
- Parse helpers: `_parsePalette/_parseDensity/_parseCardStyle` use `enum.values.firstWhere(orElse: fallback)`, `_parseThemeMode` uses switch expression

Providers declared:
- `appearanceNotifierProvider`: `StateNotifierProvider<AppearanceNotifier, AppearanceState>`
- `themeModeNotifierProvider`: `Provider<ThemeMode>` forwarding alias
- `appPreferencesStoreProvider`: moved here from `theme_mode_notifier.dart`

`theme_mode_notifier.dart` replaced with re-export shim:
```dart
export 'appearance_notifier.dart' show themeModeNotifierProvider, appPreferencesStoreProvider;
```

## Success Criteria Verification

| Criterion | Status |
|-----------|--------|
| HoomiTypography has 4 new semantic fields | PASS |
| buildTextTheme() accepts fontShift + ink colors | PASS |
| fontShift applied to body/label not display | PASS |
| static const light/dark removed | PASS |
| AppearanceState has 4 fields with correct defaults | PASS |
| AppearanceNotifier loads/persists all 4 fields | PASS |
| appearanceNotifierProvider (StateNotifierProvider) | PASS |
| themeModeNotifierProvider (Provider<ThemeMode>) | PASS |
| appPreferencesStoreProvider moved | PASS |
| theme_mode_notifier.dart re-exports only | PASS |
| flutter analyze 0 errors on all 3 plan files | PASS |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Merged master to bring in wave 1 dependencies**
- **Found during:** Task 2 — `flutter analyze` reported `HoomiAccentPalette` undefined, `Env.densityKey` undefined, `Env.cardStyleKey` undefined
- **Issue:** Worktree branched from master before Plans 33-01/33-02 were merged in. Wave 2 worktree started from an older base that lacked HoomiAccentPalette (Plan 02) and new Env keys (Plan 01).
- **Fix:** `git merge master` — brought in dc79d85 (Plan 01), 0520df2 + be56521 (Plan 02)
- **Commit:** ae54de0 (merge commit)

**2. [Rule 1 - Bug] Fixed theme_selector_tile.dart .notifier call**
- **Found during:** Task 2 — grep discovered `.read(themeModeNotifierProvider.notifier)` in theme_selector_tile.dart
- **Issue:** `themeModeNotifierProvider` is now a `Provider<ThemeMode>` (not `StateNotifierProvider`). Calling `.notifier` on it would throw at runtime.
- **Fix:** Changed import to `appearance_notifier.dart` and changed `.read(themeModeNotifierProvider.notifier)` to `.read(appearanceNotifierProvider.notifier)`
- **Files modified:** `lib/features/settings/ui/widgets/theme_selector_tile.dart`
- **Commit:** 6d8f921

**3. [Rule 3 - Blocking] Exported appPreferencesStoreProvider from theme_mode_notifier.dart**
- **Found during:** Task 2 — `notification_toggle_tile.dart` imports `theme_mode_notifier.dart` and uses `appPreferencesStoreProvider`
- **Issue:** The re-export shim initially only exported `themeModeNotifierProvider`; `appPreferencesStoreProvider` was missing
- **Fix:** Added `appPreferencesStoreProvider` to the export show list
- **Files modified:** `lib/features/settings/data/theme_mode_notifier.dart`
- **Commit:** 6d8f921

**4. [Rule 1 - Bug] Removed unreachable switch default in _serializeThemeMode**
- **Found during:** Task 2 analysis
- **Issue:** `ThemeMode` is exhaustive with 3 values; a `_ => 'system'` default was flagged `unreachable_switch_case`
- **Fix:** Removed the unreachable default arm
- **Commit:** 6d8f921

## Known Stubs

None — all AppearanceNotifier methods are fully implemented.

## Threat Flags

None — only SharedPreferences read/write; all parse helpers use exhaustive fallback per T-33-03 mitigation.

## Self-Check: PASSED

- lib/core/theme/hoomi_typography.dart — FOUND, contains displayTitle
- lib/features/settings/data/appearance_notifier.dart — FOUND, contains AppearanceState
- lib/features/settings/data/theme_mode_notifier.dart — FOUND (re-export shim)
- commit e8bb0e7 — FOUND
- commit 6d8f921 — FOUND
- flutter analyze 3 files: No issues found
