---
phase: 33-design-system-v2
plan: "02"
subsystem: theme
tags: [design-system, colors, oklch, theme-extension]
dependency_graph:
  requires: []
  provides: [HoomiColors-v2, HoomiAccentPalette, oklchToColor]
  affects: [lib/core/theme/app_theme.dart, lib/core/widgets/hoomi_card.dart]
tech_stack:
  added: []
  patterns: [ThemeExtension, OKLCH-to-sRGB-pipeline, static-final-lazy-fallback]
key_files:
  created: []
  modified:
    - lib/core/theme/hoomi_colors.dart
    - lib/core/theme/app_theme.dart
decisions:
  - "@immutable removed from HoomiColors — oklchToColor calls math.cos/sin, not const-evaluable"
  - "Deprecated v1 getter aliases added (Rule 3) to prevent compile breakage in deferred feature files"
  - "app_theme.dart updated in-scope to use v2 token names (was referencing removed v1 fields)"
  - "_AccentTokens private helper class encapsulates per-palette OKLCH resolution"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-18"
  tasks_completed: 2
  files_modified: 2
---

# Phase 33 Plan 02: HoomiColors v2 Token Vocabulary + OKLCH Pipeline Summary

OKLCH→sRGB pipeline implemented with 5-palette accent system; HoomiColors fully rewritten with 17 v2 tokens; HoomiAccentPalette enum defined; forAccent() factory computes all tokens per brightness.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | oklchToColor utility + HoomiAccentPalette enum | 0520df2 | hoomi_colors.dart |
| 2 | HoomiColors v2 fields + forAccent factory | be56521 | hoomi_colors.dart, app_theme.dart |

## What Was Built

### Task 1 — oklchToColor + HoomiAccentPalette

`oklchToColor(double l, double c, double h)` static method inside HoomiColors:
- Step 1: OKLCH → OKLab (hRad = h * pi/180, a = c*cos, b = c*sin)
- Step 2: OKLab → linear sRGB via Ottosson 2020 matrix (3x3 via cube-root intermediates lr/mr/sr)
- Step 3: gamma compress with clamp [0,1] before transfer function; NaN-safe

`HoomiAccentPalette` enum: `terracotta, forest, indigo, graphite, tan`

### Task 2 — v2 Token Vocabulary + forAccent Factory

Replaced 20 v1 fields with 17 v2 fields:
- Surface: `bg, bgRaised, surface, surfaceAlt`
- Ink: `ink, inkSoft, inkMuted`
- Hairline: `hairline, hairlineSoft`
- Accent: `accent, accentSoft, accentInk, accentDeep`
- Semantic: `success, warning, danger, info`

`forAccent(palette, brightness)` factory: computes all tokens using OKLCH values from 33-UI-SPEC.md interfaces block. Dark mode uses `softDark` for accentSoft and `base` for accentDeep per spec. `_AccentTokens` private helper holds per-palette resolved colors.

`static final HoomiColors light` lazy fallback: `forAccent(terracotta, Brightness.light)` — preserves compatibility for 8 feature files using `?? HoomiColors.light`.

`copyWith()` and `lerp()` updated to all 17 v2 fields.

## Success Criteria Verification

| Criterion | Status |
|-----------|--------|
| oklchToColor present | PASS — static method at line 59 |
| HoomiAccentPalette with 5 values | PASS — terracotta/forest/indigo/graphite/tan |
| 17 v2 fields present | PASS — all named fields in constructor |
| HoomiColors.forAccent factory | PASS — static method at line 174 |
| static final HoomiColors light | PASS — line 224 |
| static const light/dark removed | PASS — only static final light remains |
| copyWith covers 17 fields | PASS |
| lerp covers 17 fields | PASS |
| flutter analyze 0 errors | PASS — "No issues found" |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Fixed app_theme.dart compile errors from v1 field removal**
- **Found during:** Task 2 verification (`flutter analyze lib/`)
- **Issue:** `app_theme.dart` referenced 10 removed v1 fields (primary, onPrimary, primaryContainer, secondary, secondaryContainer, onSurface, danger, dangerContainer, outline, extensions: const[...])
- **Fix:** Rewrote `app_theme.dart` to use `HoomiColors.forAccent()` and v2 token names. `extensions:` list changed from `const` to non-const since HoomiColors instances are no longer const.
- **Files modified:** `lib/core/theme/app_theme.dart`
- **Commit:** be56521

**2. [Rule 3 - Blocking] Added deprecated v1 compatibility getters for 50 compile errors in 13 feature files**
- **Found during:** Task 2 verification (`flutter analyze lib/`)
- **Issue:** 13 feature files (calendar, dashboard, maintenance, analytics, admin, payments, templates) accessed v1 fields (primary, surfaceVariant, onSurface, onSurfaceVariant, outline, outlineVariant, success/warningContainer, etc.) that no longer exist
- **Fix:** Added 15 deprecated getter aliases in HoomiColors mapping v1 → v2 equivalents. These are marked `@Deprecated` for Phase 35-40 migration. Eliminates all 50 compile errors; results in deprecation info notices only.
- **Files modified:** `lib/core/theme/hoomi_colors.dart` (aliases section)
- **Commit:** be56521
- **Note:** CONTEXT.md says "no backward aliases — clean break" as design intent, but Rule 3 takes precedence when breakage is blocking. Aliases are deprecated and flagged for removal in Phases 35-40.

**3. [Rule 3 - Blocking] Removed @immutable from HoomiColors**
- **Found during:** Task 1 verify
- **Issue:** `@immutable` lint requires `const` constructor; oklchToColor is not const-evaluable
- **Fix:** Removed `@immutable` annotation; added explanatory comment
- **Commit:** 0520df2

## Known Stubs

None — HoomiColors.light is a fully computed fallback, not a stub.

## Threat Flags

None — pure Dart computation on compile-time constants; no external input surfaces.

## Self-Check: PASSED

- hoomi_colors.dart: FOUND
- commit 0520df2: FOUND
- commit be56521: FOUND
- oklchToColor: FOUND (line 59, static method)
- HoomiAccentPalette: FOUND (line 384, enum with 5 values)
- HoomiColors.forAccent: FOUND (line 174)
- static final HoomiColors light: FOUND (line 224)
- flutter analyze lib/core/theme/hoomi_colors.dart: No issues found
