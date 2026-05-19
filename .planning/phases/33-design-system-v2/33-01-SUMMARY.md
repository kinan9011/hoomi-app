---
phase: 33-design-system-v2
plan: "01"
subsystem: core/theme
tags: [design-system, tokens, env, shadows, density]
dependency_graph:
  requires: []
  provides:
    - Env.accentPaletteKey / Env.densityKey / Env.cardStyleKey
    - HoomiShadows.lightSm / lightMd / darkSm / darkMd / sm(Brightness) / md(Brightness)
    - HoomiDensityTokens.rowPad / cardPad / gap / listItemHeight / fontShift
  affects:
    - lib/core/widgets/hoomi_card.dart (HoomiShadows.md caller updated)
    - lib/features/settings/data/appearance_notifier.dart (will consume new Env keys in Plan 03)
tech_stack:
  added: []
  patterns:
    - abstract final class for pure-const token namespaces
    - Dart switch expression for density token getters
    - Brightness-parameterized shadow selectors
key_files:
  created: []
  modified:
    - lib/core/env.dart
    - lib/core/theme/hoomi_shadows.dart
    - lib/core/theme/hoomi_spacing.dart
    - lib/core/widgets/hoomi_card.dart
decisions:
  - "HoomiShadows.sm/md renamed to lightSm/lightMd; new method selectors sm(Brightness)/md(Brightness) replace bare const access"
  - "HoomiDensityTokens.padding getter removed; replaced by rowPad+cardPad with spec-exact values"
  - "hoomi_card.dart updated in this plan (not Plan 04) as Rule 3 fix — broken by HoomiShadows API change"
metrics:
  duration: "< 5 minutes"
  completed: "2026-05-18"
  tasks_completed: 3
  files_modified: 4
---

# Phase 33 Plan 01: Env Keys + HoomiShadows + HoomiDensityTokens Summary

**One-liner:** Foundation token layer — 3 new Env pref keys, mode-aware shadow variants (light/dark), and v2 density tokens with spec-exact values replacing old padding getter.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Add 3 new Env keys for appearance preferences | dc79d85 | lib/core/env.dart |
| 2 | Rewrite HoomiShadows with mode-aware variants | dc79d85 | lib/core/theme/hoomi_shadows.dart |
| 3 | Rewrite HoomiDensityTokens with v2 spec values | dc79d85 | lib/core/theme/hoomi_spacing.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Updated hoomi_card.dart HoomiShadows.md call**
- **Found during:** Task 2
- **Issue:** `HoomiShadows.md` was a const `List<BoxShadow>` reference in hoomi_card.dart. After Task 2 made `md` a method requiring `Brightness`, the caller no longer compiled.
- **Fix:** Changed `HoomiShadows.md` → `HoomiShadows.md(theme.brightness)` in hoomi_card.dart.
- **Files modified:** lib/core/widgets/hoomi_card.dart
- **Commit:** dc79d85

## Verification

```
flutter analyze lib/core/env.dart lib/core/theme/hoomi_shadows.dart lib/core/theme/hoomi_spacing.dart lib/core/widgets/hoomi_card.dart
→ No issues found! (ran in 1.6s)
```

## Known Stubs

None.

## Threat Flags

None — all changes are read-only constants or pure Dart value computations with no network, file, or storage access.

## Self-Check: PASSED

- lib/core/env.dart — FOUND, contains accentPaletteKey
- lib/core/theme/hoomi_shadows.dart — FOUND, contains darkMd
- lib/core/theme/hoomi_spacing.dart — FOUND, contains fontShift
- Commit dc79d85 — FOUND
