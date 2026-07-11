---
phase: 33-design-system-v2
verified: 2026-05-18T22:02:00+02:00
status: human_needed
score: 14/14 must-haves verified
overrides_applied: 0
re_verification: false
human_verification:
  - test: "Switch accent palette at runtime and observe app repaint"
    expected: "All accent-colored elements (buttons, FAB, chips, active nav items) repaint immediately with the new palette — terracotta/forest/indigo/graphite/tan"
    why_human: "Riverpod reactive rebuild confirmed in code; actual visual repaint requires device or emulator"
  - test: "Compare page background, sticky headers, cards, alt-surface areas visually"
    expected: "bg vs bgRaised vs surface vs surfaceAlt are visually distinct layers (not the same color)"
    why_human: "OKLCH math correct in code; perceptual distinctness requires visual inspection"
  - test: "Inspect Plus Jakarta Sans rendering at all 4 type sizes (28/16/13/11sp)"
    expected: "Display titles 28/w700, section titles 16/w700, value figures 13/w700, labels 11/w700 — all in Plus Jakarta Sans"
    why_human: "Google Fonts loading and actual render cannot be verified by grep"
  - test: "Switch density from compact to cozy and observe row + card padding change without restart"
    expected: "List item row padding changes (10→18dp), card padding changes (12→20dp) — no app restart"
    why_human: "State propagation confirmed in code; visual padding changes require running app"
  - test: "Toggle dark mode and compare card shadow visibility"
    expected: "Elevated cards show visible shadow in light mode; near-invisible (0x66 alpha = 40%) in dark mode"
    why_human: "Shadow tokens correct in code; visual alpha difference requires screen inspection"
  - test: "Inspect inkMuted color on placeholder text, disabled elements, timestamps"
    expected: "inkMuted renders as approximately #968980 (light) or #968F88 (dark) — clearly tertiary/muted vs inkSoft"
    why_human: "OKLCH values verified in code; perceived color correctness requires visual check"
---

# Phase 33: Design System v2 Verification Report

**Phase Goal:** The app has a new token architecture that all subsequent phases consume — accent palettes switch globally, surface layers are visually distinct, typography and spacing match the prototype spec, and shadows adapt to mode.
**Verified:** 2026-05-18T22:02:00+02:00
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | HoomiDensity exposes rowPad/cardPad/gap/listItemHeight/fontShift with spec-exact values | VERIFIED | `hoomi_spacing.dart` lines 50-79: all 5 getters present with switch expressions; compact/comfortable/cozy values match spec (10/14/18, 12/16/20, etc.) |
| 2 | HoomiShadows exposes lightSm/lightMd/darkSm/darkMd plus sm(Brightness)/md(Brightness) selectors | VERIFIED | `hoomi_shadows.dart`: 4 const list variants + 2 Brightness-parameterized methods; darkMd confirmed at lines 17-20 |
| 3 | Env.accentPaletteKey, Env.densityKey, Env.cardStyleKey constants exist | VERIFIED | `env.dart` lines 29-37: all 3 static const String keys present with doc comments |
| 4 | HoomiColors v2 has all 17 token fields (bg/bgRaised/surface/surfaceAlt/ink/inkSoft/inkMuted/hairline/hairlineSoft/accent/accentSoft/accentInk/accentDeep/success/warning/danger/info) | VERIFIED | `hoomi_colors.dart` lines 17-61: constructor requires all 17 fields; grep count 33 for bgRaised/inkMuted/accentDeep/hairlineSoft |
| 5 | HoomiColors.forAccent(palette, brightness) factory computes all tokens for all 5 palettes | VERIFIED | `hoomi_colors.dart` lines 174-219: factory present, switches on all 5 palette enum values, both brightness branches complete |
| 6 | HoomiColors.light static final exists as terracotta/light fallback | VERIFIED | `hoomi_colors.dart` line 224: `static final HoomiColors light = HoomiColors.forAccent(HoomiAccentPalette.terracotta, Brightness.light)` |
| 7 | HoomiAccentPalette enum has 5 values: terracotta, forest, indigo, graphite, tan | VERIFIED | `hoomi_colors.dart` line 384: `enum HoomiAccentPalette { terracotta, forest, indigo, graphite, tan }` |
| 8 | inkMuted renders at spec OKLCH value (light: 0.58,0.008,50; dark: 0.58,0.01,60) | VERIFIED | `hoomi_colors.dart` lines 185 and 207: exact values match spec |
| 9 | HoomiTypography has 4 semantic fields: displayTitle, valueFigure, labelStrong, mutedText | VERIFIED | `hoomi_typography.dart` lines 21-31: all 4 fields present with correct spec sizes and weights |
| 10 | buildTextTheme() accepts fontShift, inkColor, inkSoftColor and applies fontShift to body/label only | VERIFIED | `hoomi_typography.dart` lines 38-140: signature correct; fontShift applied to bodyLarge/bodyMedium/bodySmall/labelSmall; display/title roles fixed |
| 11 | AppearanceState holds accentPalette/density/cardStyle/themeMode with correct defaults; AppearanceNotifier persists and restores all 4 fields | VERIFIED | `appearance_notifier.dart` lines 20-45 (state) + 50-126 (notifier): all 4 fields, correct defaults, load() reads all 4 Env keys with fallback parse |
| 12 | appearanceNotifierProvider (StateNotifierProvider) and themeModeNotifierProvider (Provider<ThemeMode>) declared | VERIFIED | `appearance_notifier.dart` lines 130-141: both providers present with correct types |
| 13 | HoomiCard is ConsumerWidget reading density.cardPad from appearanceNotifierProvider; uses v2 token names; elevated style uses HoomiShadows.md(brightness) | VERIFIED | `hoomi_card.dart` line 11: `extends ConsumerWidget`; line 29: `ref.watch(appearanceNotifierProvider)`; line 48: `HoomiShadows.md(brightness)`; surfaceAlt/surface/hairline/hairlineSoft all present; no v1 token names |
| 14 | AppTheme.buildTheme(state, brightness) replaces static getters; app.dart watches appearanceNotifierProvider; MaterialApp rebuilds on accent/density change | VERIFIED | `app_theme.dart` line 22: `buildTheme()` present; no lightTheme/darkTheme in codebase; `app.dart` lines 106/111/112: `ref.watch(appearanceNotifierProvider)` feeds both theme and darkTheme via `AppTheme.buildTheme()` |

**Score: 14/14 truths verified**

---

### Deferred Items

None — all phase 33 truths are verified in code.

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/core/env.dart` | 3 new SharedPreferences keys | VERIFIED | accentPaletteKey, densityKey, cardStyleKey present |
| `lib/core/theme/hoomi_shadows.dart` | 4 shadow variants + 2 selectors | VERIFIED | lightSm, lightMd, darkSm, darkMd + sm(Brightness)/md(Brightness) |
| `lib/core/theme/hoomi_spacing.dart` | HoomiDensityTokens with 5 getters + HoomiCardStyle enum | VERIFIED | rowPad/cardPad/gap/listItemHeight/fontShift; HoomiCardStyle moved here from hoomi_card.dart (circular dep fix) |
| `lib/core/theme/hoomi_colors.dart` | HoomiColors v2 + HoomiAccentPalette + oklchToColor | VERIFIED | All 17 fields, OKLCH pipeline, enum, forAccent factory, static final light |
| `lib/core/theme/hoomi_typography.dart` | HoomiTypography v2 with semantic fields | VERIFIED | 4 semantic fields + buildTextTheme with fontShift/ink params |
| `lib/features/settings/data/appearance_notifier.dart` | AppearanceState + AppearanceNotifier + 2 providers | VERIFIED | Full implementation; no circular import (HoomiCardStyle from hoomi_spacing, not hoomi_card) |
| `lib/core/theme/app_theme.dart` | AppTheme.buildTheme() pure function | VERIFIED | Static method; no old lightTheme/darkTheme; all 6 build steps implemented |
| `lib/core/app.dart` | MaterialApp.router with dynamic theme from appearanceNotifierProvider | VERIFIED | Lines 106-113: watch provider, pass to buildTheme twice, themeMode from state |
| `lib/core/widgets/hoomi_card.dart` | HoomiCard v2 ConsumerWidget | VERIFIED | ConsumerWidget, v2 tokens, HoomiShadows.md(brightness), re-exports HoomiCardStyle |
| `lib/features/settings/data/theme_mode_notifier.dart` | Re-export shim | VERIFIED | Single export statement re-exporting themeModeNotifierProvider + appPreferencesStoreProvider |
| `lib/features/settings/ui/widgets/theme_selector_tile.dart` | Uses appearanceNotifierProvider.notifier | VERIFIED | Line 39: `.read(appearanceNotifierProvider.notifier)` confirmed |

---

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `hoomi_card.dart` | `hoomi_shadows.dart` | `HoomiShadows.md(brightness)` | WIRED | Line 48 confirmed |
| `hoomi_card.dart` | `appearance_notifier.dart` | `ref.watch(appearanceNotifierProvider)` | WIRED | Line 29 confirmed |
| `appearance_notifier.dart` | `env.dart` | `Env.accentPaletteKey / Env.densityKey / Env.cardStyleKey` | WIRED | Lines 59-61 confirmed |
| `app_theme.dart` | `hoomi_colors.dart` | `HoomiColors.forAccent(state.accentPalette, brightness)` | WIRED | Line 27 confirmed |
| `app_theme.dart` | `appearance_notifier.dart` | `AppearanceState` parameter | WIRED | buildTheme signature requires AppearanceState |
| `app.dart` | `appearance_notifier.dart` | `ref.watch(appearanceNotifierProvider)` | WIRED | Line 106 confirmed |
| `app.dart` | `app_theme.dart` | `AppTheme.buildTheme(...)` | WIRED | Lines 111-112: two calls confirmed |
| `theme_selector_tile.dart` | `appearance_notifier.dart` | `appearanceNotifierProvider.notifier` | WIRED | Line 39 confirmed; old `themeModeNotifierProvider.notifier` absent in lib/ |

---

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|--------------------|--------|
| `app.dart` MaterialApp | `appearance` (AppearanceState) | `appearanceNotifierProvider` → `AppearanceNotifier.load()` → SharedPreferences | Yes — reads 4 keys from device storage; fallback to safe defaults on error | FLOWING |
| `hoomi_card.dart` | `appearance.density.cardPad` | `appearanceNotifierProvider` (same stream) | Yes — live enum value from notifier state | FLOWING |
| `app_theme.dart` | `colors` (HoomiColors) | `HoomiColors.forAccent(state.accentPalette, brightness)` — OKLCH pipeline | Yes — pure computation on enum inputs; 17 real color values per call | FLOWING |

---

### Behavioral Spot-Checks

Step 7b: SKIPPED — no runnable entry points testable without device/emulator (Flutter app). All behavioral truths routed to human verification.

---

### Probe Execution

Step 7c: No probe scripts found in `scripts/*/tests/probe-*.sh`. No probes declared in PLAN files. SKIPPED.

---

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|-------------|-------------|--------|----------|
| DSYS-01 | 33-02, 33-03, 33-05 | User can switch between 5 accent palettes | SATISFIED | HoomiAccentPalette 5-value enum; AppearanceNotifier.setAccentPalette(); AppTheme.buildTheme recomputes on state change; app.dart reactive rebuild |
| DSYS-02 | 33-02, 33-04, 33-05 | App surfaces correct background layers | SATISFIED (code) / NEEDS HUMAN (visual) | 4 distinct OKLCH surface tokens (bg/bgRaised/surface/surfaceAlt) in HoomiColors; HoomiCard uses surfaceAlt/surface; ThemeData registers extension; human check required for visual distinctness |
| DSYS-03 | 33-03, 33-05 | Updated typography — 28/w700 display, 16/w700 section, 13/w700 values, 11/w700 small labels (Plus Jakarta Sans) | SATISFIED (code) / NEEDS HUMAN (render) | NOTE: REQUIREMENTS.md says "w800" but 33-UI-SPEC.md (authoritative design contract) specifies w700. Implementation follows UI-SPEC. buildTextTheme + HoomiTypography semantic fields match UI-SPEC exactly. |
| DSYS-04 | 33-01, 33-03, 33-04 | Density-aware spacing via rowPad/cardPad | SATISFIED (code) / NEEDS HUMAN (visual) | HoomiDensityTokens with 5 getters; AppearanceNotifier.setDensity(); HoomiCard uses density.cardPad; ListTileThemeData uses density.rowPad |
| DSYS-05 | 33-04 | Cards render flat/outlined/elevated per preference | SATISFIED (code) / NEEDS HUMAN (visual) | HoomiCard switch covers all 3 styles with correct token references; HoomiCardStyle persisted via AppearanceNotifier |
| DSYS-06 | 33-01 | Shadow tokens adapt to light/dark mode | SATISFIED (code) / NEEDS HUMAN (visual) | HoomiShadows has darkSm/darkMd (0x66 alpha = ~40%) vs lightSm/lightMd (0x0A/0x0F alpha = ~4-6%); md(Brightness) selector wired in HoomiCard |
| DSYS-07 | 33-02 | inkMuted renders at correct color | SATISFIED (code) / NEEDS HUMAN (visual) | light inkMuted: oklch(0.58,0.008,50); dark inkMuted: oklch(0.58,0.01,60) — exact spec values present; mutedText TextStyle in HoomiTypography uses inkMuted |

---

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| `lib/core/theme/hoomi_colors.dart` | 236-293 | 15 `@Deprecated` getter aliases (primary, onPrimary, surfaceVariant, etc.) | INFO | Intentional — Rule 3 deviation to prevent 50 compile errors in 13 feature files during Phases 35-40 migration. All marked @Deprecated with migration target. Not a blocker — explicitly documented in 33-02-SUMMARY.md |

No `TBD`, `FIXME`, `XXX`, or `TODO` markers found in any Phase 33 modified files. No empty return stubs. No hardcoded empty data in rendering paths.

---

### Note on REQUIREMENTS.md w800 vs w700 Discrepancy

DSYS-03 in REQUIREMENTS.md states "28/w800 display titles". The implementation uses w700.

The authoritative source is `33-UI-SPEC.md` (the design contract approved before planning), which explicitly states:
- "Two weights only: w400 (regular) and w700 (emphasis)"
- displayTitle: 28sp / w700

The UI-SPEC was approved before execution. REQUIREMENTS.md contains a documentation error (w800 was never in the design contract). This is not an implementation defect — it is a stale REQUIREMENTS.md value. The w700 implementation is correct per the actual design spec.

**Suggested fix:** Update REQUIREMENTS.md DSYS-03 to read "28/w700 display titles" to match the approved UI-SPEC.

---

### Human Verification Required

**6 items require device/emulator testing.**

#### 1. Accent Palette Switching — Live Repaint

**Test:** Open app, navigate to Appearance settings (Phase 34 — or temporarily call `ref.read(appearanceNotifierProvider.notifier).setAccentPalette(HoomiAccentPalette.forest)` in a test), observe all accent-colored UI elements
**Expected:** Buttons, FAB, chips, and active nav items repaint immediately to the new palette without restart
**Why human:** Riverpod reactive rebuild confirmed in code; visual propagation to all accent call sites requires running app

#### 2. Surface Layer Visual Distinctness

**Test:** Navigate to any list screen (Items, Locations). Compare page background, sticky app bar/header, card backgrounds, and alt-surface areas side by side
**Expected:** bg (warmest off-white) < bgRaised (slightly lighter) < surface (white) < surfaceAlt (slightly warm) — four distinct visible layers
**Why human:** OKLCH values differ by ~0.02-0.03 L units; perceived distinctness at runtime requires visual inspection

#### 3. Typography Rendering (Plus Jakarta Sans)

**Test:** Navigate to Items list (large title 28sp), a card value (13sp/w700), a timestamp or placeholder (11sp/w400 inkMuted)
**Expected:** Plus Jakarta Sans rendered at correct size/weight tiers; no fallback system font visible
**Why human:** Google Fonts loading verified in code; actual font render requires device check

#### 4. Density Switch — Row and Card Padding Without Restart

**Test:** Change density from comfortable to compact, then to cozy (via AppearanceNotifier or when Phase 34 Appearance screen exists)
**Expected:** List row height changes (64 → 56 → 72dp), card content padding changes (16 → 12 → 20dp) — app stays open, no restart
**Why human:** State flow confirmed; visual padding delta requires running app

#### 5. Shadow Light vs Dark Mode

**Test:** Toggle light/dark mode. View elevated HoomiCard in both modes
**Expected:** Light mode: visible card shadow (0x0F/0x0A alpha); Dark mode: near-invisible shadow (0x66/0x66 alpha on black — blends into dark surface)
**Why human:** Alpha values confirmed in code; perceived shadow contrast requires screen inspection

#### 6. inkMuted Color — Tertiary Text Tier

**Test:** Inspect timestamp text, placeholder text, disabled labels in light and dark mode
**Expected:** inkMuted is clearly lighter/more muted than inkSoft, which is lighter than ink — three distinct text tiers visible
**Why human:** OKLCH values (ink 0.18→0.58→0.97 lightness gradient) confirmed; perceived tier separation requires visual check

---

### Gaps Summary

No code-level gaps found. All 14 must-haves are verified in the codebase. All 7 DSYS requirements have complete code implementations. All commits documented in SUMMARYs exist in the repository.

The 6 human verification items are standard runtime/visual checks that cannot be resolved by static code analysis. They represent the difference between "implementation correct" (confirmed) and "visually shipped" (requires device).

One documentation discrepancy noted: REQUIREMENTS.md DSYS-03 says w800, UI-SPEC says w700, code implements w700. The code is correct; REQUIREMENTS.md should be updated.

---

_Verified: 2026-05-18T22:02:00+02:00_
_Verifier: Claude (gsd-verifier)_
