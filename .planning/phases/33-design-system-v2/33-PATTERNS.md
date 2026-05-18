# Phase 33: Design System v2 - Pattern Map

**Mapped:** 2026-05-18
**Files analyzed:** 10
**Analogs found:** 10 / 10

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/core/theme/hoomi_colors.dart` | model/config | transform | self (v1) | exact |
| `lib/core/theme/hoomi_shadows.dart` | config | transform | self (v1) | exact |
| `lib/core/theme/hoomi_typography.dart` | model/config | transform | self (v1) | exact |
| `lib/core/theme/hoomi_spacing.dart` | config | transform | self (v1) | exact |
| `lib/core/theme/app_theme.dart` | config | transform | self (v1) | exact |
| `lib/features/settings/data/appearance_notifier.dart` | service/store | event-driven | `lib/features/settings/data/theme_mode_notifier.dart` | exact |
| `lib/core/widgets/hoomi_card.dart` | component | request-response | self (v1) | exact |
| `lib/core/app.dart` | config/root | request-response | self (v1) | exact |
| `lib/core/env.dart` | config | — | self (v1) | exact |
| `lib/features/settings/ui/widgets/theme_selector_tile.dart` | component | event-driven | self (v1) | exact |

---

## Pattern Assignments

### `lib/core/theme/hoomi_colors.dart` (model/config, transform)

**Analog:** self — `lib/core/theme/hoomi_colors.dart` (v1, lines 1–197)

**Imports pattern** (lines 1):
```dart
import 'package:flutter/material.dart';
import 'dart:math' as math;  // ADD: required for oklchToColor math.cos/sin/pow
```

**ThemeExtension skeleton** (lines 5–29 — class declaration + constructor):
```dart
@immutable
class HoomiColors extends ThemeExtension<HoomiColors> {
  const HoomiColors({
    required this.primary,  // v1 field — REPLACE all fields with v2 names
    // ...
  });
```
Replace all constructor params and fields with v2 vocabulary:
`bg, bgRaised, surface, surfaceAlt, ink, inkSoft, inkMuted, hairline, hairlineSoft, accent, accentSoft, accentInk, accentDeep, success, warning, danger, info`

**Static instances** (lines 53–99 — `static const light/dark`):
```dart
// v1 (REMOVE):
static const light = HoomiColors(primary: Color(0xFFB86B45), ...);
static const dark  = HoomiColors(primary: Color(0xFFD9946F), ...);

// v2 REPLACEMENT:
// 1. Keep a lazy static fallback for deferred feature files:
static final HoomiColors light =
    HoomiColors.forAccent(HoomiAccentPalette.terracotta, Brightness.light);

// 2. Add factory method used by AppTheme.buildTheme():
static HoomiColors forAccent(HoomiAccentPalette accent, Brightness brightness) {
  // calls oklchToColor — NOT const
}
```

**copyWith pattern** (lines 102–148):
```dart
@override
HoomiColors copyWith({
  Color? bg,
  Color? bgRaised,
  // ... all v2 fields nullable
}) {
  return HoomiColors(
    bg: bg ?? this.bg,
    bgRaised: bgRaised ?? this.bgRaised,
    // ...
  );
}
```

**lerp pattern** (lines 151–196):
```dart
@override
HoomiColors lerp(HoomiColors? other, double t) {
  if (other is! HoomiColors) return this;
  return HoomiColors(
    bg: Color.lerp(bg, other.bg, t)!,
    bgRaised: Color.lerp(bgRaised, other.bgRaised, t)!,
    // ... all v2 fields
  );
}
```

**New: oklchToColor utility** (add after lerp, before closing brace):
```dart
// Place in hoomi_colors.dart — pure Dart, no package needed
static Color oklchToColor(double l, double c, double h) {
  final hRad = h * (math.pi / 180.0);
  final a = c * math.cos(hRad);
  final b = c * math.sin(hRad);

  final lr = l + 0.3963377774 * a + 0.2158037573 * b;
  final mr = l - 0.1055613458 * a - 0.0638541728 * b;
  final sr = l - 0.0894841775 * a - 1.2914855480 * b;

  final lx = lr * lr * lr;
  final mx = mr * mr * mr;
  final sx = sr * sr * sr;

  final red   =  4.0767416621 * lx - 3.3077115913 * mx + 0.2309699292 * sx;
  final green = -1.2684380046 * lx + 2.6097574011 * mx - 0.3413193965 * sx;
  final blue  = -0.0041960863 * lx - 0.7034186147 * mx + 1.7076147010 * sx;

  double gamma(double v) {
    final c = v.clamp(0.0, 1.0);
    return c <= 0.0031308
        ? 12.92 * c
        : 1.055 * math.pow(c, 1.0 / 2.4) - 0.055;
  }

  return Color.fromARGB(
    255,
    (gamma(red)   * 255).round().clamp(0, 255),
    (gamma(green) * 255).round().clamp(0, 255),
    (gamma(blue)  * 255).round().clamp(0, 255),
  );
}
```

**New: HoomiAccentPalette enum** (add at bottom of file, after HoomiColors class):
```dart
enum HoomiAccentPalette { terracotta, forest, indigo, graphite, tan }
```

**Critical: remove `const` from all HoomiColors constructors** — oklchToColor is not const-evaluable. Also remove `const` from `extensions: [...]` list in app_theme.dart.

---

### `lib/core/theme/hoomi_shadows.dart` (config, transform)

**Analog:** self — `lib/core/theme/hoomi_shadows.dart` (v1, lines 1–12)

**Current structure** (lines 1–12):
```dart
import 'package:flutter/material.dart';

abstract final class HoomiShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> md = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F281E14), blurRadius: 28, offset: Offset(0, 12)),
  ];
}
```

**v2 replacement** — keep `abstract final class HoomiShadows`, rename existing to `lightSm`/`lightMd`, add `darkSm`/`darkMd`, add selector methods:
```dart
abstract final class HoomiShadows {
  // Light mode shadows (current sm/md promoted to lightSm/lightMd)
  static const List<BoxShadow> lightSm = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> lightMd = [
    BoxShadow(color: Color(0x0A281E14), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0F281E14), blurRadius: 28, offset: Offset(0, 12)),
  ];

  // Dark mode — near-invisible (high alpha for dark backgrounds)
  static const List<BoxShadow> darkSm = [
    BoxShadow(color: Color(0x66000000), blurRadius: 1, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> darkMd = [
    BoxShadow(color: Color(0x66000000), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x59000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  // Mode-aware selectors — used by HoomiCard and AppTheme
  static List<BoxShadow> sm(Brightness b) =>
      b == Brightness.light ? lightSm : darkSm;
  static List<BoxShadow> md(Brightness b) =>
      b == Brightness.light ? lightMd : darkMd;
}
```

**Note:** `HoomiCard` line 41 currently references `HoomiShadows.md` (bare const). Must change to `HoomiShadows.md(Theme.of(context).brightness)`.

---

### `lib/core/theme/hoomi_typography.dart` (model/config, transform)

**Analog:** self — `lib/core/theme/hoomi_typography.dart` (v1, lines 1–123)

**Imports** (lines 1–3 — unchanged):
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
```

**ThemeExtension skeleton** (lines 8–11 — expand constructor):
```dart
// v1 (single field):
const HoomiTypography({required this.fontFamily});

// v2 (add 4 semantic TextStyle fields):
const HoomiTypography({
  required this.fontFamily,
  required this.displayTitle,   // 28sp w700, ink color
  required this.valueFigure,    // 13sp+fontShift w700, ink color
  required this.labelStrong,    // 13sp+fontShift w700, ink color, lh 1.40
  required this.mutedText,      // 11sp w400, inkMuted color
});

final String fontFamily;
final TextStyle displayTitle;
final TextStyle valueFigure;
final TextStyle labelStrong;
final TextStyle mutedText;
```

**buildTextTheme** (lines 16–111 — keep signature but add fontShift param):
```dart
// v1:
static TextTheme buildTextTheme({Brightness brightness = Brightness.light})

// v2:
static TextTheme buildTextTheme({
  required Brightness brightness,
  double fontShift = 0.0,
  Color? inkColor,
  Color? inkSoftColor,
})
// Apply fontShift to fontSize fields: e.g. fontSize: 16 + fontShift
// Use inkColor/inkSoftColor params instead of hardcoded hex values
```

**static const instances** (lines 113–114 — REMOVE):
```dart
// v1 (REMOVE — no longer valid, fields require runtime Color values):
static const light = HoomiTypography(fontFamily: _fontFamily);
static const dark  = HoomiTypography(fontFamily: _fontFamily);
```
These are created by `AppTheme.buildTheme()` with fully-resolved TextStyles.

**copyWith pattern** (lines 117–119 — expand):
```dart
@override
HoomiTypography copyWith({
  String? fontFamily,
  TextStyle? displayTitle,
  TextStyle? valueFigure,
  TextStyle? labelStrong,
  TextStyle? mutedText,
}) {
  return HoomiTypography(
    fontFamily: fontFamily ?? this.fontFamily,
    displayTitle: displayTitle ?? this.displayTitle,
    valueFigure: valueFigure ?? this.valueFigure,
    labelStrong: labelStrong ?? this.labelStrong,
    mutedText: mutedText ?? this.mutedText,
  );
}
```

**lerp pattern** (line 122 — expand for TextStyle interpolation):
```dart
@override
HoomiTypography lerp(HoomiTypography? other, double t) {
  if (other is! HoomiTypography) return this;
  return HoomiTypography(
    fontFamily: fontFamily,
    displayTitle: TextStyle.lerp(displayTitle, other.displayTitle, t)!,
    valueFigure: TextStyle.lerp(valueFigure, other.valueFigure, t)!,
    labelStrong: TextStyle.lerp(labelStrong, other.labelStrong, t)!,
    mutedText: TextStyle.lerp(mutedText, other.mutedText, t)!,
  );
}
```

---

### `lib/core/theme/hoomi_spacing.dart` (config, transform)

**Analog:** self — `lib/core/theme/hoomi_spacing.dart` (v1, lines 1–62)

**HoomiSpacing static consts** (lines 4–40 — unchanged, keep as-is).

**HoomiDensity enum** (line 42 — unchanged):
```dart
enum HoomiDensity { compact, comfortable, cozy }
```

**HoomiDensityTokens extension** (lines 44–62 — full rewrite of getters):
```dart
// v1 (WRONG values — uses HoomiSpacing.sm/md/lg = 8/16/24):
double get padding => switch (this) {
  HoomiDensity.compact => HoomiSpacing.sm,       // 8 — spec wants 10
  HoomiDensity.comfortable => HoomiSpacing.md,   // 16 — spec wants 14
  HoomiDensity.cozy => HoomiSpacing.lg,          // 24 — spec wants 18
};

// v2 (replace padding+gap with rowPad/cardPad/gap, add fontShift):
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

**Breaking change note:** `.padding` getter is removed. Only Phase 33 in-scope caller is `HoomiCard` — already migrated to `density.cardPad`. Feature files (Phases 35-40) will fail at compile time after Phase 33.

---

### `lib/core/theme/app_theme.dart` (config, transform)

**Analog:** self — `lib/core/theme/app_theme.dart` (v1, lines 1–58)

**Imports** (lines 1–4 — add spacing and notifier imports):
```dart
import 'package:flutter/material.dart';
import 'hoomi_colors.dart';
import 'hoomi_typography.dart';
import 'hoomi_spacing.dart';
import 'hoomi_shadows.dart';
// AppearanceState imported from features/settings/data/appearance_notifier.dart
import '../../features/settings/data/appearance_notifier.dart';
```

**Static getter pattern** (lines 11–57 — REPLACE with buildTheme):
```dart
// v1 (REMOVE):
static ThemeData get lightTheme { ... }
static ThemeData get darkTheme  { ... }

// v2:
static ThemeData buildTheme(AppearanceState state, Brightness brightness) {
  final colors = HoomiColors.forAccent(state.accentPalette, brightness);

  final colorScheme = ColorScheme.fromSeed(
    seedColor: colors.accent,
    brightness: brightness,
    primary: colors.accent,
    surface: colors.surface,
    onSurface: colors.ink,
    outline: colors.hairline,
    error: colors.danger,
  );

  final typography = HoomiTypography(
    fontFamily: 'Plus Jakarta Sans',
    displayTitle: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: colors.ink),
    valueFigure: TextStyle(
      fontSize: 13 + state.density.fontShift,
      fontWeight: FontWeight.w700,
      color: colors.ink,
    ),
    labelStrong: TextStyle(
      fontSize: 13 + state.density.fontShift,
      fontWeight: FontWeight.w700,
      color: colors.ink,
      height: 1.40,
    ),
    mutedText: TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: colors.inkMuted),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: HoomiTypography.buildTextTheme(
      brightness: brightness,
      fontShift: state.density.fontShift,
      inkColor: colors.ink,
      inkSoftColor: colors.inkSoft,
    ),
    extensions: [colors, typography],  // NOT const — runtime values
  );
}
```

**ColorScheme mapping** (lines 13–25 of v1 — copy field-mapping structure, update token names):
```dart
// v1 used: HoomiColors.light.primary, .onPrimary, .primaryContainer, .surface, etc.
// v2 uses: colors.accent (for primary), colors.surface, colors.ink (for onSurface),
//          colors.hairline (for outline), colors.danger (for error)
```

---

### `lib/features/settings/data/appearance_notifier.dart` (service/store, event-driven)

**Analog:** `lib/features/settings/data/theme_mode_notifier.dart` (lines 1–55) — exact pattern

**Imports pattern** (lines 1–6):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/theme/hoomi_colors.dart';   // HoomiAccentPalette
import '../../../core/theme/hoomi_spacing.dart';  // HoomiDensity
import '../../../core/widgets/hoomi_card.dart';   // HoomiCardStyle
```

**AppearanceState immutable value class** (new — no v1 equivalent):
```dart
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

  AppearanceState copyWith({
    HoomiAccentPalette? accentPalette,
    HoomiDensity? density,
    HoomiCardStyle? cardStyle,
    ThemeMode? themeMode,
  }) => AppearanceState(
    accentPalette: accentPalette ?? this.accentPalette,
    density: density ?? this.density,
    cardStyle: cardStyle ?? this.cardStyle,
    themeMode: themeMode ?? this.themeMode,
  );
}
```

**Notifier class** — copy ThemeModeNotifier (lines 22–55), expand for 4 fields:
```dart
class AppearanceNotifier extends StateNotifier<AppearanceState> {
  AppearanceNotifier(this._prefs) : super(const AppearanceState());

  final ServerPreferencesStore _prefs;

  // Copy load() pattern from ThemeModeNotifier lines 29-36:
  Future<void> load() async {
    try {
      final palette = await _prefs.getString(Env.accentPaletteKey);
      final density = await _prefs.getString(Env.densityKey);
      final cardStyle = await _prefs.getString(Env.cardStyleKey);
      final themeMode = await _prefs.getString(Env.themeModeKey);
      state = AppearanceState(
        accentPalette: _parsePalette(palette),
        density: _parseDensity(density),
        cardStyle: _parseCardStyle(cardStyle),
        themeMode: _parseThemeMode(themeMode),
      );
    } catch (_) {
      // Keep defaults on error — same pattern as ThemeModeNotifier line 35
    }
  }

  // One setter per field — copy setThemeMode pattern (lines 39-42):
  Future<void> setAccentPalette(HoomiAccentPalette p) async {
    await _prefs.setString(Env.accentPaletteKey, p.name);
    state = state.copyWith(accentPalette: p);
  }
  Future<void> setDensity(HoomiDensity d) async { ... }
  Future<void> setCardStyle(HoomiCardStyle s) async { ... }
  Future<void> setThemeMode(ThemeMode m) async { ... }

  // Parse helpers — copy _parseThemeMode pattern (lines 44-48):
  HoomiAccentPalette _parsePalette(String? v) =>
      HoomiAccentPalette.values.firstWhere(
        (e) => e.name == v,
        orElse: () => HoomiAccentPalette.terracotta,
      );
  // ... similar for _parseDensity, _parseCardStyle, _parseThemeMode
}
```

**Provider declarations** — copy from theme_mode_notifier.dart lines 9–18:
```dart
// appPreferencesStoreProvider re-exported or imported — same instance
final appearanceNotifierProvider =
    StateNotifierProvider<AppearanceNotifier, AppearanceState>((ref) {
  return AppearanceNotifier(ref.read(appPreferencesStoreProvider))..load();
});

// Forwarding alias — replaces ThemeModeNotifier's StateNotifierProvider:
// (Move this here; theme_mode_notifier.dart becomes a re-export or is deleted)
final themeModeNotifierProvider = Provider<ThemeMode>(
  (ref) => ref.watch(appearanceNotifierProvider).themeMode,
);
```

**Critical:** `appPreferencesStoreProvider` currently lives in `theme_mode_notifier.dart` (line 9). Either move it to `appearance_notifier.dart` or keep it in theme_mode_notifier.dart and import it. Prefer moving to appearance_notifier.dart since ThemeModeNotifier is being replaced.

---

### `lib/core/widgets/hoomi_card.dart` (component, request-response)

**Analog:** self — `lib/core/widgets/hoomi_card.dart` (v1, lines 1–60)

**Imports** (lines 1–4 — add riverpod and colors):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';  // ADD

import '../theme/hoomi_colors.dart';   // ADD — for HoomiColors v2 tokens
import '../theme/hoomi_shadows.dart';
import '../theme/hoomi_spacing.dart';
import '../../features/settings/data/appearance_notifier.dart';  // ADD
```

**Class declaration** (line 8 — change base class):
```dart
// v1:
class HoomiCard extends StatelessWidget {
// v2:
class HoomiCard extends ConsumerWidget {
```

**build signature** (line 23 — add WidgetRef):
```dart
// v1:
Widget build(BuildContext context) {
// v2:
Widget build(BuildContext context, WidgetRef ref) {
```

**Token consumption inside build** (lines 24–43 — replace colorScheme lookups):
```dart
// v1 (REPLACE):
final theme = Theme.of(context);
// theme.colorScheme.surfaceContainerLow → colors.surfaceAlt
// theme.colorScheme.surface             → colors.surface
// theme.colorScheme.outlineVariant      → colors.hairline
// HoomiShadows.md                       → HoomiShadows.md(brightness)

// v2:
final theme = Theme.of(context);
final colors = theme.extension<HoomiColors>()!;
final brightness = theme.brightness;
final appearance = ref.watch(appearanceNotifierProvider);
final defaultPadding = EdgeInsets.all(appearance.density.cardPad);

final decoration = switch (style) {
  HoomiCardStyle.flat => BoxDecoration(
    color: colors.surfaceAlt,       // was: theme.colorScheme.surfaceContainerLow
    borderRadius: radius,
  ),
  HoomiCardStyle.outlined => BoxDecoration(
    color: colors.surface,          // was: theme.colorScheme.surface
    border: Border.all(color: colors.hairline),  // was: colorScheme.outlineVariant
    borderRadius: radius,
  ),
  HoomiCardStyle.elevated => BoxDecoration(
    color: colors.surface,
    border: Border.all(color: colors.hairline),
    borderRadius: radius,
    boxShadow: HoomiShadows.md(brightness),  // was: HoomiShadows.md (bare const)
  ),
};

final content = Padding(
  padding: padding ?? defaultPadding,  // was: const EdgeInsets.all(HoomiSpacing.md)
  child: child,
);
```

**Note:** `HoomiCardStyle` enum stays in this file (line 6) — do not move it.

---

### `lib/core/app.dart` (config/root, request-response)

**Analog:** self — `lib/core/app.dart` (v1, lines 1–120)

**Import change** (line 13 — replace theme_mode_notifier import):
```dart
// v1:
import '../features/settings/data/theme_mode_notifier.dart';

// v2 (replace with):
import '../features/settings/data/appearance_notifier.dart';
```

**build() method** (lines 104–119 — 3 targeted changes):
```dart
// v1 line 106:
final themeMode = ref.watch(themeModeNotifierProvider);
// v2:
final appearance = ref.watch(appearanceNotifierProvider);

// v1 lines 111-112:
theme: AppTheme.lightTheme,
darkTheme: AppTheme.darkTheme,
themeMode: themeMode,
// v2:
theme: AppTheme.buildTheme(appearance, Brightness.light),
darkTheme: AppTheme.buildTheme(appearance, Brightness.dark),
themeMode: appearance.themeMode,
```

All other app.dart code (deep links, payments init, locale) is unchanged.

---

### `lib/core/env.dart` (config, —)

**Analog:** self — `lib/core/env.dart` (v1, lines 1–62)

**Existing key pattern** (lines 24–29 — copy exactly for new keys):
```dart
// v1 pattern to copy:
/// SharedPreferences key for the user's preferred theme mode.
/// Values: 'light', 'dark', 'system' (default when absent).
static const String themeModeKey = 'theme_mode';
```

**New keys to add** (after `themeModeKey` line 25):
```dart
/// SharedPreferences key for the user's accent palette preference.
/// Values: 'terracotta' (default), 'forest', 'indigo', 'graphite', 'tan'.
static const String accentPaletteKey = 'accent_palette';

/// SharedPreferences key for the user's UI density preference.
/// Values: 'compact', 'comfortable' (default), 'cozy'.
static const String densityKey = 'density';

/// SharedPreferences key for the user's card style preference.
/// Values: 'flat', 'outlined', 'elevated' (default).
static const String cardStyleKey = 'card_style';

// themeModeKey already exists at line 25 — no change needed
```

---

### `lib/features/settings/ui/widgets/theme_selector_tile.dart` (component, event-driven)

**Analog:** self — `lib/features/settings/ui/widgets/theme_selector_tile.dart` (v1, lines 1–45)

**Import change** (line 5 — replace):
```dart
// v1:
import '../../data/theme_mode_notifier.dart';

// v2:
import '../../data/appearance_notifier.dart';
```

**build() watch call** (line 16 — unchanged, forwarding alias handles it):
```dart
// Line 16 stays valid — themeModeNotifierProvider forwarding alias still returns ThemeMode:
final currentThemeMode = ref.watch(themeModeNotifierProvider);
```

**onSelectionChanged handler** (lines 37–40 — MUST change `.notifier` accessor):
```dart
// v1 (BREAKS — Provider<ThemeMode> has no .notifier):
ref.read(themeModeNotifierProvider.notifier).setThemeMode(selection.first);

// v2:
ref.read(appearanceNotifierProvider.notifier).setThemeMode(selection.first);
```

All other tile code (SegmentedButton structure, segments, ListTile) is unchanged.

---

## Shared Patterns

### ThemeExtension (copyWith + lerp)
**Source:** `lib/core/theme/hoomi_colors.dart` lines 102–196
**Apply to:** `hoomi_colors.dart`, `hoomi_typography.dart`

The ThemeExtension contract requires:
1. `copyWith()` — all fields nullable, returns new instance with `field ?? this.field`
2. `lerp()` — guard `if (other is! HoomiColors) return this;`, then lerp each field
3. `@immutable` annotation on the class
4. Class-level `const` constructor — but REMOVE `const` when fields are runtime-computed (HoomiColors v2, HoomiTypography v2)

### StateNotifier + SharedPreferences Persistence
**Source:** `lib/features/settings/data/theme_mode_notifier.dart` lines 22–55
**Apply to:** `appearance_notifier.dart`

Pattern:
```dart
class XNotifier extends StateNotifier<XState> {
  XNotifier(this._prefs) : super(const XState());
  final ServerPreferencesStore _prefs;

  Future<void> load() async {
    try {
      final stored = await _prefs.getString(Env.xKey);
      state = _parse(stored);
    } catch (_) { /* keep default */ }
  }

  Future<void> setX(X value) async {
    await _prefs.setString(Env.xKey, _serialize(value));
    state = value;
  }
}

final xNotifierProvider = StateNotifierProvider<XNotifier, XState>((ref) {
  return XNotifier(ref.read(appPreferencesStoreProvider))..load();
});
```

### Enum Serialization (switch-based)
**Source:** `lib/features/settings/data/theme_mode_notifier.dart` lines 44–54
**Apply to:** `appearance_notifier.dart` — all 4 enum fields

```dart
// Parse with fallback:
ThemeMode _parseThemeMode(String? value) => switch (value) {
  'light' => ThemeMode.light,
  'dark' => ThemeMode.dark,
  _ => ThemeMode.system,   // default on null/unknown
};

// Serialize — use enum.name for HoomiAccentPalette/HoomiDensity/HoomiCardStyle
// (Dart enums have .name getter — no manual string map needed)
```

### ConsumerWidget Pattern
**Source:** `lib/core/app.dart` lines 17–119 (ConsumerStatefulWidget) and `lib/features/settings/ui/widgets/theme_selector_tile.dart` lines 10–44 (ConsumerWidget)
**Apply to:** `hoomi_card.dart`

```dart
// Minimal ConsumerWidget:
class HoomiCard extends ConsumerWidget {
  const HoomiCard({super.key, ...});
  @override
  Widget build(BuildContext context, WidgetRef ref) { ... }
}
```

### SharedPreferences Key Convention
**Source:** `lib/core/env.dart` lines 20–41
**Apply to:** 3 new keys in `env.dart`

Convention: `static const String xKey = 'snake_case_key_name';` with doc comment stating valid values and default.

---

## No Analog Found

All files have direct analogs in the codebase. No files require falling back to RESEARCH.md patterns exclusively.

---

## Metadata

**Analog search scope:** `lib/core/theme/`, `lib/core/widgets/`, `lib/core/app.dart`, `lib/core/env.dart`, `lib/features/settings/data/`, `lib/features/settings/ui/widgets/`
**Files scanned:** 10 source files read directly
**Pattern extraction date:** 2026-05-18
