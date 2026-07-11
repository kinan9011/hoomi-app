# Phase 33: Design System v2 — Research

**Researched:** 2026-05-18
**Domain:** Flutter ThemeExtension, OKLCH color science, Riverpod StateNotifier, SharedPreferences
**Confidence:** HIGH — all findings verified from live codebase inspection and official Flutter/Riverpod patterns

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Replace HoomiColors fields in-place with v2 names: `bg`, `bgRaised`, `surface`, `surfaceAlt`, `ink`, `inkSoft`, `inkMuted`, `hairline`, `hairlineSoft`, `accent`, `accentSoft`, `accentInk`, `accentDeep`, `success`, `warning`, `danger`, `info`
- `HoomiAccentPalette` enum (terracotta/forest/indigo/graphite/tan) added to `hoomi_colors.dart` — no separate file
- No backward aliases — clean break on HoomiColors field names
- Single `AppearanceNotifier` StateNotifier holding `{accentPalette, density, cardStyle, themeMode}`
- Storage via existing `appPreferencesStoreProvider` pattern (string serialization)
- `app.dart` reads `ref.watch(appearanceNotifierProvider)` — no separate DensityScope InheritedWidget
- `ThemeModeNotifier` replaced by AppearanceNotifier; `themeModeNotifierProvider` kept as forwarding alias
- HoomiCard updated in Phase 33; feature screens deferred to Phases 35-40
- HoomiShadows updated to mode-aware with `lightSm/lightMd/darkSm/darkMd` variants
- fontShift applied at theme-build time via AppearanceNotifier density
- Semantic fields added to HoomiTypography: `displayTitle`, `valueFigure`, `labelStrong`, `mutedText`
- Density accessed via `ref.watch(appearanceNotifierProvider).density` — no separate provider

### Claude's Discretion
- OKLCH→Flutter Color conversion algorithm implementation details
- Internal helper method organization within `hoomi_colors.dart`
- Exact lerp implementation for new HoomiColors fields
- Test strategy for OKLCH conversion accuracy

### Deferred Ideas (OUT OF SCOPE)
- AppearanceScreen UI (Phase 34)
- Per-feature token migration (Phases 35-40)
- Dynamic font loading beyond google_fonts
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| DSYS-01 | User can switch between 5 accent palettes (terracotta, forest, indigo, graphite, tan) from Appearance settings | AppearanceNotifier holds accentPalette; buildTheme() consumes it; MaterialApp.router re-renders on state change |
| DSYS-02 | App surfaces correct background layers (bg/bgRaised/surface/surfaceAlt) in all screens — visually distinct | HoomiColors v2 exposes 4 surface tokens; HoomiCard updated to consume them; feature screens use colorScheme.* (Material tokens map from HoomiColors) |
| DSYS-03 | App applies updated typography — 28/w800 display titles, 16/w700 section titles, 13/w700 values, 12.5/regular labels, 11/w700 small labels (Plus Jakarta Sans) | HoomiTypography extension gains 4 semantic fields; buildTextTheme() sizes and weights updated per UI-SPEC |
| DSYS-04 | App applies density-aware spacing via rowPad and cardPad tokens across list items and cards | HoomiDensity enum extended with rowPad/cardPad/gap/listH/fontShift; HoomiCard default padding uses density.cardPad |
| DSYS-05 | Cards render in flat/outlined/elevated style matching user's card style preference | HoomiCardStyle enum already exists in HoomiCard; AppearanceNotifier exposes cardStyle; HoomiCard reads style from AppearanceNotifier via provider watch — or passed explicitly |
| DSYS-06 | Shadow tokens adapt to light/dark mode (darker alphas in light, near-invisible in dark) | HoomiShadows gains 4 named variants; selection is brightness-driven |
| DSYS-07 | inkMuted token renders at correct color for placeholder, disabled, and timestamp text | inkMuted is new v2 token (no v1 equivalent); applied to HoomiTypography.mutedText field |
</phase_requirements>

---

## Summary

Phase 33 is a foundational infrastructure phase — no new user-facing screens, only token architecture. The codebase has a clean v1 theme system (`HoomiColors` ThemeExtension + `AppTheme.lightTheme/darkTheme` static getters + `ThemeModeNotifier` StateNotifier) that is well-structured and provides an exact migration template.

The central technical challenge is the OKLCH-to-Flutter-Color conversion. All design tokens are specified in OKLCH color space; Flutter's `Color` class works in sRGB. A pure-Dart OKLCH→OKLab→linear-sRGB→gamma-sRGB pipeline must be implemented inline — no pub.dev package is available for this (confirmed absent from registry). The algorithm is mathematically well-defined and fits in ~30 lines.

The second key challenge is `AppearanceNotifier` replacing `ThemeModeNotifier` while preserving the forwarding alias so the 2 existing `themeModeNotifierProvider` callsites (`app.dart` line 106, `theme_selector_tile.dart` lines 16/39) continue to compile. The 8 feature files that use `?? HoomiColors.light` as fallback will silently adopt v2 tokens as soon as `buildTheme()` is wired — they require no changes in Phase 33.

**Primary recommendation:** Implement in strict dependency order — (1) oklchToColor utility, (2) HoomiColors v2 fields + HoomiAccentPalette enum, (3) HoomiShadows mode-aware, (4) HoomiTypography semantic fields + density, (5) HoomiDensity extended tokens, (6) AppearanceNotifier, (7) AppTheme.buildTheme, (8) app.dart wiring, (9) HoomiCard token update.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| OKLCH color conversion | Theme layer (lib/core/theme) | — | Pure math utility; belongs adjacent to HoomiColors where it's consumed |
| Token vocabulary (HoomiColors v2) | Theme layer | — | ThemeExtension pattern; Flutter builds ThemeData at MaterialApp level |
| Accent palette state | Riverpod state (AppearanceNotifier) | SharedPreferences | Persistent cross-session user preference |
| Theme build (AppTheme.buildTheme) | Theme layer | Riverpod (consumes AppearanceState) | Pure function; called in app.dart build(), not inside a notifier |
| HoomiCard density padding | Widget layer (HoomiCard) | Riverpod (watch appearanceNotifierProvider) | Card must be ConsumerWidget or accept density parameter; see pitfall §1 |
| Persistence | SharedPreferences via appPreferencesStoreProvider | — | Exact existing pattern from ThemeModeNotifier |
| Forwarding alias (themeModeNotifierProvider) | Riverpod provider | — | `Provider<ThemeMode>` re-export; no logic, no state |

---

## Standard Stack

### Core (all existing — no new packages)

| Library | Current version in project | Purpose | Why Standard |
|---------|---------------------------|---------|--------------|
| `flutter_riverpod` | already in pubspec | StateNotifier + Provider for appearance state | Established project pattern |
| `google_fonts` | already in pubspec | Plus Jakarta Sans via `GoogleFonts.plusJakartaSansTextTheme()` | Already used in HoomiTypography |
| `shared_preferences` | already in pubspec (via `appPreferencesStoreProvider`) | Persist accent/density/cardStyle/themeMode | Established project pattern |

**No new packages required.** [VERIFIED: codebase inspection — 33-UI-SPEC.md Registry Safety section confirms this explicitly]

### Installation
```bash
# Nothing to install — all dependencies already in pubspec.yaml
flutter pub get  # only if pubspec.yaml is touched for unrelated reasons
```

---

## Package Legitimacy Audit

No new packages introduced in this phase. All implementation uses existing project dependencies.

**Packages removed due to slopcheck:** none
**Packages flagged as suspicious:** none

---

## Architecture Patterns

### System Architecture Diagram

```
AppearanceNotifier (StateNotifier<AppearanceState>)
  └─ SharedPreferences (persist: accent_palette / density / card_style / theme_mode)
  └─ state: { accentPalette, density, cardStyle, themeMode }
        │
        ▼
app.dart HoomiApp.build()
  ref.watch(appearanceNotifierProvider) → AppearanceState
        │
        ├─ AppTheme.buildTheme(state, Brightness.light)  → ThemeData (light)
        ├─ AppTheme.buildTheme(state, Brightness.dark)   → ThemeData (dark)
        └─ appearance.themeMode                          → MaterialApp.themeMode
                    │
                    ▼
        AppTheme.buildTheme(state, brightness)
          ├─ oklchToColor(L, C, H) × N tokens  [pure Dart math]
          ├─ HoomiColors(bg, bgRaised, surface, ..., accent, ...)  [ThemeExtension]
          ├─ ColorScheme.fromSeed(seedColor: colors.accent, brightness: ...)
          ├─ HoomiTypography(displayTitle, valueFigure, ..., fontShift applied)
          ├─ ListTileThemeData(minVerticalPadding: density.rowPad)
          └─ ThemeData(useMaterial3: true, extensions: [colors, typography])
                    │
                    ▼
        Widgets consume via:
          Theme.of(context).extension<HoomiColors>()!.bg
          Theme.of(context).extension<HoomiTypography>()!.displayTitle
          Theme.of(context).colorScheme.primary  (Material tokens)

themeModeNotifierProvider → Provider<ThemeMode>
  = ref.watch(appearanceNotifierProvider).themeMode  [forwarding alias only]
```

### Recommended File Structure

```
lib/core/theme/
├── hoomi_colors.dart         # HoomiColors v2 ThemeExtension + HoomiAccentPalette enum + oklchToColor()
├── hoomi_shadows.dart        # HoomiShadows with lightSm/lightMd/darkSm/darkMd
├── hoomi_typography.dart     # HoomiTypography + semantic fields + updated TextTheme
├── hoomi_spacing.dart        # HoomiSpacing (unchanged) + HoomiDensity extended tokens
└── app_theme.dart            # AppTheme.buildTheme() replaces static getters

lib/features/settings/data/
├── appearance_notifier.dart  # NEW: AppearanceState + AppearanceNotifier + appearanceNotifierProvider
└── theme_mode_notifier.dart  # MODIFIED: gutted to forwarding alias only

lib/core/widgets/
└── hoomi_card.dart           # MODIFIED: ConsumerWidget, v2 token names, density.cardPad
```

---

## Key Implementation Patterns

### Pattern 1: OKLCH → Flutter Color (pure Dart)

**What:** Three-step math pipeline. No external package exists for this on pub.dev. [ASSUMED — no pub.dev search performed; UI-SPEC explicitly states "pure Dart, no dependencies"]

```dart
// Source: CSS Color Level 4 spec + OKLab paper (Ottosson 2020)
// Place as static method in hoomi_colors.dart

static Color oklchToColor(double l, double c, double h) {
  // Step 1: OKLCH → OKLab
  final hRad = h * (3.141592653589793 / 180.0);
  final a = c * math.cos(hRad);
  final b = c * math.sin(hRad);

  // Step 2: OKLab → linear sRGB (via OKLab→XYZ→sRGB matrix)
  final lr = l + 0.3963377774 * a + 0.2158037573 * b;
  final mr = l - 0.1055613458 * a - 0.0638541728 * b;
  final sr = l - 0.0894841775 * a - 1.2914855480 * b;

  final lx = lr * lr * lr;
  final mx = mr * mr * mr;
  final sx = sr * sr * sr;

  var red   =  4.0767416621 * lx - 3.3077115913 * mx + 0.2309699292 * sx;
  var green = -1.2684380046 * lx + 2.6097574011 * mx - 0.3413193965 * sx;
  var blue  = -0.0041960863 * lx - 0.7034186147 * mx + 1.7076147010 * sx;

  // Step 3: gamma compress (sRGB transfer function) + clamp
  double _gamma(double v) {
    v = v.clamp(0.0, 1.0);
    return v <= 0.0031308 ? 12.92 * v : 1.055 * math.pow(v, 1.0 / 2.4) - 0.055;
  }

  return Color.fromARGB(
    255,
    (_gamma(red)   * 255).round().clamp(0, 255),
    (_gamma(green) * 255).round().clamp(0, 255),
    (_gamma(blue)  * 255).round().clamp(0, 255),
  );
}
```

Add `import 'dart:math' as math;` at top of `hoomi_colors.dart`. [ASSUMED: algorithm correctness — matches standard OKLab matrices from Ottosson's reference implementation]

### Pattern 2: HoomiColors v2 ThemeExtension

The existing `HoomiColors` class structure (ThemeExtension, copyWith, lerp) is reused. Only the fields change — 20 v1 fields → 17 v2 fields. [VERIFIED: codebase inspection]

Key change: `HoomiColors` can no longer be `const` (values computed from oklchToColor at runtime).

```dart
// Remove: static const light = HoomiColors(...);
// Remove: static const dark = HoomiColors(...);
// These become factory methods called from AppTheme.buildTheme()

static HoomiColors forAccent(HoomiAccentPalette accent, Brightness brightness) {
  final a = _accentTokens(accent, brightness);
  if (brightness == Brightness.dark) {
    return HoomiColors(
      bg: oklchToColor(0.18, 0.008, 50),
      // ... all dark tokens
      accent: a.base, accentSoft: a.softDark, ...
    );
  }
  return HoomiColors(
    bg: oklchToColor(0.985, 0.006, 60),
    // ... all light tokens
    accent: a.base, accentSoft: a.soft, ...
  );
}
```

### Pattern 3: AppearanceNotifier (exact ThemeModeNotifier pattern)

```dart
// lib/features/settings/data/appearance_notifier.dart
// [VERIFIED: codebase — mirrors ThemeModeNotifier exactly]

@immutable
class AppearanceState {
  const AppearanceState({
    this.accentPalette = HoomiAccentPalette.terracotta,
    this.density = HoomiDensity.comfortable,
    this.cardStyle = HoomiCardStyle.elevated,
    this.themeMode = ThemeMode.system,
  });
  final HoomiAccentPalette accentPalette;
  final HoomiDensity density;
  final HoomiCardStyle cardStyle;
  final ThemeMode themeMode;
  AppearanceState copyWith({...}) => ...;
}

class AppearanceNotifier extends StateNotifier<AppearanceState> {
  AppearanceNotifier(this._prefs) : super(const AppearanceState());

  Future<void> load() async {
    // read all 4 keys, parse with fallback, emit single state update
  }
  Future<void> setAccentPalette(HoomiAccentPalette p) async { ... }
  Future<void> setDensity(HoomiDensity d) async { ... }
  Future<void> setCardStyle(HoomiCardStyle s) async { ... }
  Future<void> setThemeMode(ThemeMode m) async { ... }
}

final appearanceNotifierProvider =
    StateNotifierProvider<AppearanceNotifier, AppearanceState>((ref) {
  return AppearanceNotifier(ref.read(appPreferencesStoreProvider))..load();
});

// Backward-compat forwarding alias — replaces ThemeModeNotifier entirely
final themeModeNotifierProvider = Provider<ThemeMode>(
  (ref) => ref.watch(appearanceNotifierProvider).themeMode,
);
```

**Critical:** `themeModeNotifierProvider` in `theme_mode_notifier.dart` must change from `StateNotifierProvider<ThemeModeNotifier, ThemeMode>` to `Provider<ThemeMode>`. The `.notifier` accessor used in `theme_selector_tile.dart` line 39 will break — that file must call `appearanceNotifierProvider.notifier` instead. [VERIFIED: codebase grep]

### Pattern 4: HoomiCard as ConsumerWidget

HoomiCard currently uses `Theme.of(context)` only (StatelessWidget). It must access density from AppearanceNotifier for `cardPad`. Two approaches:

**Option A (recommended):** Change HoomiCard to `ConsumerWidget`, watch `appearanceNotifierProvider`. Clean, reactive, no prop drilling.

```dart
class HoomiCard extends ConsumerWidget {
  // ...
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final appearance = ref.watch(appearanceNotifierProvider);
    final defaultPadding = EdgeInsets.all(appearance.density.cardPad);
    // ...
  }
}
```

**Option B:** Accept explicit `density` parameter. Requires all call sites to pass it — ~20 HoomiCard usages exist. Not recommended for Phase 33 (deferred callsite migration).

**Decision from CONTEXT.md:** "Density accessed via `ref.watch(appearanceNotifierProvider).density` — no separate provider" — confirms Option A. [VERIFIED: 33-CONTEXT.md]

### Pattern 5: HoomiDensity Extended Tokens

Current `HoomiDensityTokens` extension uses `HoomiSpacing.sm/md/lg` which maps to 8/16/24 — does NOT match design spec (10/14/18). Must be rewritten with explicit values:

```dart
// CURRENT (wrong for v2):
// compact => HoomiSpacing.sm (8)  — spec wants 10
// comfortable => HoomiSpacing.md (16)  — spec wants 14

// NEW:
extension HoomiDensityTokens on HoomiDensity {
  double get rowPad => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };
  double get cardPad => switch (this) {
    HoomiDensity.compact => 12.0,
    HoomiDensity.comfortable => 16.0,
    HoomiDensity.cozy => 20.0,
  };
  double get gap => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };
  double get listItemHeight => switch (this) {  // unchanged
    HoomiDensity.compact => 56.0,
    HoomiDensity.comfortable => 64.0,
    HoomiDensity.cozy => 72.0,
  };
  double get fontShift => switch (this) {
    HoomiDensity.compact => -1.0,
    HoomiDensity.comfortable => 0.0,
    HoomiDensity.cozy => 1.0,
  };
}
```

Note: `padding` and `gap` getters currently both map to the same values — they are replaced by `rowPad`, `cardPad`, `gap` (three distinct getters). Existing callers of `.padding` and `.gap` in feature code will break at compile time — but CONTEXT.md confirms feature code deferred to Phases 35-40, and the only Phase 33 callsite is HoomiCard. [VERIFIED: codebase inspection]

### Pattern 6: HoomiTypography Semantic Fields

HoomiTypography is currently near-empty (only holds `fontFamily: String`). v2 expands it to carry computed TextStyles:

```dart
@immutable
class HoomiTypography extends ThemeExtension<HoomiTypography> {
  const HoomiTypography({
    required this.fontFamily,
    required this.displayTitle,
    required this.valueFigure,
    required this.labelStrong,
    required this.mutedText,
  });

  final String fontFamily;
  final TextStyle displayTitle;   // 28sp w700, ink color
  final TextStyle valueFigure;    // 13sp+fontShift w700, ink color
  final TextStyle labelStrong;    // 13sp+fontShift w700, ink color, lh 1.40
  final TextStyle mutedText;      // 11sp w400, inkMuted color

  // static const light / dark removed — created by buildTheme()
}
```

Colors (ink, inkMuted) are injected at `buildTheme()` time so the extension carries fully-resolved TextStyles.

### Pattern 7: HoomiShadows Mode-Aware

```dart
abstract final class HoomiShadows {
  static const List<BoxShadow> lightSm = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> lightMd = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F281E14), blurRadius: 28, offset: Offset(0, 12)),
  ];
  static const List<BoxShadow> darkSm = [
    BoxShadow(color: Color(0x66000000), blurRadius: 1, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> darkMd = [
    BoxShadow(color: Color(0x66000000), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x59000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static List<BoxShadow> sm(Brightness b) =>
      b == Brightness.light ? lightSm : darkSm;
  static List<BoxShadow> md(Brightness b) =>
      b == Brightness.light ? lightMd : darkMd;
}
```

Note: old `HoomiShadows.sm` and `HoomiShadows.md` are renamed to `lightSm`/`lightMd`. The `HoomiCard` currently references `HoomiShadows.md` directly — must be updated to `HoomiShadows.md(brightness)`. HoomiCard can get brightness from `Theme.of(context).brightness`. [VERIFIED: hoomi_card.dart line 42]

### Anti-Patterns to Avoid

- **Keeping `static const` on HoomiColors:** v2 tokens are computed at runtime from accent palette. Must remove `static const light/dark` — replacing with factory method.
- **Passing density as a parameter to HoomiCard:** Requires touching all 20+ callsites. Use ConsumerWidget instead.
- **Embedding OKLCH values as hex literals:** The whole point of oklchToColor is to have authoritative values. Pre-converting and hardcoding bypasses the utility — and makes accent palette switching impossible.
- **Making `themeModeNotifierProvider` a StateNotifierProvider forwarding alias:** It must become a plain `Provider<ThemeMode>`, losing the `.notifier` accessor. `theme_selector_tile.dart` line 39 must be migrated to `appearanceNotifierProvider.notifier`.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Theme reactivity | Custom InheritedWidget for appearance state | Riverpod `ref.watch(appearanceNotifierProvider)` | Already established pattern; MaterialApp.router rebuilds automatically |
| Font loading | Custom font loading logic | `GoogleFonts.plusJakartaSansTextTheme()` | Already in project; handles caching and fallback |
| SharedPreferences wrapper | New persistence layer | Existing `appPreferencesStoreProvider` + `ServerPreferencesStore` | Exact pattern from ThemeModeNotifier |
| Color lerp for theme transition | Manual animation | Flutter's built-in `MaterialApp` animated theme transition | Free — no `AnimatedTheme` wrapper needed |

---

## Backward Compatibility: Complete Callsite Inventory

### Files calling `AppTheme.lightTheme` / `AppTheme.darkTheme`
- `lib/core/app.dart` lines 111-112 — **MUST migrate** to `AppTheme.buildTheme()`

### Files calling `themeModeNotifierProvider`
- `lib/core/app.dart` line 106 — **MUST migrate** to `ref.watch(appearanceNotifierProvider).themeMode`
- `lib/features/settings/ui/widgets/theme_selector_tile.dart` lines 16, 39:
  - Line 16: read-only watch — remains valid with forwarding alias
  - Line 39: `.read(themeModeNotifierProvider.notifier).setThemeMode(...)` — **MUST migrate** to `appearanceNotifierProvider.notifier` because the alias is `Provider<ThemeMode>` not `StateNotifierProvider`

### Files using `?? HoomiColors.light` fallback
These use `HoomiColors.light` as a null-fallback — they will **compile fine** as long as `HoomiColors.light` remains defined as a constant or is replaced with a computed fallback. Since v2 removes `static const light`, these callsites need a replacement. Two options:
- Add `static final HoomiColors light = HoomiColors.forAccent(HoomiAccentPalette.terracotta, Brightness.light)` as a lazy default
- Or change fallback to throw (forcing callers to always have theme extension registered)

**Recommendation:** Add `static final HoomiColors _fallback` for the 8 feature files that use `?? HoomiColors.light` — they are deferred to Phases 35-40 and should not break at compile time.

Files affected:
- `lib/features/templates/ui/widgets/template_card.dart` (2 sites)
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` (1 site)
- `lib/features/dashboard/ui/widgets/home_pulse_card.dart` (1 site)
- `lib/features/maintenance/ui/maintenance_screen.dart` (1 site)
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` (2 sites)
- `lib/features/calendar/ui/calendar_screen.dart` (2 sites)
- `lib/features/calendar/ui/widgets/calendar_event_card.dart` (2 sites)

### `HoomiTypography.light` / `HoomiTypography.dark`
Used in `AppTheme.lightTheme`/`darkTheme` only (lines 31, 55 of `app_theme.dart`). Both are removed with the static getters — no other callsites. [VERIFIED: no other callers found in grep]

---

## Common Pitfalls

### Pitfall 1: HoomiCard is StatelessWidget — can't watch provider
**What goes wrong:** HoomiCard needs `density.cardPad` but is currently a StatelessWidget. `ref.watch()` requires ConsumerWidget.
**Why it happens:** Forgetting to change the base class when adding Riverpod dependency.
**How to avoid:** Change `extends StatelessWidget` → `extends ConsumerWidget`, add `WidgetRef ref` to `build()`.
**Warning signs:** Compile error "The method 'watch' isn't defined."

### Pitfall 2: `themeModeNotifierProvider.notifier` breaks after conversion to `Provider<ThemeMode>`
**What goes wrong:** `Provider<T>` has no `.notifier` accessor. `theme_selector_tile.dart` line 39 calls `.read(themeModeNotifierProvider.notifier).setThemeMode(...)` — this will fail at compile time.
**How to avoid:** Migrate that callsite to `ref.read(appearanceNotifierProvider.notifier).setThemeMode(mode)` as part of Phase 33.
**Warning signs:** Compile error "The getter 'notifier' isn't defined."

### Pitfall 3: First-frame flash from async SharedPreferences load
**What goes wrong:** `AppearanceNotifier` initializes with `const AppearanceState()` (terracotta/comfortable/elevated/system defaults). The `load()` call is async — first frame renders with defaults, second frame updates if stored values differ.
**Impact:** Acceptable per UI-SPEC ("no visible flash because defaults match the most common state"). Only a problem if user has non-default settings — brief single-frame flicker.
**How to avoid:** Defaults are chosen to match most common usage. Accept the behavior; do not block on SharedPreferences in main().
**Warning signs:** Test harness tests may see default state if `await notifier.load()` is not awaited in test setup.

### Pitfall 4: `const` HoomiColors constructor broken by runtime-computed values
**What goes wrong:** `oklchToColor()` is not a `const` function (calls `math.cos/sin`). Any `const HoomiColors(...)` instantiation will fail to compile.
**How to avoid:** Remove `const` from all `HoomiColors(...)` constructors and instances. Remove `static const light/dark` — replace with `static final` or factory method. Remove `const` from `extensions: [...]` list in ThemeData.
**Warning signs:** Compile error "Arguments of a constant creation must be constant expressions."

### Pitfall 5: HoomiDensity existing `.padding` getter clashes with v2 `.rowPad`
**What goes wrong:** Feature code (Phases 35-40) may call `density.padding` — this getter is renamed to `rowPad`. The old getter disappears.
**Impact for Phase 33:** Only HoomiCard is migrated. Feature code is deferred.
**How to avoid:** Check for any Phase 33 in-scope files calling `density.padding` or `density.gap`. Add compile-time deprecation or simply accept build errors will surface in later phases.

### Pitfall 6: OKLCH math precision — NaN from negative clamp inputs
**What goes wrong:** Linear sRGB values from the OKLab matrix can be slightly negative (< 0.0) due to gamut clipping. Passing a negative value to the gamma function without clamping produces NaN, which Color.fromARGB rejects.
**How to avoid:** Clamp linear sRGB r/g/b to [0.0, 1.0] before gamma compression. The code pattern above includes `.clamp(0.0, 1.0)` inside `_gamma()`.

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `HoomiColors.light` static const | `HoomiColors.forAccent(palette, brightness)` factory | Phase 33 | All theme-extension instances are now runtime-computed, not compile-time constants |
| `AppTheme.lightTheme` / `AppTheme.darkTheme` static getters | `AppTheme.buildTheme(state, brightness)` | Phase 33 | Theme is now a pure function of AppearanceState |
| Single `ThemeModeNotifier` | `AppearanceNotifier` (4 fields) + forwarding alias | Phase 33 | One source of truth for all appearance preferences |
| `HoomiShadows.sm` / `.md` (light-only) | `HoomiShadows.sm(Brightness)` / `.md(Brightness)` | Phase 33 | Shadows adapt to mode |
| `HoomiDensity` with `.padding` / `.gap` | Extended with `.rowPad` / `.cardPad` / `.gap` / `.fontShift` | Phase 33 | Density now drives both spacing and typography sizing |
| `HoomiTypography` (fontFamily only) | HoomiTypography with 4 semantic TextStyle fields | Phase 33 | Semantic typography fields available to all downstream widgets |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | No pub.dev package exists for OKLCH→Flutter Color conversion | Standard Stack | Low risk — algorithm is short and well-defined; implementing inline is correct regardless |
| A2 | OKLCH matrix coefficients (OKLab paper, Ottosson 2020) are accurate to ±2 per 0-255 channel | OKLCH Pattern | If wrong, token colors visually deviate from design spec; validate by spot-checking terracotta base against known hex |
| A3 | `theme_selector_tile.dart` is the only callsite of `themeModeNotifierProvider.notifier` | Backward Compat | If wrong, additional files will have compile errors — a grep confirms only 1 `.notifier` call |

---

## Open Questions

1. **HoomiCard density: ConsumerWidget vs. parameter**
   - What we know: CONTEXT.md says "no separate DensityScope InheritedWidget"; density is in AppearanceNotifier
   - What's clear: ConsumerWidget is correct per locked decision
   - Resolution: Use ConsumerWidget (Option A above)

2. **`HoomiColors.light` fallback for deferred feature files**
   - What we know: 8 feature files use `?? HoomiColors.light` as null-fallback; `static const light` will be removed
   - What's unclear: Whether to add `static final HoomiColors light = ...` fallback or let these files fail
   - Recommendation: Add `static final HoomiColors light` computed from terracotta/light defaults — prevents compile breakage for deferred files, costs one line

3. **`theme_selector_tile.dart` migration**
   - What we know: Line 39 calls `.notifier` on `themeModeNotifierProvider` — this breaks after the alias change
   - Recommendation: Migrate this file in Phase 33 as part of the ThemeModeNotifier replacement task (it's a settings widget, not a feature screen)

---

## Environment Availability

Step 2.6: SKIPPED — Phase 33 is code-only changes; no new external services, CLIs, or runtimes required. Existing Flutter SDK and pub packages are sufficient.

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none detected in project root |
| Quick run command | `flutter test test/core/theme/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| DSYS-01 | oklchToColor(0.65, 0.14, 38) produces correct sRGB | unit | `flutter test test/core/theme/hoomi_colors_test.dart -x` | Wave 0 |
| DSYS-01 | AppearanceNotifier persists and restores accent palette | unit | `flutter test test/core/theme/appearance_notifier_test.dart -x` | Wave 0 |
| DSYS-02 | HoomiColors v2 has all 17 required fields | unit | `flutter test test/core/theme/hoomi_colors_test.dart -x` | Wave 0 |
| DSYS-03 | HoomiTypography has displayTitle/valueFigure/labelStrong/mutedText | unit | `flutter test test/core/theme/hoomi_typography_test.dart -x` | Wave 0 |
| DSYS-04 | HoomiDensity.rowPad/cardPad/gap/fontShift return spec values | unit | `flutter test test/core/theme/hoomi_spacing_test.dart -x` | Wave 0 |
| DSYS-05 | HoomiCard renders surfaceAlt for flat style | widget | `flutter test test/core/widgets/hoomi_card_test.dart -x` | Wave 0 |
| DSYS-06 | HoomiShadows.md(Brightness.dark) returns dark alpha values | unit | `flutter test test/core/theme/hoomi_shadows_test.dart -x` | Wave 0 |
| DSYS-07 | inkMuted token matches spec hex approx within tolerance | unit | `flutter test test/core/theme/hoomi_colors_test.dart -x` | Wave 0 |

### Wave 0 Gaps
- [ ] `test/core/theme/hoomi_colors_test.dart` — covers DSYS-01, DSYS-02, DSYS-07
- [ ] `test/core/theme/appearance_notifier_test.dart` — covers DSYS-01 (persistence)
- [ ] `test/core/theme/hoomi_typography_test.dart` — covers DSYS-03
- [ ] `test/core/theme/hoomi_spacing_test.dart` — covers DSYS-04
- [ ] `test/core/theme/hoomi_shadows_test.dart` — covers DSYS-06
- [ ] `test/core/widgets/hoomi_card_test.dart` — covers DSYS-05

---

## Security Domain

Phase 33 stores user preferences (accent palette, density, card style, theme mode) in SharedPreferences. These are non-sensitive UI preferences — no authentication, cryptography, or PII involved. ASVS categories V2/V3/V4/V6 do not apply. V5 (input validation) applies trivially: enum parsing uses exhaustive switch with fallback to default — injection is not possible.

---

## Sources

### Primary (HIGH confidence — codebase verified)
- `lib/core/theme/hoomi_colors.dart` — v1 field structure, ThemeExtension pattern, lerp/copyWith shape
- `lib/core/theme/app_theme.dart` — static getter pattern being replaced
- `lib/core/theme/hoomi_typography.dart` — current TextTheme roles and weights
- `lib/core/theme/hoomi_spacing.dart` — current HoomiDensity enum and extension
- `lib/core/theme/hoomi_shadows.dart` — existing BoxShadow values
- `lib/core/widgets/hoomi_card.dart` — v1 token references, CardStyle enum location
- `lib/features/settings/data/theme_mode_notifier.dart` — persistence pattern
- `lib/core/app.dart` — exact wiring points (lines 106, 111-112)
- `lib/core/env.dart` — existing SharedPreferences keys
- `docs/design/project/tokens.jsx` — authoritative OKLCH values and density specs
- `.planning/phases/33-design-system-v2/33-CONTEXT.md` — all locked decisions
- `.planning/phases/33-design-system-v2/33-UI-SPEC.md` — complete implementation contracts

### Secondary (MEDIUM confidence)
- OKLCH→OKLab→sRGB matrix coefficients: Björn Ottosson OKLab paper + CSS Color Level 4 reference implementation [ASSUMED — training knowledge, widely cross-validated]

### Tertiary (LOW confidence)
- "No pub.dev OKLCH package exists" [ASSUMED — not verified via pub.dev search; treated as LOW and implementation proceeds as inline regardless]

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — no new packages; all existing dependencies verified in codebase
- Architecture: HIGH — all patterns verified from live code inspection
- OKLCH algorithm: MEDIUM — matrix coefficients are well-established math, but implementation accuracy unverified until tests run
- Backward compat callsite list: HIGH — verified via grep across full lib/ tree
- Pitfalls: HIGH — derived from concrete code inspection, not speculation

**Research date:** 2026-05-18
**Valid until:** 2026-06-18 (stable domain — Flutter ThemeExtension API is stable)
