// ignore_for_file: prefer_single_quotes
import 'package:flutter/foundation.dart';

/// Central environment configuration for the Hoomi app.
/// All app-wide constants live here — never hardcode values in feature code.
final Map<String, dynamic> environment = {
  // ── Server / API ──────────────────────────────────────────────────────────
  /// Default backend URL. Override at build time:
  ///   --dart-define=DEFAULT_BASE_URL=https://api.hoomi.app
  'DEFAULT_BASE_URL': const String.fromEnvironment(
    'DEFAULT_BASE_URL',
    defaultValue: 'https://api.hoomi.app',
  ),

  /// Pinned SHA-256 certificate fingerprint for production API.
  /// Set at build time: --dart-define=PINNED_CERT_SHA256=<hex-fingerprint>
  /// Empty or placeholder value means pinning is skipped even in release mode.
  'PINNED_CERT_SHA256': const String.fromEnvironment(
    'PINNED_CERT_SHA256',
    defaultValue: 'REPLACE_WITH_PRODUCTION_CERT_SHA256',
  ),

  'REQUEST_TIMEOUT_SECONDS': 30,
  'WS_MAX_BACKOFF_SECONDS': 30,

  // ── Crash reporting / environment ─────────────────────────────────────────
  /// Sentry DSN. Pass via --dart-define=SENTRY_DSN=https://...
  /// Empty string = crash reporting disabled (safe for local dev).
  'SENTRY_DSN': const String.fromEnvironment('SENTRY_DSN', defaultValue: ''),
  /// Runtime environment tag sent to Sentry. Values: dev, staging, prod.
  'APP_ENV': const String.fromEnvironment('APP_ENV', defaultValue: 'dev'),

  // ── App identity ──────────────────────────────────────────────────────────
  'APP_NAME': 'Hoomi',
  'APP_VERSION': '1.0.0',
  'APP_BUILD_NUMBER': '1',
  'APP_PACKAGE_NAME': 'com.swovo.hoomi',

  // ── App store / distribution ──────────────────────────────────────────────
  'APP_STORE_URL_IOS': 'https://apps.apple.com/app/hoomi/id000000000',
  'APP_STORE_URL_ANDROID':
      'https://play.google.com/store/apps/details?id=com.swovo.hoomi',

  // ── Legal / support ───────────────────────────────────────────────────────
  'PRIVACY_POLICY_URL': 'https://hoomi.swovo.de/privacy',
  'TERMS_OF_SERVICE_URL': 'https://hoomi.swovo.de/terms',
  'SUPPORT_EMAIL': 'support@hoomi.swovo.de',
  'WEBSITE_URL': 'https://hoomi.swovo.de',

  // ── Social links ──────────────────────────────────────────────────────────
  'SOCIAL_GITHUB_URL': '',
  'SOCIAL_TWITTER_URL': '',
  'SOCIAL_DISCORD_URL': '',

  // ── Deep links ────────────────────────────────────────────────────────────
  'DEEP_LINK_SCHEME': 'hoomi',
  'DEEP_LINK_HOST': 'subscription',

  // ── Feature flags ─────────────────────────────────────────────────────────
  'ENABLE_ONBOARDING': true,
  'ENABLE_ANALYTICS': false,
  'ENABLE_CRASH_REPORTING': false,
  'ENABLE_SCANNER': true,
  'ENABLE_RECIPES': true,
  'ENABLE_SHOPPING': true,
  'ENABLE_FOOD_TRACKING': true,
  'ENABLE_SUBSCRIPTION_TRACKER': true,
  'ENABLE_MAINTENANCE': true,
  'ENABLE_PRINTING': true,
  'ENABLE_CALENDAR': true,
  'ENABLE_REPORTS': true,
  'ENABLE_ADMIN_PANEL': true,
  'ENABLE_SELF_HOST': true,

  // ── Auth settings ─────────────────────────────────────────────────────────
  'AUTH_TOKEN_EXPIRY_DAYS': 30,
  'AUTH_ALLOW_GUEST_MODE': false,

  // ── Notification defaults ─────────────────────────────────────────────────
  'NOTIFICATIONS_ENABLED_DEFAULT': true,

  // ── Search ────────────────────────────────────────────────────────────────
  'SEARCH_MIN_CHARS': 2,
  'SEARCH_DEBOUNCE_MSEC': 400,
  'GLOBAL_SEARCH_DEBOUNCE_MSEC': 300,
  'RECENT_SEARCHES_MAX': 5,

  // ── UI / theme defaults ───────────────────────────────────────────────────
  /// Values: 'light', 'dark', 'system'
  'DEFAULT_THEME_MODE': 'system',
  /// Values: 'terracotta', 'forest', 'indigo', 'graphite', 'tan'
  'DEFAULT_ACCENT_PALETTE': 'terracotta',
  /// Values: 'compact', 'comfortable', 'cozy'
  'DEFAULT_DENSITY': 'comfortable',
  /// Values: 'flat', 'outlined', 'elevated'
  'DEFAULT_CARD_STYLE': 'elevated',
  /// null = device default. Values: 'en', 'ar'
  'DEFAULT_LOCALE': null,
  /// Values: 'grid', 'table'
  'DEFAULT_ITEMS_VIEW_MODE': 'grid',
  'DEFAULT_SHOW_ITEMS': false,

  // ── Splash / onboarding ───────────────────────────────────────────────────
  'SPLASH_DURATION_MSEC': 1500,
  'ONBOARDING_SLIDE_COUNT': 3,

  // ── SharedPreferences keys ────────────────────────────────────────────────
  'KEY_CUSTOM_SERVER_URL': 'custom_server_url',
  'KEY_THEME_MODE': 'theme_mode',
  'KEY_ACCENT_PALETTE': 'accent_palette',
  'KEY_DENSITY': 'density',
  'KEY_CARD_STYLE': 'card_style',
  'KEY_APP_LOCALE': 'app_locale',
  'KEY_NOTIFICATIONS_ENABLED': 'notifications_enabled',
  'KEY_ITEMS_VIEW_MODE': 'items_view_mode',
  'KEY_SHOW_ITEMS': 'locations_show_items',
  'KEY_RECENT_SEARCHES': 'recent_searches',
  'KEY_ONBOARDING_COMPLETE': 'onboarding_complete',

  // ── SecureStorage keys ────────────────────────────────────────────────────
  'KEY_AUTH_TOKEN': 'auth_token',
};

/// Throws [StateError] if the app is running in release mode with a non-HTTPS
/// API URL. Call once from [main] before [runApp].
void assertHttpsInRelease() {
  if (kReleaseMode) {
    final url = environment['DEFAULT_BASE_URL'] as String;
    if (!url.startsWith('https://')) {
      throw StateError(
        'Release build requires HTTPS API URL. '
        'Got: $url. Pass --dart-define=DEFAULT_BASE_URL=https://...',
      );
    }
  }
}
