# Bottom Bar Style — User-Selectable (notched / flat / liquidGlass)

**Date:** 2026-07-31
**Status:** Approved
**Scope:** Compact mobile layout only (`LayoutBreakpoint.compact`). Medium and expanded breakpoints are unchanged.

## Problem

The current `_NotchedBottomBar` (`lib/core/routing/adaptive_shell.dart:527`) is hand-painted and ships as the only option. Users who want a cleaner look (no arch) or a more expressive look (translucent glass) cannot switch. The Fluxstore reference demonstrates a `liquidGlass` style that wraps the bar in a real `LiquidGlassLens` (`liquid_glass_easy`) and wraps the active tab in a per-item lens (`tabbar_custom.dart:168` and `:219`). Hoomi has no comparable toggle.

We want this style choice to:

1. Be settable at build time via `Env.defaultBottomBarStyle` (same pattern as `Env.defaultCardStyle`).
2. Be changeable at runtime through the existing Appearance settings, and persisted.
3. Reuse the existing `AppearanceState` / `AppearanceNotifier` plumbing — no new provider type.

## Goal

A user-toggleable bottom bar style that exposes three visual styles: `notched`, `flat`, `liquidGlass`. The selected style is persisted in `SharedPreferences`, seeded from `Env.defaultBottomBarStyle`, and exposed to the shell via `AppearanceState.bottomBarStyle`.

## Non-Goals

- Liquid glass for medium / desktop breakpoints (NavigationRail / Sidebar). Out of scope this change.
- Per-platform adaptive fallback (iOS 26 shader gating). Handled by the `liquid_glass_easy` package; we do not wrap it.
- Theming individual liquid-glass parameters (light direction, refraction distortion) per user. We use the package defaults.

## Architecture

Mirror the existing `HoomiCardStyle` chain exactly — one new enum, one new state field, one new segment.

```
Env.defaultBottomBarStyle                ← build-time seed
        ↓
SharedPreferences (Env.keyBottomBarStyle)
        ↓ loaded on boot by AppearanceNotifier.load()
AppearanceState.bottomBarStyle           ← reactive
        ↓
appearanceNotifierProvider
        ↓
SegmentedButton in AppearanceScreen
        + HoomiBottomBar in AdaptiveShell (compact breakpoint only)
```

## Components

### 1. Dependency

Add to `pubspec.yaml` dependencies:

```yaml
liquid_glass_easy: ^1.0.0   # latest stable at implementation time
```

Run `flutter pub get`. This package brings the `LiquidGlassLens`, `LiquidGlassStyle`, `LiquidGlassShape`, `LiquidGlassAppearance`, `LiquidGlassBlur`, `LiquidGlassRefraction`, `LiquidGlassLightMode`, `LiquidGlassClipQuality`, and border variants (`ClassicBorder`, `OpticalBorder`) that the reference uses.

### 2. `lib/core/env.dart`

Add (in the UI / theme defaults cluster, near `defaultCardStyle`):

```dart
/// Values: 'notched', 'flat', 'liquidGlass'
static const String defaultBottomBarStyle = 'notched';
```

Add (in SharedPreferences keys):

```dart
static const String keyBottomBarStyle = 'bottom_bar_style';
```

### 3. `lib/core/theme/hoomi_spacing.dart`

Add (next to `HoomiCardStyle`):

```dart
enum HoomiBottomBarStyle { notched, flat, liquidGlass }
```

### 4. `lib/core/theme/appearance_notifier.dart`

Extend `AppearanceState`:

```dart
final HoomiBottomBarStyle bottomBarStyle;
```

Default constructed value: parsed from `Env.defaultBottomBarStyle`.

`copyWith` accepts a `HoomiBottomBarStyle? bottomBarStyle`. Default value when omitted: the parsed env default.

`AppearanceNotifier`:

- `load()` reads `Env.keyBottomBarStyle`, parses via `_parseBottomBarStyle`.
- `setBottomBarStyle(s)` persists `s.name` via `_prefs.setString(Env.keyBottomBarStyle, s.name)` and updates state.
- `_parseBottomBarStyle(String?)` first tries `HoomiBottomBarStyle.values.firstWhere(... == v)`. If that fails, parses `Env.defaultBottomBarStyle` via the same mechanism. Final fallback: `HoomiBottomBarStyle.notched`.

### 5. New widget: `HoomiBottomBar`

**File:** `lib/features/shell/widgets/hoomi_bottom_bar.dart` *(new)*

`StatelessWidget` with the following API:

```dart
HoomiBottomBar({
  required int selectedIndex,
  required ValueChanged<int> onBranchSelected,
  required HoomiColors hoomiColors,
  required AppLocalizations l10n,
  required HoomiBottomBarStyle style,
})
```

Renders a bottom navigation bar of height `68 + MediaQuery.paddingOf(context).bottom`, equivalent in dimensions and FAB behavior to the current `_NotchedBottomBar`. Internally dispatches to one of three private renderers based on `style`.

The widget package-imports `package:liquid_glass_easy/liquid_glass_easy.dart` and conditionally uses it (only `liquidGlass` style touches those symbols).

The class also re-houses `_NotchedBarPainter` as a file-private class `HoomiBarPainter`, exposed only to the `notched` and `liquidGlass` style paths. `flat` does not paint the notch — it renders a flat-topped bar with the same destinations and FAB positions.

### 6. Styles

**`notched` (default)**
- Same as the current `_NotchedBottomBar`. Painted via `HoomiBarPainter` with the arch cutout; FAB circle centered above the arch.

**`flat`**
- No notch painter. The bar is rendered as a flat-topped `Container` filled with `hoomiColors.bgRaised`, height `68`, with the destinations laid out in a single `Row`.
- The center scanner button sits as a floating circle below the bar — visually similar in placement to `notched` but without the arch (handled by an overlay positioned above the bar). Implementation uses the same `Center` + `Positioned(top: -2)` pattern as today, but the bar itself has no curved cutout.
- Selected-tab visual cue is the same animated color on icon and label.

**`liquidGlass`**
- Renders the same painted notched shape as `notched` (so the arch and FAB scan button stay visually familiar), **wrapped** in a `LiquidGlassLens`. The FAB circle is the same widget used in `notched`, drawn over the lens.
- The active tab additionally receives an inner `LiquidGlassLens` mirroring the Fluxstore reference (`tabbar_custom.dart:219–274`): corner radius from the indicator config (largest of the four), horizontal/vertical padding from the indicator config, fill or border color driven by `paintingStyle`.
- Style defaults, until reviewed and tuned, are the Fluxstore defaults:
  ```dart
  LiquidGlassStyle(
    shape: LiquidGlassShape.continuousRoundedRectangle(
      cornerRadius: radius,
      clipQuality: LiquidGlassClipQuality.roundedRectangle,
      borderColor: null,
      borderType: const ClassicBorder(),
      borderWidth: 1.0,
      lightColor: const Color(0xB2FFFFFF),
      lightDirection: 0.0,
      lightIntensity: 1.0,
      lightMode: LiquidGlassLightMode.edge,
    ),
    appearance: LiquidGlassAppearance(
      color: Colors.transparent, // glass shows through
      blur: const LiquidGlassBlur(sigmaX: 4, sigmaY: 4),
      enableInnerRadiusTransparent: false,
      saturation: 1.0,
    ),
    refraction: const LiquidGlassRefraction(
      distortion: 0.25,
      chromaticAberration: 0.003,
      diagonalFlip: 0,
      distortionWidth: 30,
      magnification: 1,
      refractionMode: LiquidGlassRefractionMode.shapeRefraction,
      refractionType: null,
    ),
  )
  ```
  The bar uses the `ClassicBorder`; the per-item active-tab lens uses `OpticalBorder`. Border color follows the indicator's `paintingStyle` (fill → null border, stroke → `indicator.color`).

### 7. `lib/core/routing/adaptive_shell.dart`

Replace the `_NotchedBottomBar` instantiation at lines 161–166 with:

```dart
bottomNavigationBar: isOnPrimaryDestination
    ? HoomiBottomBar(
        selectedIndex: widget.navigationShell.currentIndex,
        onBranchSelected: _goToBranch,
        hoomiColors: hoomiColors,
        l10n: l10n,
        style: ref.watch(appearanceNotifierProvider).bottomBarStyle,
      )
    : null,
```

Delete the private `_NotchedBottomBar`, `_NotchedBarPainter`, `_buildTab`, and `_buildArchSpacer` methods from `adaptive_shell.dart` (lines 527–742). Their new home is `HoomiBottomBar`.

Add the import for `appearanceNotifierProvider` if not already present, and add the new import for `HoomiBottomBar`.

`adaptive_shell.dart` is already a `ConsumerState`/`ConsumerWidget` for `_NotchedBottomBar`'s callers? It is — `_AdaptiveShellState` already extends `ConsumerState<AdaptiveShell>`. The `ref.watch(...)` call inside the `LayoutBreakpoint.compact` branch compiles against the inherited `ref`. No signature changes needed.

### 8. `lib/features/settings/ui/appearance_screen.dart`

Add a new SettingsCard after the Density card:

```dart
sectionHeader(l10n.appearanceBottomBarStyle),
SettingsCard(children: [
  Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: SizedBox(
      width: double.infinity,
      child: SegmentedButton<HoomiBottomBarStyle>(
        segments: [
          ButtonSegment(value: HoomiBottomBarStyle.notched,
              label: Text(l10n.appearanceBottomBarNotched)),
          ButtonSegment(value: HoomiBottomBarStyle.flat,
              label: Text(l10n.appearanceBottomBarFlat)),
          ButtonSegment(value: HoomiBottomBarStyle.liquidGlass,
              label: Text(l10n.appearanceBottomBarLiquidGlass)),
        ],
        selected: {ref.watch(appearanceNotifierProvider).bottomBarStyle},
        onSelectionChanged: (s) => ref
            .read(appearanceNotifierProvider.notifier)
            .setBottomBarStyle(s.first),
      ),
    ),
  ),
]),
```

### 9. l10n

Add to `app_en.arb`:

```json
"appearanceBottomBarStyle": "Bottom Bar Style",
"appearanceBottomBarNotched": "Notched",
"appearanceBottomBarFlat": "Flat",
"appearanceBottomBarLiquidGlass": "Liquid Glass"
```

Add Arabic translations to `app_ar.arb`:

```json
"appearanceBottomBarStyle": "نمط الشريط السفلي",
"appearanceBottomBarNotched": "مُقطّب",
"appearanceBottomBarFlat": "مسطّح",
"appearanceBottomBarLiquidGlass": "زجاج سائل"
```

Mirror the four new keys into the four generated `app_localizations*.dart` files (`app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_de.dart`, `app_localizations_ar.dart`). Each gets a `String get` declaration; non-English locales fall back to English strings.

## Data Flow

1. App start → `AppearanceNotifier.load()` reads `Env.keyBottomBarStyle` from `SharedPreferences`.
2. Missing or invalid → falls back to parsed `Env.defaultBottomBarStyle` → final fallback `notched`.
3. `adaptive_shell.dart` reads `AppearanceState.bottomBarStyle` via `ref.watch(...)` and passes to `HoomiBottomBar`.
4. User picks in Settings → `setBottomBarStyle(...)` → persists + state update → shell rebuilds.

## Error Handling

- **Persisted value missing or unparseable** → parsed env default → `notched`. Same defensive shape as `_parseCardStyle`.
- **`liquid_glass_easy` import error** → caught at build time by `flutter pub get` / `flutter analyze`. No runtime fallback; the package must compile.
- **Shader unsupported on device** → `liquid_glass_easy` falls back to a blurred-translucent rendering; out of scope to override.

## Testing

- **Widget tests** for `HoomiBottomBar`:
  - `HoomiBottomBar(style: notched, selectedIndex: 0, ...)` → finds `CustomPaint` referencing `HoomiBarPainter`.
  - `HoomiBottomBar(style: flat, ...)` → finds the destinations row; the painter widget is not present.
  - `HoomiBottomBar(style: liquidGlass, selectedIndex: 0, ...)` → finds two `LiquidGlassLens` instances in the tree (bar wrap + active-tab wrap).
- **Unit test** for `AppearanceNotifier`:
  - `setBottomBarStyle(liquidGlass)` → state has `liquidGlass`, prefs has `Env.keyBottomBarStyle == 'liquidGlass'`.
  - After rebuild with that pref, `load()` returns `liquidGlass`.
  - Invalid persisted value falls back to parsed `Env.defaultBottomBarStyle`.
- **Smoke test** (existing pattern in this repo): one pumped Appearance screen, tap each segment, verify the active segment updates and the shell navigates without exceptions.

## Risks

- The hand-painted notched bar was tuned for `bgRaised`; wrapping the same painter in `LiquidGlassLens` may reveal edge artifacts at the arch. Mitigation: start with the Fluxstore defaults and gather visual review before tuning.
- `liquid_glass_easy` is a real dependency pulling Flutter shader support; some older devices may degrade gracefully but render blurs instead of glass. Acceptable per non-goals.
- Adding a third SettingsCard section may push the appearance screen height uncomfortably. Mitigation: nothing in this change; this is the same scrolling ListView pattern used by Card Style and Density.

## Out of Scope

- Animating between styles (e.g., morph from notched to liquidGlass). The swap is a hard rebuild.
- Persisting `liquidGlass` and per-user refraction parameter overrides.
- Tablet / desktop equivalents.
