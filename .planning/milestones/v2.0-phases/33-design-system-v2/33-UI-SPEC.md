---
phase: 33
slug: design-system-v2
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-18
---

# Phase 33 — UI Design Contract: Design System v2

> Visual and interaction contract for the v2 token architecture. This phase is foundational —
> all phases 34-40 consume these tokens. Implementors must have zero ambiguity.
>
> Source of truth: `docs/design/project/tokens.jsx`
> Framework: Flutter / Material 3 / Riverpod
> No shadcn — Flutter project. shadcn gate: not applicable.

---

## Design System

| Property | Value |
|----------|-------|
| Tool | none (Flutter ThemeExtension, manual tokens) |
| Preset | not applicable |
| Component library | Material 3 (`useMaterial3: true`) |
| Icon library | Material Icons (existing) |
| Font | Plus Jakarta Sans (google_fonts package) |

---

## Token Architecture Overview

Phase 33 replaces the static v1 `HoomiColors.light` / `HoomiColors.dark` constants with a
dynamic, accent-aware, per-mode token set. The entry point is:

```
AppTheme.buildTheme(AppearanceState state, Brightness brightness)
```

All downstream phases call `Theme.of(context).extension<HoomiColors>()!` — no breaking
callsite changes required in feature screens (they use `colorScheme.*` Material tokens).

---

## Color Token Vocabulary

### Token Names (v2 — replaces v1 field names entirely)

| v2 Token | v1 Equivalent | Semantic Role |
|----------|--------------|---------------|
| `bg` | `surface` (misused) | Page background — app scaffold |
| `bgRaised` | — | Sticky headers, bottom bar, nav rail |
| `surface` | `surface` | Card face, sheet face |
| `surfaceAlt` | `surfaceVariant` | Alt-surface sections, input fill |
| `ink` | `onSurface` | Primary text |
| `inkSoft` | `onSurfaceVariant` | Secondary text, metadata |
| `inkMuted` | — | Placeholder, disabled, timestamp (tertiary) |
| `hairline` | `outline` | Dividers, borders |
| `hairlineSoft` | `outlineVariant` | Subtle dividers, card borders |
| `accent` | `primary` | See Accent Reserved-For list below |
| `accentSoft` | `primaryContainer` | Accent tint fill |
| `accentInk` | `onPrimary` | Text/icon on accent surface |
| `accentDeep` | — | Pressed state, dark accent variant |
| `success` | `success` | Success states |
| `warning` | `warning` | Warning states |
| `danger` | `danger` | Destructive actions only |
| `info` | `info` | Informational states |
| `shadow` | — (not in HoomiColors v1) | Full shadow BoxShadow value — carried via HoomiShadows |
| `shadowSm` | — | Small shadow — carried via HoomiShadows |

### Accent Palettes

Five palettes. Each palette defines 5 sub-tokens applied to `accent`, `accentSoft`, `accentInk`, `accentDeep`.

| Palette | `accent` (base) | `accentSoft` light | `accentSoft` dark | `accentInk` | `accentDeep` |
|---------|----------------|--------------------|--------------------|-------------|--------------|
| terracotta | oklch(0.65 0.14 38) | oklch(0.93 0.04 50) | oklch(0.32 0.06 38) | oklch(0.98 0.01 60) | oklch(0.42 0.10 35) |
| forest | oklch(0.55 0.10 160) | oklch(0.93 0.03 160) | oklch(0.30 0.05 160) | oklch(0.98 0.01 160) | oklch(0.38 0.08 160) |
| indigo | oklch(0.55 0.13 275) | oklch(0.93 0.03 275) | oklch(0.30 0.06 275) | oklch(0.98 0.01 275) | oklch(0.40 0.10 275) |
| graphite | oklch(0.30 0.02 60) | oklch(0.94 0.01 60) | oklch(0.28 0.01 60) | oklch(0.98 0.005 60) | oklch(0.20 0.01 60) |
| tan | oklch(0.58 0.09 65) | oklch(0.94 0.03 65) | oklch(0.30 0.04 65) | oklch(0.98 0.01 65) | oklch(0.40 0.07 65) |

Default palette: **terracotta**.

### Light Mode Surface Tokens (accent-independent)

| Token | OKLCH value | Hex approx | Notes |
|-------|-------------|------------|-------|
| `bg` | oklch(0.985 0.006 60) | #FAF8F4 | Warm off-white scaffold bg |
| `bgRaised` | oklch(0.995 0.004 60) | #FDFCFA | Sticky headers, bottom bar |
| `surface` | oklch(1 0 0) | #FFFFFF | Card face, sheet face |
| `surfaceAlt` | oklch(0.965 0.008 60) | #F5F2EC | Input fill, alt sections |
| `ink` | oklch(0.18 0.01 50) | #2C241E | Primary text |
| `inkSoft` | oklch(0.38 0.01 50) | #5E5147 | Secondary text |
| `inkMuted` | oklch(0.58 0.008 50) | #968980 | Placeholder / disabled / timestamp |
| `hairline` | oklch(0.91 0.008 60) | #E8DDD5 | Dividers, card borders |
| `hairlineSoft` | oklch(0.95 0.006 60) | #F1EBE4 | Subtle borders |
| `success` | oklch(0.55 0.13 150) | #2E7D4F | — |
| `warning` | oklch(0.70 0.15 75) | #B07B10 | — |
| `danger` | oklch(0.55 0.20 25) | #C0392B | Destructive only |
| `info` | oklch(0.55 0.13 230) | #1A65B0 | — |

### Dark Mode Surface Tokens (accent-independent)

| Token | OKLCH value | Hex approx | Notes |
|-------|-------------|------------|-------|
| `bg` | oklch(0.18 0.008 50) | #211D1A | Dark scaffold bg |
| `bgRaised` | oklch(0.22 0.01 50) | #28231F | Sticky headers, bottom bar |
| `surface` | oklch(0.24 0.012 50) | #2D2722 | Card face |
| `surfaceAlt` | oklch(0.27 0.013 50) | #332D27 | Alt sections |
| `ink` | oklch(0.97 0.005 60) | #F5F0EB | Primary text |
| `inkSoft` | oklch(0.78 0.01 60) | #C8BDB6 | Secondary text |
| `inkMuted` | oklch(0.58 0.01 60) | #968F88 | Placeholder / disabled / timestamp |
| `hairline` | oklch(0.32 0.01 50) | #4A433D | Dividers |
| `hairlineSoft` | oklch(0.28 0.008 50) | #3D3730 | Subtle borders |
| `success` | oklch(0.70 0.13 150) | #5BAF78 | — |
| `warning` | oklch(0.78 0.14 75) | #E6A020 | — |
| `danger` | oklch(0.66 0.18 25) | #E05C4A | Destructive only |
| `info` | oklch(0.68 0.10 230) | #5090D0 | — |

In dark mode: `accentSoft` uses `softDark` variant from accent palette (not `soft`).
In dark mode: `accentDeep` = `accent` (base), not the lighter deep value.

### Color Distribution (60/30/10)

| Role | Allocation | Tokens |
|------|-----------|--------|
| Dominant (60%) | Scaffold, page bg | `bg`, `bgRaised` |
| Secondary (30%) | Cards, sheets, inputs, nav | `surface`, `surfaceAlt` |
| Accent (10%) | See reserved-for list | `accent`, `accentSoft`, `accentInk`, `accentDeep` |

**Accent reserved for — exclusive list:**
- Filled action buttons (primary CTA)
- FAB background
- Active bottom-nav item icon + indicator
- Selected chip background
- Progress indicators
- Toggle/switch active state
- Accent-soft: icon container fills, tag chips, badge backgrounds

**Accent is NOT used for:** card borders, dividers, passive list tiles, section headers, background fills.

---

## Spacing Scale

Standard scale unchanged from v1. Density tokens are **additive** on top of this scale.

| Token | Value | Usage |
|-------|-------|-------|
| `HoomiSpacing.xs` | 4dp | Icon-to-label gaps, inline chip padding |
| `HoomiSpacing.sm` | 8dp | Icon button margins |
| `HoomiSpacing.md` | 16dp | Default element spacing, list tile horizontal padding |
| `HoomiSpacing.lg` | 24dp | Section padding, dialog content padding |
| `HoomiSpacing.xl` | 32dp | Screen horizontal padding (expanded), large card gaps |
| `HoomiSpacing.xl2` | 48dp | Between major screen sections |
| `HoomiSpacing.xl3` | 64dp | Empty state vertical insets |

Border radius tokens (unchanged):

| Token | Value | Usage |
|-------|-------|-------|
| `radiusXs` | 4dp | Chips, tags |
| `radiusMd` | 8dp | Cards, snackbars |
| `radiusLg` | 12dp | Bottom sheets, dialogs |
| `radiusXl` | 16dp | Modal containers |
| `radiusFull` | 999dp | Avatars, FABs |

Exceptions: touch targets minimum 44dp height (Material 3 spec) — enforced at widget level, not spacing token.

---

## Density Tokens

`HoomiDensity` enum: `compact` / `comfortable` (default) / `cozy`.

Phase 33 extends the existing enum with exact values from tokens.jsx:

| Density | `rowPad` | `cardPad` | `gap` | `listH` | `fontShift` |
|---------|----------|-----------|-------|---------|-------------|
| compact | 10dp | 12dp | 10dp | 56dp | −1sp |
| comfortable | 14dp | 16dp | 14dp | 64dp | 0sp |
| cozy | 18dp | 20dp | 18dp | 72dp | +1sp |

**Design-spec exception — density rowPad/gap:** Values 10dp, 14dp, 18dp are sourced verbatim from `docs/design/project/tokens.jsx` (the authoritative design handoff). These intentional intermediate values were chosen by the designer to achieve a specific visual rhythm between density steps. They override the standard 4dp grid rule for density-specific row/gap measurements only. `cardPad` (12, 16, 20) and `listH` (56, 64, 72) are all multiples of 4.

**Contract rules:**
- `rowPad` = vertical padding on list tile rows (top + bottom symmetrical)
- `cardPad` = `EdgeInsets.all(cardPad)` on `HoomiCard` default padding
- `gap` = `SizedBox` height between list items, grid gap between cards
- `listH` = `ListTile` / custom row `constraints.minHeight`
- `fontShift` = additive offset in sp applied at `AppTheme.buildTheme()` time to body and label sizes only (not display/heading)

`HoomiDensityTokens` extension MUST expose: `rowPad`, `cardPad`, `gap`, `listH`, `fontShift` as named getters.

---

## Typography

Font: **Plus Jakarta Sans** (google_fonts). Loaded via `GoogleFonts.plusJakartaSansTextTheme()`.

### Base Type Scale (comfortable / fontShift = 0)

**Two weights only: w400 (regular) and w700 (emphasis). Four sizes: 28sp / 16sp / 13sp / 11sp.**

| Role | Semantic Field | Size | Weight | Line Height | Color token |
|------|---------------|------|--------|-------------|-------------|
| Display title | `displayTitle` | 28sp | w700 | 1.20 | `ink` |
| Section title | `titleLarge` (Material) | 16sp | w700 | 1.30 | `ink` |
| Value figure | `valueFigure` | 13sp | w700 | 1.25 | `ink` |
| Label | `labelStrong` | 13sp | w700 | 1.40 | `ink` |
| Body | `bodyLarge` (Material) | 16sp | w400 | 1.50 | `ink` |
| Body small | `bodySmall` (Material) | 13sp | w400 | 1.43 | `inkSoft` |
| Muted / placeholder | `mutedText` | 11sp | w400 | 1.40 | `inkMuted` |
| Small label (uppercase) | `labelSmall` (Material) | 11sp | w700 | 1.40 | `inkMuted` |

**fontShift application:** compact subtracts 1sp from body + label sizes only; cozy adds 1sp. Display title (28sp) is exempt from fontShift.

### Semantic Fields Added to HoomiTypography Extension

Four new named `TextStyle` fields on `HoomiTypography`:

| Field | Size | Weight | Color |
|-------|------|--------|-------|
| `displayTitle` | 28sp | w700 | `ink` (passed in) |
| `valueFigure` | 13sp + fontShift | w700 | `ink` |
| `labelStrong` | 13sp + fontShift | w700 | `ink` (distinguished from valueFigure by line-height 1.40 vs 1.25) |
| `mutedText` | 11sp | w400 | `inkMuted` (passed in) |

These fields are computed at `buildTheme()` time with the correct color token and fontShift value injected. They are read via `Theme.of(context).extension<HoomiTypography>()!.displayTitle`.

### Existing Material TextTheme Roles Updated

| Material Role | New Size | New Weight | Note |
|--------------|----------|------------|------|
| `displayLarge` / `displayMedium` | 28sp | w700 | was w600 |
| `titleLarge` | 16sp | w700 | was 20sp/w600 |
| `bodyLarge` | 16sp | w400 | unchanged |
| `bodyMedium` | 13sp | w400 | was 16sp |
| `bodySmall` | 13sp | w400 | unchanged |
| `labelSmall` | 11sp | w700 | was 14sp/w600 |

Note: `titleMedium` not overridden in Phase 33 — deferred to screen restyling phases (35-40) when widget-level usage is known.

---

## Shadow Tokens

`HoomiShadows` becomes mode-aware. Replace single static lists with 4 named variants:

| Variant | Mode | CSS equivalent | BoxShadow spec |
|---------|------|----------------|----------------|
| `lightSm` | light | `0 1px 2px rgba(40,30,20,.04)` | color `0x0A281E14`, blur 2, offset (0,1) |
| `lightMd` | light | `0 1px 2px rgba(40,30,20,.04), 0 12px 28px rgba(40,30,20,.06)` | two layers: `0x0A281E14` blur 2 (0,1) + `0x0F281E14` blur 28 (0,12) |
| `darkSm` | dark | `0 1px 1px rgba(0,0,0,.4)` | color `0x66000000`, blur 1, offset (0,1) |
| `darkMd` | dark | `0 1px 2px rgba(0,0,0,.4), 0 8px 24px rgba(0,0,0,.35)` | two layers: `0x66000000` blur 2 (0,1) + `0x59000000` blur 24 (0,8) |

Selection logic: `HoomiShadows.sm(Brightness b)` / `HoomiShadows.md(Brightness b)` — returns correct list based on brightness. Called from `AppTheme.buildTheme()`.

---

## Card Style Contract

`HoomiCardStyle` enum: `flat` / `outlined` / `elevated` (default: elevated).

| Style | Background token | Border | Shadow |
|-------|-----------------|--------|--------|
| `flat` | `colors.surfaceAlt` | none (`Border.all(color: transparent)`) | none |
| `outlined` | `colors.surface` | `Border.all(color: colors.hairline, width: 1)` | none |
| `elevated` | `colors.surface` | `Border.all(color: colors.hairlineSoft, width: 1)` | `HoomiShadows.md(brightness)` |

`HoomiCard` default padding: `EdgeInsets.all(density.cardPad)` — consumed from `AppearanceNotifier` via `Theme.of(context)` extension, not passed as parameter.

Border radius: `BorderRadius.circular(HoomiSpacing.radiusMd)` = 8dp. Unchanged.

---

## AppearanceNotifier Contract

New file: `lib/features/settings/data/appearance_notifier.dart`

```
AppearanceState {
  HoomiAccentPalette accentPalette  // default: terracotta
  HoomiDensity density              // default: comfortable
  HoomiCardStyle cardStyle          // default: elevated
  ThemeMode themeMode               // default: ThemeMode.system
}
```

SharedPreferences keys (must match Env constants — add to `lib/core/env.dart`):

| Field | Key string |
|-------|-----------|
| `accentPalette` | `"accent_palette"` |
| `density` | `"density"` |
| `cardStyle` | `"card_style"` |
| `themeMode` | `"theme_mode"` (existing `Env.themeModeKey`) |

Serialization: string round-trip, enum `.name` / `switch` parse. Falls back to default on unknown value (same pattern as `ThemeModeNotifier._parseThemeMode`).

`themeModeNotifierProvider` kept as:
```dart
final themeModeNotifierProvider = Provider<ThemeMode>(
  (ref) => ref.watch(appearanceNotifierProvider).themeMode,
);
```
This is a backward-compat forwarding alias — `app.dart` and any other callers continue to compile unchanged until they are migrated.

---

## AppTheme.buildTheme Contract

Replaces `AppTheme.lightTheme` / `AppTheme.darkTheme` static getters.

Signature:
```dart
static ThemeData buildTheme({
  required AppearanceState state,
  required Brightness brightness,
})
```

Responsibilities:
1. Call `oklchToColor(L, C, H)` for each token — utility static method in `hoomi_colors.dart`
2. Build `HoomiColors` instance with all 17 tokens populated for the given accent + brightness
3. Build `ColorScheme.fromSeed(seedColor: colors.accent, brightness: brightness)` then override: `primary`, `onPrimary`, `primaryContainer`, `secondary`, `surface`, `onSurface`, `error`, `errorContainer`, `outline`
4. Build `HoomiTypography` with fontShift and ink/inkMuted colors injected
5. Apply density tokens for `ListTileTheme` defaults (minVerticalPadding: `density.rowPad`)
6. Return `ThemeData(useMaterial3: true, colorScheme: ..., textTheme: ..., extensions: [colors, typography])`

---

## `app.dart` Wiring Contract

Replace:
```dart
final themeMode = ref.watch(themeModeNotifierProvider);
// ...
theme: AppTheme.lightTheme,
darkTheme: AppTheme.darkTheme,
themeMode: themeMode,
```

With:
```dart
final appearance = ref.watch(appearanceNotifierProvider);
// ...
theme: AppTheme.buildTheme(state: appearance, brightness: Brightness.light),
darkTheme: AppTheme.buildTheme(state: appearance, brightness: Brightness.dark),
themeMode: appearance.themeMode,
```

---

## OKLCH Conversion Utility

`oklchToColor(double L, double C, double H) → Color` — pure Dart, no dependencies.

Algorithm: OKLCH → OKLab → linear sRGB → gamma-compressed sRGB → `Color.fromARGB`.

Must be accurate to within ±2 on each 0-255 channel vs. reference CSS OKLCH computation. Implement as static method in `hoomi_colors.dart`.

---

## Copywriting Contract

Phase 33 is a pure token/infrastructure phase — no new user-facing screens. Copywriting is limited to error resilience in the notifier.

| Element | Copy |
|---------|------|
| Persistence error (silent) | No UI shown — log to debug console only; state falls back to default |
| Accent palette names (for Phase 34 UI) | Terracotta / Forest / Indigo / Graphite / Tan (exact casing) |
| Density labels (for Phase 34 UI) | Compact / Comfortable / Cozy (exact casing) |
| Card style labels (for Phase 34 UI) | Flat / Outlined / Elevated (exact casing) |

No empty state, no destructive actions, no CTAs in Phase 33.

---

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| Flutter pub.dev (existing) | google_fonts, flutter_riverpod, shared_preferences | not required — already in pubspec |
| Third-party | none | not applicable |

No new pub packages required. All implementation uses existing dependencies.

---

## Interaction Contract

Phase 33 is infrastructure — no new gesture or animation contracts. However:

- **Theme switch animation:** Flutter's built-in animated theme transition applies automatically when `AppearanceNotifier` state changes. No explicit `AnimatedTheme` wrapper needed — `MaterialApp` handles it.
- **Palette switch latency:** < 16ms target (single frame). All token computation is synchronous; no async in `buildTheme`.
- **Persistence:** `AppearanceNotifier.load()` called on provider initialization. App renders with defaults on first frame, updates on second frame when SharedPreferences resolves. Acceptable — no visible flash because defaults match the most common state.

---

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-18

---

## Pre-Population Sources

| Source | Decisions Used |
|--------|---------------|
| `33-CONTEXT.md` | 9 (all major architecture decisions) |
| `docs/design/project/tokens.jsx` | All OKLCH values, density specs, card style specs |
| `hoomi_colors.dart` | v1 field mapping, HoomiColors ThemeExtension pattern |
| `hoomi_typography.dart` | Existing TextTheme roles, weights, line heights to update |
| `hoomi_spacing.dart` | Base spacing scale (unchanged), existing HoomiDensity enum |
| `hoomi_shadows.dart` | Existing shadow values → mapped to lightSm/lightMd variants |
| `hoomi_card.dart` | v1 token references → v2 replacements specified |
| `theme_mode_notifier.dart` | Persistence pattern, serialization approach, backward-compat alias |
| `app.dart` | Exact wiring replacement specified |
| `app_theme.dart` | Static getters → buildTheme signature specified |
| User input | 0 — all decisions pre-populated from upstream artifacts |
