import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/server_config_provider.dart';
import '../env.dart';
import '../logging/logs.dart';
import 'glass_options.dart';
import 'hoomi_colors.dart';
import 'hoomi_spacing.dart';

/// Dedicated app-preferences store, separate from the server-config store
/// to avoid tight coupling between server config and app preferences.
///
/// Moved here from theme_mode_notifier.dart — appearance_notifier.dart is
/// now the single source of truth for all appearance preferences.
final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  try {
    final prefs = ref.read(sharedPreferencesProvider);
    return SharedPreferencesServerStore(prefs);
  } catch (_) {
    return InMemoryServerStore();
  }
});

const HoomiBarStyle _defaultBarStyle = Env.defaultBottomBarStyle == 'docked'
    ? HoomiBarStyle.docked
    : HoomiBarStyle.floating;

/// Immutable value class holding all appearance preferences.
///
/// Defaults = Frost preset (`hoomi-core.jsx:26`) with [ThemeMode.system] and
/// comfortable density (redesign decision D1).
@immutable
class AppearanceState {
  const AppearanceState({
    this.themeMode = ThemeMode.system,
    this.accentHue = Env.defaultAccentHue,
    this.customAccentHex,
    this.bgStyle = HoomiBgStyle.blobs,
    this.cardStyle = HoomiCardStyle.glass,
    this.blur = 26,
    this.opacity = 0.55,
    this.glassTint = HoomiGlassTint.neutral,
    this.radius = 26,
    this.textSize = HoomiTextSize.standard,
    this.barStyle = _defaultBarStyle,
    this.density = HoomiDensity.comfortable,
  });

  final ThemeMode themeMode;

  /// Accent hue in degrees, 0–359.
  final double accentHue;

  /// User-selected opaque `#RRGGBB` accent override. When valid it is used
  /// as the exact accent colour and its hue drives every other token.
  final String? customAccentHex;

  final HoomiBgStyle bgStyle;
  final HoomiCardStyle cardStyle;

  /// Backdrop blur in logical px, 0–40.
  final double blur;

  /// Glass card cover (fill alpha), 0.15–0.95.
  final double opacity;
  final HoomiGlassTint glassTint;

  /// Corner radius in logical px, 6–32.
  final double radius;
  final HoomiTextSize textSize;
  final HoomiBarStyle barStyle;
  final HoomiDensity density;

  static const blurRange = (min: 0.0, max: 40.0);
  static const opacityRange = (min: 0.15, max: 0.95);
  static const radiusRange = (min: 6.0, max: 32.0);

  /// True only for a well-formed `#RRGGBB` value. A corrupt persisted value
  /// (e.g. `#`, `#ZZZ`) used to pass a bare `startsWith('#')` check and then
  /// crash `int.parse` inside the theme builder on every app start.
  bool get hasCustomAccent =>
      customAccentHex != null && _hexPattern.hasMatch(customAccentHex!);

  static final RegExp _hexPattern = RegExp(r'^#[0-9A-Fa-f]{6}$');

  /// The custom accent as a colour, or null when unset / malformed.
  Color? get customAccent => hasCustomAccent
      ? Color(int.parse(customAccentHex!.substring(1), radix: 16) | 0xFF000000)
      : null;

  /// Hue that drives the tokens: the custom colour's hue when one is set.
  double get effectiveHue {
    final custom = customAccent;
    return custom == null ? accentHue : HoomiColors.hueOf(custom);
  }

  /// Preset values (`HPRESETS`, `hoomi-core.jsx:25-29`). Presets pick light
  /// or dark explicitly.
  static const Map<HoomiPreset, AppearanceState> presets = {
    HoomiPreset.frost: AppearanceState(
      themeMode: ThemeMode.light,
      barStyle: HoomiBarStyle.floating,
    ),
    HoomiPreset.aurora: AppearanceState(
      themeMode: ThemeMode.dark,
      accentHue: 290,
      blur: 30,
      opacity: 0.42,
      glassTint: HoomiGlassTint.accent,
      radius: 22,
      barStyle: HoomiBarStyle.floating,
    ),
    HoomiPreset.daylight: AppearanceState(
      themeMode: ThemeMode.light,
      accentHue: 185,
      bgStyle: HoomiBgStyle.gradient,
      blur: 14,
      opacity: 0.78,
      glassTint: HoomiGlassTint.accent,
      radius: 18,
      textSize: HoomiTextSize.large,
      barStyle: HoomiBarStyle.docked,
    ),
  };

  /// Applies preset [p]; keeps only [density] (not a design axis).
  AppearanceState withPreset(HoomiPreset p) =>
      presets[p]!.copyWith(density: density);

  AppearanceState copyWith({
    ThemeMode? themeMode,
    double? accentHue,
    String? customAccentHex,
    bool clearCustomAccentHex = false,
    HoomiBgStyle? bgStyle,
    HoomiCardStyle? cardStyle,
    double? blur,
    double? opacity,
    HoomiGlassTint? glassTint,
    double? radius,
    HoomiTextSize? textSize,
    HoomiBarStyle? barStyle,
    HoomiDensity? density,
  }) => AppearanceState(
    themeMode: themeMode ?? this.themeMode,
    accentHue: accentHue ?? this.accentHue,
    customAccentHex: clearCustomAccentHex
        ? null
        : (customAccentHex ?? this.customAccentHex),
    bgStyle: bgStyle ?? this.bgStyle,
    cardStyle: cardStyle ?? this.cardStyle,
    blur: blur ?? this.blur,
    opacity: opacity ?? this.opacity,
    glassTint: glassTint ?? this.glassTint,
    radius: radius ?? this.radius,
    textSize: textSize ?? this.textSize,
    barStyle: barStyle ?? this.barStyle,
    density: density ?? this.density,
  );
}

/// Pre-redesign palette names → accent hue (decision D1).
const Map<String, double> _legacyPaletteHues = {
  'terracotta': 38,
  'forest': 160,
  'indigo': 275,
  'graphite': 50,
  'tan': 65,
};

/// Pre-redesign `card_style` / `bottom_bar_style` values → new names.
const Map<String, String> _legacyCardStyles = {
  'elevated': 'glass',
  'flat': 'solid',
  'outlined': 'outline',
};
const Map<String, String> _legacyBarStyles = {
  'notched': 'floating',
  'liquidGlass': 'floating',
  'flat': 'docked',
};

/// StateNotifier that persists and loads all appearance preferences.
/// Default state is [AppearanceState()] which falls back to safe defaults.
class AppearanceNotifier extends StateNotifier<AppearanceState> {
  AppearanceNotifier(this._prefs) : super(const AppearanceState());

  final ServerPreferencesStore _prefs;

  /// Reads all persisted appearance preferences, migrating pre-redesign
  /// values once. Missing or corrupt values keep defaults (T-33-03); numbers
  /// are clamped to their design ranges.
  Future<void> load() async {
    try {
      final palette = await _prefs.getString(Env.keyAccentPalette);
      final hueRaw = await _prefs.getString(Env.keyAccentHue);
      final customHex = _normalizeHex(
        await _prefs.getString(Env.keyCustomAccentHex),
      );
      final cardRaw = await _prefs.getString(Env.keyCardStyle);
      final barRaw = await _prefs.getString(Env.keyBottomBarStyle);
      final themeMode = await _prefs.getString(Env.keyThemeMode);
      final density = await _prefs.getString(Env.keyDensity);
      final bgStyle = await _prefs.getString(Env.keyBgStyle);
      final blur = await _prefs.getString(Env.keyGlassBlur);
      final opacity = await _prefs.getString(Env.keyGlassOpacity);
      final tint = await _prefs.getString(Env.keyGlassTint);
      final radius = await _prefs.getString(Env.keyCornerRadius);
      final textSize = await _prefs.getString(Env.keyTextSize);
      if (_userChanged || !mounted) return;

      // Migration (D1): an explicit accent_hue always wins over the old
      // palette; a custom hex without a hue contributes its own hue.
      var hue = _parseNum(hueRaw);
      final migrateHue = hue == null && (palette != null || customHex != null);
      if (migrateHue) {
        hue = customHex != null
            ? HoomiColors.hueOf(_hexColor(customHex))
            : _legacyPaletteHues[palette];
      }
      final cardName = _legacyCardStyles[cardRaw] ?? cardRaw;
      final barName = _legacyBarStyles[barRaw] ?? barRaw;

      const d = AppearanceState();
      state = AppearanceState(
        themeMode: _parseThemeMode(themeMode),
        accentHue: hue == null ? d.accentHue : normalizeHue(hue),
        customAccentHex: customHex,
        bgStyle: _byName(HoomiBgStyle.values, bgStyle, d.bgStyle),
        cardStyle: _byName(HoomiCardStyle.values, cardName, d.cardStyle),
        blur: _clamped(blur, AppearanceState.blurRange, d.blur),
        opacity: _clamped(opacity, AppearanceState.opacityRange, d.opacity),
        glassTint: _byName(HoomiGlassTint.values, tint, d.glassTint),
        radius: _clamped(radius, AppearanceState.radiusRange, d.radius),
        textSize: _byName(HoomiTextSize.values, textSize, d.textSize),
        barStyle: _byName(HoomiBarStyle.values, barName, d.barStyle),
        density: _byName(HoomiDensity.values, density, d.density),
      );

      // Persist the migration and drop the legacy key so a later
      // downgrade/upgrade cannot re-migrate over newer choices.
      if (migrateHue && hue != null) {
        await _prefs.setString(Env.keyAccentHue, '${state.accentHue}');
      }
      if (palette != null) await _prefs.remove(Env.keyAccentPalette);
      if (cardName != cardRaw) {
        await _prefs.setString(Env.keyCardStyle, state.cardStyle.name);
      }
      if (barName != barRaw) {
        await _prefs.setString(Env.keyBottomBarStyle, state.barStyle.name);
      }
    } catch (e) {
      printLog('[AppearanceNotifier] load: $e');
    }
  }

  /// Set once any setter runs, so a slow [load] that resolves afterwards
  /// cannot clobber the user's fresh choice with the stale stored value.
  bool _userChanged = false;

  /// Applies [next] immediately, then persists. A storage failure is logged,
  /// not thrown: the choice still applies for this session, and callers
  /// (settings toggles) don't get an unhandled async error.
  Future<void> _update(
    AppearanceState next,
    Future<void> Function() persist,
  ) async {
    _userChanged = true;
    state = next;
    try {
      await persist();
    } catch (e, st) {
      printError(e, st, '[AppearanceNotifier] persist failed');
    }
  }

  /// Like [_update] for a single key; [persist] false only applies the value
  /// (slider drag), the caller persists on drag end.
  Future<void> _set(
    AppearanceState next,
    String key,
    String value, {
    bool persist = true,
  }) => _update(next, () async {
    if (persist) await _prefs.setString(key, value);
  });

  /// Picks an accent hue. Leaves custom-colour mode (the hex is cleared).
  Future<void> setAccentHue(double h, {bool persist = true}) {
    final hue = normalizeHue(h);
    return _update(
      state.copyWith(accentHue: hue, clearCustomAccentHex: true),
      () async {
        if (!persist) return;
        await _prefs.setString(Env.keyAccentHue, '$hue');
        await _prefs.remove(Env.keyCustomAccentHex);
      },
    );
  }

  /// Persists the custom accent color and updates state immediately. The
  /// accent hue follows the colour so the rest of the palette matches it;
  /// null / malformed input clears the override.
  Future<void> setCustomAccentHex(String? hex) {
    final normalized = _normalizeHex(hex);
    if (normalized == null) {
      return _update(
        state.copyWith(clearCustomAccentHex: true),
        () => _prefs.remove(Env.keyCustomAccentHex),
      );
    }
    final hue = normalizeHue(HoomiColors.hueOf(_hexColor(normalized)));
    return _update(
      state.copyWith(customAccentHex: normalized, accentHue: hue),
      () async {
        await _prefs.setString(Env.keyCustomAccentHex, normalized);
        await _prefs.setString(Env.keyAccentHue, '$hue');
      },
    );
  }

  Future<void> setBgStyle(HoomiBgStyle v) =>
      _set(state.copyWith(bgStyle: v), Env.keyBgStyle, v.name);

  Future<void> setCardStyle(HoomiCardStyle v) =>
      _set(state.copyWith(cardStyle: v), Env.keyCardStyle, v.name);

  Future<void> setBlur(double v, {bool persist = true}) {
    final b = _clamp(v, AppearanceState.blurRange);
    return _set(
      state.copyWith(blur: b),
      Env.keyGlassBlur,
      '$b',
      persist: persist,
    );
  }

  Future<void> setOpacity(double v, {bool persist = true}) {
    final o = _clamp(v, AppearanceState.opacityRange);
    return _set(
      state.copyWith(opacity: o),
      Env.keyGlassOpacity,
      '$o',
      persist: persist,
    );
  }

  Future<void> setGlassTint(HoomiGlassTint v) =>
      _set(state.copyWith(glassTint: v), Env.keyGlassTint, v.name);

  Future<void> setRadius(double v, {bool persist = true}) {
    final r = _clamp(v, AppearanceState.radiusRange);
    return _set(
      state.copyWith(radius: r),
      Env.keyCornerRadius,
      '$r',
      persist: persist,
    );
  }

  Future<void> setTextSize(HoomiTextSize v) =>
      _set(state.copyWith(textSize: v), Env.keyTextSize, v.name);

  Future<void> setBarStyle(HoomiBarStyle v) =>
      _set(state.copyWith(barStyle: v), Env.keyBottomBarStyle, v.name);

  /// Persists the density selection and updates state immediately.
  Future<void> setDensity(HoomiDensity d) =>
      _set(state.copyWith(density: d), Env.keyDensity, d.name);

  /// Persists the theme mode selection and updates state immediately.
  Future<void> setThemeMode(ThemeMode m) => _set(
    state.copyWith(themeMode: m),
    Env.keyThemeMode,
    _serializeThemeMode(m),
  );

  /// Applies a design preset (sets light/dark too) and persists every axis.
  Future<void> applyPreset(HoomiPreset p) => _replaceAll(state.withPreset(p));

  /// Back to the default look: Frost + system theme + comfortable density.
  Future<void> resetToDefault() => _replaceAll(const AppearanceState());

  Future<void> _replaceAll(AppearanceState next) => _update(next, () async {
    final s = next;
    await _prefs.setString(Env.keyThemeMode, _serializeThemeMode(s.themeMode));
    await _prefs.setString(Env.keyAccentHue, '${s.accentHue}');
    await _prefs.remove(Env.keyCustomAccentHex);
    await _prefs.setString(Env.keyBgStyle, s.bgStyle.name);
    await _prefs.setString(Env.keyCardStyle, s.cardStyle.name);
    await _prefs.setString(Env.keyGlassBlur, '${s.blur}');
    await _prefs.setString(Env.keyGlassOpacity, '${s.opacity}');
    await _prefs.setString(Env.keyGlassTint, s.glassTint.name);
    await _prefs.setString(Env.keyCornerRadius, '${s.radius}');
    await _prefs.setString(Env.keyTextSize, s.textSize.name);
    await _prefs.setString(Env.keyBottomBarStyle, s.barStyle.name);
    await _prefs.setString(Env.keyDensity, s.density.name);
  });

  /// Wraps any hue into 0 ≤ h < 360.
  static double normalizeHue(double h) => ((h % 360) + 360) % 360;

  static Color _hexColor(String hex) =>
      Color(int.parse(hex.substring(1), radix: 16) | 0xFF000000);

  /// Canonical `#RRGGBB` (uppercase) or null for empty / malformed input.
  static String? _normalizeHex(String? raw) {
    if (raw == null) return null;
    var hex = raw.trim();
    if (hex.startsWith('#')) hex = hex.substring(1);
    if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();
    if (hex.length != 6 || int.tryParse(hex, radix: 16) == null) return null;
    return '#${hex.toUpperCase()}';
  }

  /// Finite number or null (`double.tryParse` accepts "NaN" / "Infinity").
  static double? _parseNum(String? raw) {
    final v = raw == null ? null : double.tryParse(raw.trim());
    return v != null && v.isFinite ? v : null;
  }

  static double _clamp(double v, ({double min, double max}) range) =>
      v.isFinite ? v.clamp(range.min, range.max) : range.min;

  static double _clamped(
    String? raw,
    ({double min, double max}) range,
    double fallback,
  ) {
    final v = _parseNum(raw);
    return v == null ? fallback : _clamp(v, range);
  }

  static T _byName<T extends Enum>(List<T> values, String? name, T fallback) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return fallback;
  }

  ThemeMode _parseThemeMode(String? v) => switch (v) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  String _serializeThemeMode(ThemeMode mode) => switch (mode) {
    ThemeMode.light => 'light',
    ThemeMode.dark => 'dark',
    ThemeMode.system => 'system',
  };
}

/// Single source of truth for all appearance preferences.
/// Replaces [ThemeModeNotifier]'s StateNotifierProvider.
final appearanceNotifierProvider =
    StateNotifierProvider<AppearanceNotifier, AppearanceState>((ref) {
      return AppearanceNotifier(ref.read(appPreferencesStoreProvider))..load();
    });

/// Backward-compatible forwarding alias for [themeModeNotifierProvider].
/// Any code watching [themeModeNotifierProvider] for [ThemeMode] continues to work.
/// Replaces the old StateNotifierProvider with a simple Provider that delegates
/// to [appearanceNotifierProvider].
final themeModeNotifierProvider = Provider<ThemeMode>(
  (ref) => ref.watch(appearanceNotifierProvider).themeMode,
);
