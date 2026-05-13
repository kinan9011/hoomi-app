/// Central environment constants for the Hoomi app.
/// All app-wide constants are defined here — never hardcode values in feature code.
class Env {
  Env._();

  /// Default cloud backend URL (used before any self-hosting purchase).
  static const String defaultBaseUrl = 'http://localhost:7745';

  /// App display name.
  static const String appName = 'Hoomi';

  /// Current app version — keep in sync with pubspec.yaml.
  static const String appVersion = '1.0.0';

  /// SharedPreferences key for the user's custom server URL.
  static const String customServerUrlKey = 'custom_server_url';

  /// SharedPreferences key for the user's preferred theme mode.
  /// Values: 'light', 'dark', 'system' (default when absent).
  static const String themeModeKey = 'theme_mode';

  /// SharedPreferences key for the user's preferred app locale.
  /// Values: 'en', 'ar' (null/absent = device default).
  static const String appLocaleKey = 'app_locale';

  /// SharedPreferences key for the notifications enabled preference.
  /// Value: 'true' or 'false'.
  static const String notificationsEnabledKey = 'notifications_enabled';

  /// SecureStorage key for the auth token.
  static const String authTokenKey = 'auth_token';

  /// HTTP request timeout duration in seconds.
  static const int requestTimeoutSeconds = 30;

  /// Minimum characters required for search input.
  static const int searchMinChars = 2;

  /// Debounce duration for search input in milliseconds.
  static const int searchDebounceMsec = 400;
}
