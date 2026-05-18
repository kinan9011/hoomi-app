/// Central environment constants for the Hoomi app.
/// All app-wide constants are defined here — never hardcode values in feature code.
class Env {
  Env._();

  /// Default backend URL. Defaults to localhost for local dev.
  /// Inject a real URL at build time via --dart-define=DEFAULT_BASE_URL=https://api.example.com
  /// so production builds never fall back to localhost over plain HTTP.
  static const String defaultBaseUrl = String.fromEnvironment(
    'DEFAULT_BASE_URL',
    defaultValue: 'http://localhost:7745',
  );

  /// App display name.
  static const String appName = 'Hoomi';

  /// Current app version — keep in sync with pubspec.yaml.
  static const String appVersion = '1.0.0';

  /// SharedPreferences key for the user's custom server URL.
  static const String customServerUrlKey = 'custom_server_url';

  /// SharedPreferences key for the user's preferred theme mode.
  /// Values: 'light', 'dark', 'system' (default when absent).
  static const String themeModeKey = 'theme_mode';

  /// SharedPreferences key for the user's preferred accent palette.
  /// Values: 'terracotta' (default), 'forest', 'indigo', 'graphite', 'tan'.
  static const String accentPaletteKey = 'accent_palette';

  /// SharedPreferences key for the user's preferred UI density.
  /// Values: 'compact', 'comfortable' (default), 'cozy'.
  static const String densityKey = 'density';

  /// SharedPreferences key for the user's preferred card style.
  /// Values: 'flat', 'outlined', 'elevated' (default).
  static const String cardStyleKey = 'card_style';

  /// SharedPreferences key for the user's preferred app locale.
  /// Values: 'en', 'ar' (null/absent = device default).
  static const String appLocaleKey = 'app_locale';

  /// SharedPreferences key for the notifications enabled preference.
  /// Value: 'true' or 'false'.
  static const String notificationsEnabledKey = 'notifications_enabled';

  /// SharedPreferences key for items list view mode. Values: 'grid' (default), 'table'.
  static const String itemsViewModeKey = 'items_view_mode';

  /// SharedPreferences key for the locations show-items toggle.
  /// Value: true = show items as tree nodes; false (default) = hide items from tree.
  static const String showItemsKey = 'locations_show_items';

  /// SecureStorage key for the auth token.
  static const String authTokenKey = 'auth_token';

  /// HTTP request timeout duration in seconds.
  static const int requestTimeoutSeconds = 30;

  /// Minimum characters required for search input.
  static const int searchMinChars = 2;

  /// Debounce duration for search input in milliseconds.
  static const int searchDebounceMsec = 400;

  /// SharedPreferences key for persisted recent search queries.
  static const String recentSearchesKey = 'recent_searches';

  /// Debounce duration for global search input in milliseconds.
  static const int globalSearchDebounceMsec = 300;

  /// Maximum exponential back-off cap for WebSocket reconnection in seconds.
  static const int wsMaxBackoffSeconds = 30;
}
