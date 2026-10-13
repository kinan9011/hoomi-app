import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/server_config_provider.dart';
import '../env.dart';
import '../logging/logs.dart';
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

/// Resolves [Env.defaultBottomBarStyle] once at class-load time so the
/// default constructor value stays in sync with env config. Const-evaluated
/// via switch over the env string literal — required because [AppearanceState]
/// keeps its `const` constructor.
HoomiBottomBarStyle _resolveDefaultBottomBarStyle() {
  const name = Env.defaultBottomBarStyle;
  for (final value in HoomiBottomBarStyle.values) {
    if (value.name == name) return value;
  }
  return HoomiBottomBarStyle.notched;
}

/// Immutable value class holding all appearance preferences.
@immutable
class AppearanceState {
  AppearanceState({
    this.accentPalette = HoomiAccentPalette.terracotta,
    this.density = HoomiDensity.comfortable,
    this.cardStyle = HoomiCardStyle.elevated,
    HoomiBottomBarStyle? bottomBarStyle,
    this.themeMode = ThemeMode.system,
    this.customAccentHex,
  }) : bottomBarStyle = bottomBarStyle ?? _resolveDefaultBottomBarStyle();

  final HoomiAccentPalette accentPalette;
  final HoomiDensity density;
  final HoomiCardStyle cardStyle;
  final HoomiBottomBarStyle bottomBarStyle;
  final ThemeMode themeMode;

  /// User-selected opaque `#RRGGBB` accent override. When non-null this is
  /// used in place of [accentPalette] for theme derivation; the enum is still
  /// persisted for telemetry and fallback.
  final String? customAccentHex;

  /// True only for a well-formed `#RRGGBB` value. A corrupt persisted value
  /// (e.g. `#`, `#ZZZ`) used to pass a bare `startsWith('#')` check and then
  /// crash `int.parse` inside the theme builder on every app start.
  bool get hasCustomAccent =>
      customAccentHex != null && _hexPattern.hasMatch(customAccentHex!);

  static final RegExp _hexPattern = RegExp(r'^#[0-9A-Fa-f]{6}$');

  AppearanceState copyWith({
    HoomiAccentPalette? accentPalette,
    HoomiDensity? density,
    HoomiCardStyle? cardStyle,
    HoomiBottomBarStyle? bottomBarStyle,
    ThemeMode? themeMode,
    String? customAccentHex,
    bool clearCustomAccentHex = false,
  }) => AppearanceState(
    accentPalette: accentPalette ?? this.accentPalette,
    density: density ?? this.density,
    cardStyle: cardStyle ?? this.cardStyle,
    bottomBarStyle: bottomBarStyle ?? this.bottomBarStyle,
    themeMode: themeMode ?? this.themeMode,
    customAccentHex: clearCustomAccentHex
        ? null
        : (customAccentHex ?? this.customAccentHex),
  );
}

/// StateNotifier that persists and loads all appearance preferences.
/// Mirrors the ThemeModeNotifier pattern but manages 4 fields.
/// Default state is [AppearanceState()] which falls back to safe defaults.
class AppearanceNotifier extends StateNotifier<AppearanceState> {
  AppearanceNotifier(this._prefs) : super(AppearanceState());

  final ServerPreferencesStore _prefs;

  /// Reads all persisted appearance preferences from SharedPreferences.
  /// Keeps defaults for missing or corrupt values — T-33-03 compliance.
  Future<void> load() async {
    try {
      final palette = await _prefs.getString(Env.keyAccentPalette);
      final density = await _prefs.getString(Env.keyDensity);
      final cardStyle = await _prefs.getString(Env.keyCardStyle);
      final bottomBarStyle = await _prefs.getString(Env.keyBottomBarStyle);
      final themeMode = await _prefs.getString(Env.keyThemeMode);
      final customHex = await _prefs.getString(Env.keyCustomAccentHex);
      if (_userChanged || !mounted) return;
      state = AppearanceState(
        accentPalette: _parsePalette(palette),
        density: _parseDensity(density),
        cardStyle: _parseCardStyle(cardStyle),
        bottomBarStyle: _parseBottomBarStyle(bottomBarStyle),
        themeMode: _parseThemeMode(themeMode),
        customAccentHex: _normalizeHex(customHex),
      );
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

  /// Persists the accent palette selection and updates state immediately.
  Future<void> setAccentPalette(HoomiAccentPalette p) => _update(
    state.copyWith(accentPalette: p),
    () => _prefs.setString(Env.keyAccentPalette, p.name),
  );

  /// Persists the custom accent color and updates state immediately. The named
  /// [accentPalette] is kept (used as fallback) and the hex is what the theme
  /// builder prefers when present.
  Future<void> setCustomAccentHex(String? hex) {
    final normalized = _normalizeHex(hex);
    if (normalized == null) {
      return _update(
        state.copyWith(clearCustomAccentHex: true),
        () => _prefs.remove(Env.keyCustomAccentHex),
      );
    }
    return _update(
      state.copyWith(customAccentHex: normalized),
      () => _prefs.setString(Env.keyCustomAccentHex, normalized),
    );
  }

  /// Persists the density selection and updates state immediately.
  Future<void> setDensity(HoomiDensity d) => _update(
    state.copyWith(density: d),
    () => _prefs.setString(Env.keyDensity, d.name),
  );

  /// Persists the card style selection and updates state immediately.
  Future<void> setCardStyle(HoomiCardStyle s) => _update(
    state.copyWith(cardStyle: s),
    () => _prefs.setString(Env.keyCardStyle, s.name),
  );

  /// Persists the bottom bar style selection and updates state immediately.
  Future<void> setBottomBarStyle(HoomiBottomBarStyle s) => _update(
    state.copyWith(bottomBarStyle: s),
    () => _prefs.setString(Env.keyBottomBarStyle, s.name),
  );

  /// Persists the theme mode selection and updates state immediately.
  Future<void> setThemeMode(ThemeMode m) => _update(
    state.copyWith(themeMode: m),
    () => _prefs.setString(Env.keyThemeMode, _serializeThemeMode(m)),
  );

  /// Canonical `#RRGGBB` (uppercase) or null for empty / malformed input.
  static String? _normalizeHex(String? raw) {
    if (raw == null) return null;
    var hex = raw.trim();
    if (hex.startsWith('#')) hex = hex.substring(1);
    if (hex.length == 3) hex = hex.split('').map((c) => '$c$c').join();
    if (hex.length != 6 || int.tryParse(hex, radix: 16) == null) return null;
    return '#${hex.toUpperCase()}';
  }

  HoomiAccentPalette _parsePalette(String? v) =>
      HoomiAccentPalette.values.firstWhere(
        (e) => e.name == v,
        orElse: () => HoomiAccentPalette.terracotta,
      );

  HoomiDensity _parseDensity(String? v) => HoomiDensity.values.firstWhere(
    (e) => e.name == v,
    orElse: () => HoomiDensity.comfortable,
  );

  HoomiCardStyle _parseCardStyle(String? v) => HoomiCardStyle.values.firstWhere(
    (e) => e.name == v,
    orElse: () => HoomiCardStyle.elevated,
  );

  HoomiBottomBarStyle _parseBottomBarStyle(String? v) {
    HoomiBottomBarStyle fromName(String? name) =>
        HoomiBottomBarStyle.values.firstWhere(
          (e) => e.name == name,
          orElse: () => HoomiBottomBarStyle.notched,
        );
    final parsed = fromName(v);
    if (parsed.name == v) return parsed;
    return fromName(Env.defaultBottomBarStyle);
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
