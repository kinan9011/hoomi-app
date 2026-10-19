# Wave 1 — Theme Engine & Appearance Model Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Replace the palette-based theme with the design's hue-driven OKLCH token recipe (`makeT`), add every new appearance axis, migrate old user settings, and restyle all Material components so the ~200 existing screens pick up the new look without code changes.

**Architecture:** `AppearanceState` gains the design axes; `HoomiColors` keeps its field names (60+ files read them) but is computed from the hue recipe; a new `HoomiGlass` `ThemeExtension` carries glass-only values (blur, cover, radius, tones, decorations). `AppTheme.buildTheme` sets component themes from those tokens.

**Tech Stack:** Flutter ThemeData/ThemeExtension, existing `HoomiColors.oklchToColor`, SharedPreferences via `appPreferencesStoreProvider`.

**Spec:** `hoomi-core.jsx:25-29` (presets), `:121-150` (`makeT` token recipe), `:178-261` (component looks), `hoomi-screens2.jsx:221-315` (Look & feel axes + ranges), `00-overview.md` D1.

## Global Constraints

See `00-overview.md`. Wave-specific:
- Token formulas are copied from `makeT` exactly (L, C, H, alpha). Light/dark chosen by resolved brightness; `ThemeMode.system` stays.
- Default appearance = Frost preset (`accentHue 340, blobs, blur 26, opacity 0.55, neutral, glass, radius 26, standard, floating`) + `ThemeMode.system` + density comfortable.

## Review Focus

1. Corrupt persisted values (e.g. `accent_hue = "abc"`, `glass_blur = "-5"`) → fall back to defaults/clamp, never crash at startup (an earlier bug crashed `int.parse` on a bad hex).
2. Migration runs once: user with old `accent_palette=forest`, `card_style=flat`, `bottom_bar_style=notched` ends with hue 160, solid, floating — and old keys removed so a later downgrade-upgrade doesn't re-migrate over new choices.
3. Text size Largest (×1.25) + density cozy (+1 font shift) on a 360 px phone: buttons and chips must not overflow (theme sets `minimumSize`, not fixed widths).
4. Accent hue 60 (amber) light mode: `accentInk` white on `oklch(0.56 0.18 60)` — record contrast; Wave 12 fixes if < 4.5.
5. Dark mode `glassTint: accent` must keep `ink` readable on cards (alpha 0.42 over blobs).

---

### Task 1.1: Hue token recipe + `HoomiGlass` extension

**Files:**
- Create: `lib/core/theme/glass_options.dart`
- Create: `lib/core/theme/hoomi_glass.dart`
- Modify: `lib/core/theme/hoomi_colors.dart` (add `forHue`, `hueOf`; keep `forAccent` only until Task 1.4 removes callers)
- Test: `test/core/theme/hoomi_glass_test.dart`

**Interfaces:**
- Produces (`glass_options.dart`):
```dart
enum HoomiBgStyle { blobs, gradient, plain }
enum HoomiCardStyle { glass, solid, outline }          // replaces flat/outlined/elevated
enum HoomiBarStyle { floating, docked }                 // replaces HoomiBottomBarStyle
enum HoomiGlassTint { neutral, accent }
enum HoomiTextSize { standard, large, xl }              // .scale => 1.0 / 1.12 / 1.25
enum HoomiPreset { frost, aurora, daylight }
```
- Produces (`hoomi_colors.dart`): `static HoomiColors forHue(double hue, Brightness b)`; `static double hueOf(Color c)` (sRGB → OKLab → OKLCH hue, degrees 0–360).
- Produces (`hoomi_glass.dart`):
```dart
class HoomiTone { const HoomiTone(this.fg, this.bg); final Color fg, bg; }
class HoomiGlass extends ThemeExtension<HoomiGlass> {
  factory HoomiGlass.resolve(AppearanceState s, Brightness b);
  final bool dark; final double hue, radius, blur, opacity, textScale;
  final HoomiCardStyle cardStyle; final HoomiBgStyle bgStyle; final HoomiBarStyle barStyle;
  final Color ink, inkSoft, inkMuted, hair, rim, field, accent, accentInk, accentSoft, accentText, accentDeep, scrim, glassBase;
  final List<BoxShadow> shadow;
  final HoomiTone ok, warn, danger, info;
  HoomiTone modTone(double hue);                // tone(hue, 0.13)
  BoxDecoration card({double? radius});         // T.card for cardStyle (no blur)
  BoxDecoration get bar;                        // glassOf(max(opacity,.72))
  BoxDecoration get sheet;                      // glassOf(max(opacity,.84))
  double get barBlur => math.max(blur, 20);
  double get sheetBlur => math.max(blur, 24);
}
extension HoomiGlassContext on BuildContext { HoomiGlass get glass; }
```
`HoomiColors.forHue` maps: `bg` = HBg base (`hoomi-core.jsx:159`), `surface` = solid card fill (`:131`), `surfaceAlt` = field colour opaque over bg, `ink/inkSoft/inkMuted` = `:136-138`, `hairline` = `hair`, `hairlineSoft` = hair at half alpha, `accent/accentSoft/accentInk` = `:142-144`, `accentDeep` = scan-button gradient end `oklch(d?0.6:0.46 0.18 h)` (`:366`), `success/warning/danger/info` = tone fg for 150/70/25/240 (`:147`).

- [ ] **Step 1: Write failing tests** in `test/core/theme/hoomi_glass_test.dart`:
  - `light accent equals oklch(0.56, 0.18, hue)` for hue 340 (compare via `HoomiColors.oklchToColor`).
  - `dark ink equals oklch(0.97, 0.005, hue)`.
  - `glass card fill alpha equals opacity` (opacity 0.55 → `card().color!.a ≈ 0.55`).
  - `bar uses at least 0.72 cover and 20 blur` (opacity 0.3, blur 10 → 0.72, 20).
  - `sheet uses at least 0.84 cover and 24 blur`.
  - `text size large scales 1.12`, `xl 1.25`.
  - `modTone light fg L is 0.47` and `dark bg alpha 0.6`.
  - `hueOf round-trips` for hues 25, 150, 290 within ±1°.
  - `solid card has hair border and no blur`; `outline card border width 1.5`.
- [ ] **Step 2:** `flutter test test/core/theme/hoomi_glass_test.dart` → FAIL (missing types).
- [ ] **Step 3:** Implement the three files per Interfaces. `glassOf(a, blur)` → `BoxDecoration(color: oklch(gb)/a, border: Border.all(rim), boxShadow: shadow, borderRadius: radius)`; `gb` per `:124`.
- [ ] **Step 4:** Re-run → PASS.

### Task 1.2: Appearance state, presets, migration

**Files:**
- Modify: `lib/core/theme/appearance_notifier.dart`
- Modify: `lib/core/env.dart` (new keys; `defaultBottomBarStyle` default value `floating`)
- Test: `test/core/theme/appearance_notifier_test.dart` (extend if exists)

**Interfaces:**
- Consumes: enums from Task 1.1.
- Produces:
```dart
class AppearanceState {
  final ThemeMode themeMode; final double accentHue; final String? customAccentHex;
  final HoomiBgStyle bgStyle; final HoomiCardStyle cardStyle; final double blur;   // 0..40
  final double opacity;                       // 0.15..0.95
  final HoomiGlassTint glassTint; final double radius;  // 6..32
  final HoomiTextSize textSize; final HoomiBarStyle barStyle; final HoomiDensity density;
  AppearanceState copyWith({...});
  AppearanceState withPreset(HoomiPreset p);   // values from hoomi-core.jsx:25-29; keeps themeMode? NO: preset sets light/dark explicitly
}
// AppearanceNotifier new methods (each persists one key; slider-driven ones take {bool persist = true}
// so Look & feel updates the theme live on drag and persists on drag end):
Future<void> setAccentHue(double h, {bool persist = true}); setBgStyle(HoomiBgStyle); setCardStyle(HoomiCardStyle);
setBlur(double, {bool persist = true}); setOpacity(double, {bool persist = true}); setGlassTint(HoomiGlassTint); setRadius(double, {bool persist = true});
setTextSize(HoomiTextSize); setBarStyle(HoomiBarStyle); applyPreset(HoomiPreset); resetToDefault();
// kept: setThemeMode, setDensity, setCustomAccentHex (also sets accentHue = HoomiColors.hueOf(hex))
// removed: setAccentPalette, setBottomBarStyle (replaced by setBarStyle)
```
- Env keys: `keyAccentHue='accent_hue'`, `keyBgStyle='bg_style'`, `keyGlassBlur='glass_blur'`, `keyGlassOpacity='glass_opacity'`, `keyGlassTint='glass_tint'`, `keyCornerRadius='corner_radius'`, `keyTextSize='text_size'`; reuse `keyBottomBarStyle` and `keyCardStyle` with new value names.

- [ ] **Step 1: Failing tests:**
  - `fresh install loads Frost defaults with system theme`.
  - `migrates palette forest to hue 160 and removes accent_palette key` (also terracotta 38, indigo 275, graphite 50, tan 65).
  - `migrates card_style elevated→glass, flat→solid, outlined→outline`.
  - `migrates bottom_bar_style notched→floating, liquidGlass→floating, flat→docked`.
  - `clamps corrupt values` (`glass_blur='-5'`→0, `glass_opacity='3'`→0.95, `corner_radius='abc'`→26, `accent_hue='400'`→40).
  - `applyPreset(aurora) sets dark, hue 290, blur 30, opacity 0.42, accent tint, radius 22`.
  - `setCustomAccentHex('#31835D') sets accentHue ≈ hueOf`.
- [ ] **Step 2:** run → FAIL. **Step 3:** implement (migration inside `load()` before reading new keys; hue normalised `((h % 360) + 360) % 360`). **Step 4:** run → PASS.

### Task 1.3: Typography + Material component themes

**Files:**
- Modify: `lib/core/theme/hoomi_typography.dart` (`buildTextTheme` gains `double scale`)
- Modify: `lib/core/theme/app_theme.dart`
- Test: `test/core/theme/app_theme_test.dart`

**Interfaces:**
- Produces: `AppTheme.buildTheme({required AppearanceState state, required Brightness brightness})` (signature unchanged) returning ThemeData with `extensions: [HoomiColors, HoomiTypography, HoomiGlass]`.
- Text scale (sizes × `textSize.scale`, + density `fontShift` on body/label only; weights from design):
  `displayLarge 30/800 (-0.6 ls)` BigTitle · `displayMedium 28/800 (-0.5)` hero/greeting · `headlineSmall 21/800` sheet title · `titleLarge 18/800 (-0.2)` SecTitle · `titleMedium 16/700` row title · `titleSmall 15.5/700` · `bodyLarge 16/500` · `bodyMedium 15/500` · `bodySmall 14/500 inkSoft` row sub · `labelLarge 15.5/700` button · `labelMedium 14/600` chip · `labelSmall 12.5/700` pill. Font family Plus Jakarta Sans (existing google_fonts).
- Component themes (values from `hoomi-core.jsx` lines in brackets):
  - `scaffoldBackgroundColor`: `colors.bg` (Wave 2 switches to transparent once `GlassBackground` exists).
  - `filledButtonTheme`: `StadiumBorder`, `minimumSize: Size(0, 50)`, padding h20, `labelLarge`, bg accent / fg accentInk [178-192].
  - `outlinedButtonTheme` = "glass" kind: bg `card().color`, side rim, fg ink. `textButtonTheme` = ghost: fg accentText, w700. `elevatedButtonTheme` = tonal: bg accentSoft, fg accentText, elevation 0.
  - `floatingActionButtonTheme`: accent/accentInk, `StadiumBorder`, extended height 54, elevation 0 + shadow handled by `HFab` (Wave 2).
  - `chipTheme`: `StadiumBorder`, height 40, padding h15, `labelMedium`, selected bg accent + label accentInk, unselected bg card fill + rim border, `showCheckmark: false` [204-211].
  - `segmentedButtonTheme`: track `field` + hair border pill, selected accent/accentInk, min height 42 [239-250].
  - `switchTheme`: track accent when on, `oklch(0.3 0.02 0 / .16)` off (dark `oklch(1 0 0/.18)`), thumb white, no outline [230-237].
  - `inputDecorationTheme`: filled `field`, border radius 26 with hair side, focused border accent 1.5, contentPadding h16 v16, prefixIconColor inkMuted, hint opacity .55 [252-261].
  - `bottomSheetTheme`: bg sheet colour (opaque fallback), top radius `radius + 8`, `showDragHandle: true`, handle 40×5 hair [400-410].
  - `dialogTheme`: sheet colour, radius `radius + 6`, title `headlineSmall` [388-398].
  - `appBarTheme`: transparent bg, `surfaceTintColor` transparent, elevation 0, `scrolledUnderElevation 0`, `centerTitle: true`, title 16/700 ink, icons ink [319-340].
  - `listTileTheme`: title `titleMedium`, subtitle `bodySmall`, minVerticalPadding density row pad, shape radius 12, icon color inkSoft [286-298].
  - `snackBarTheme`: floating, `StadiumBorder`, bg `d ? oklch(.95 .01 0) : oklch(.22 .02 0)`, content 14.5/700 [455-458].
  - `dividerTheme` hair/1; `progressIndicatorTheme` accent; `sliderTheme` accent; `badgeTheme` bg danger.fg; `tabBarTheme` indicator pill accentSoft + label accentText; `navigationRailTheme` (indicator accentSoft, selected accentText); `popupMenuTheme` sheet colour radius 16; `datePickerTheme`/`timePickerTheme` sheet colour, radius `radius+6`; `tooltipTheme` inverse colours radius 10; `cardTheme`: color card fill, elevation 0, shape radius `radius` + rim side (solid: hair; outline: 1.5 border).
- `colorScheme`: keep `fromSeed(accent)` + overrides, add `surfaceContainer*` = card fill tones so unthemed M3 widgets match.

- [ ] **Step 1: Failing widget tests** (pump `MaterialApp(theme: AppTheme.buildTheme(state: AppearanceState(), brightness: Brightness.light))`):
  - `FilledButton is a 50px stadium`.
  - `selected ChoiceChip uses accent`.
  - `AppBar is transparent and flat`.
  - `titleMedium is 16 * scale` for standard and xl.
  - `theme exposes HoomiGlass extension`.
  - `dark theme card fill alpha follows opacity`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS.

### Task 1.4: Compile the app against the new model

**Files:**
- Modify: every file using `HoomiAccentPalette`, `HoomiCardStyle.flat/outlined/elevated`, `HoomiBottomBarStyle`, `setAccentPalette`, `setBottomBarStyle`, `HoomiColors.forAccent` (find with `grep -rn` after `graphify query "appearance accent palette usage"`). Expected: `lib/core/widgets/hoomi_card.dart`, `lib/features/shell/widgets/hoomi_bottom_bar.dart`, `lib/features/settings/ui/appearance_screen.dart`, `lib/core/routing/adaptive_shell.dart`, tests.
- Modify: `lib/core/theme/hoomi_colors.dart` — delete `HoomiAccentPalette` usage except the migration map in `appearance_notifier.dart` (keep the enum private there as `_LegacyPalette` names only).

- [ ] **Step 1:** `flutter analyze` → list errors.
- [ ] **Step 2:** Mechanical mapping: `HoomiCard` style switch → glass/solid/outline; `HoomiBottomBar` → `floating` renders old liquid-glass variant, `docked` renders old flat variant (Wave 4 replaces the widget); old Appearance screen: palette row becomes the 7 design swatches calling `setAccentHue`, card-style and bar-style selectors use new enums (full redesign in Wave 11).
- [ ] **Step 3:** Fix tests that asserted old palette colours to assert via `HoomiColors.forHue`.
- [ ] **Step 4:** `flutter analyze` → baseline; `flutter test -j 2 test/core test/features/settings` → baseline.

### Task 1.5: Wave exit

- [ ] Run the Wave exit checklist in `00-overview.md`. Commit `feat(redesign): wave 1 — theme engine & appearance model`.

**Smoke script:** launch → app is pink-accented (hue 340) with rounder pill buttons/chips; Appearance screen: pick Green swatch → accent changes live; set text size Largest → text grows everywhere; switch Dark → readable; kill & relaunch → choices persisted. Install over a build where the old palette was Forest → opens green.
