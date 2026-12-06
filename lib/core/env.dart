// ignore_for_file: prefer_single_quotes
import 'package:flutter/foundation.dart';

/// Central environment configuration for the Hoomi app.
/// All app-wide constants live here — never hardcode values in feature code.
abstract final class Env {
  // ── Server / API ──────────────────────────────────────────────────────────
  /// Built-in backend URL. Empty (the default) means the build ships without
  /// a server and the user connects their own. Set at build
  /// time, normally from `configs/env.props` (see `configs/env.example.props`):
  ///   --dart-define-from-file=configs/env.props
  static const String defaultBaseUrl = String.fromEnvironment(
    'DEFAULT_BASE_URL',
    defaultValue: '',
  );

  /// True when this build has a built-in server to fall back to.
  static const bool hasDefaultServer = defaultBaseUrl != '';

  /// Pinned SHA-256 fingerprint (hex, colons optional) of the production API's
  /// LEAF certificate, enforced in release builds for [defaultBaseUrl]'s host
  /// only. It must be updated on every certificate renewal, or the app stops
  /// reaching the default backend.
  /// Set at build time: `--dart-define=PINNED_CERT_SHA256=<hex-fingerprint>`
  /// Empty or placeholder value means pinning is skipped even in release mode.
  static const String pinnedCertSha256 = String.fromEnvironment(
    'PINNED_CERT_SHA256',
    defaultValue: 'REPLACE_WITH_PRODUCTION_CERT_SHA256',
  );

  static const int requestTimeoutSeconds = 30;

  /// Connect timeout. Short so an unreachable server (e.g. a home server
  /// while away) fails fast into the offline cache/outbox paths; send/receive
  /// keep [requestTimeoutSeconds] for slow uploads and heavy responses.
  static const int connectTimeoutSeconds = 8;
  static const int wsMaxBackoffSeconds = 30;

  // ── Crash reporting / environment ─────────────────────────────────────────
  /// Sentry DSN. Pass via --dart-define=SENTRY_DSN=https://...
  /// Empty string = crash reporting disabled (safe for local dev).
  static const String sentryDsn = String.fromEnvironment(
    'SENTRY_DSN',
    defaultValue: '',
  );

  /// Runtime environment tag sent to Sentry. Values: dev, staging, prod.
  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  // ── App identity ──────────────────────────────────────────────────────────
  static const String appName = 'Hoomi';
  // App version is now read at runtime via PackageInfo.fromPlatform() in force_update_checker.dart
  // D-14: Env.appVersion static string replaced by runtime PackageInfo.
  static const String appPackageName = 'com.swovo.hoomi';

  // ── App store / distribution ──────────────────────────────────────────────
  static const String _appStoreIdIos = String.fromEnvironment(
    'APP_STORE_ID_IOS',
    defaultValue: 'id000000000',
  );
  static const String appStoreUrlIos =
      'https://apps.apple.com/app/hoomi/$_appStoreIdIos';
  static const String appStoreUrlAndroid =
      'https://play.google.com/store/apps/details?id=com.swovo.hoomi';

  // ── Legal / support ───────────────────────────────────────────────────────
  static const String privacyPolicyUrl = 'https://hoomi.swovo.de/privacy';
  static const String termsOfServiceUrl = 'https://hoomi.swovo.de/terms';

  /// Where in-app reports (e.g. AI content) are mailed. Build-time override:
  /// `--dart-define=SUPPORT_EMAIL=...`.
  static const String supportEmail = String.fromEnvironment(
    'SUPPORT_EMAIL',
    defaultValue: 'support@swovo.de',
  );
  static const String websiteUrl = 'https://hoomi.swovo.de';

  // ── Social links ──────────────────────────────────────────────────────────
  static const String socialGithubUrl = '';
  static const String socialTwitterUrl = '';
  static const String socialDiscordUrl = '';

  // ── Deep links ────────────────────────────────────────────────────────────
  static const String deepLinkScheme = 'hoomi';
  static const String deepLinkHost = 'subscription';

  // ── Feature flags ─────────────────────────────────────────────────────────
  static const bool enableOnboarding = true;
  static const bool enableAnalytics =
      String.fromEnvironment('ENABLE_ANALYTICS', defaultValue: 'false') ==
      'true';

  /// Build-time master switch for crash reporting (Sentry). Even when on,
  /// events are only sent after the user opts in (see `PrivacyConsent`).
  /// Disable at build time: `--dart-define=ENABLE_CRASH_REPORTING=false`.
  static const bool enableCrashReporting =
      String.fromEnvironment('ENABLE_CRASH_REPORTING', defaultValue: 'true') ==
      'true';

  /// Build-time switch for FCM push. Independent of [enableAnalytics]:
  /// Firebase is initialised for push whenever this is on, and push is
  /// skipped (never a crash) when Firebase init throws, e.g. placeholder
  /// config files. Disable: `--dart-define=ENABLE_PUSH=false`.
  static const bool enablePush =
      String.fromEnvironment('ENABLE_PUSH', defaultValue: 'true') == 'true';
  static const bool enableScanner = true;
  static const bool enableRecipes = true;
  static const bool enableShopping = true;
  static const bool enableFoodTracking = true;
  static const bool enableSubscriptionTracker = true;
  static const bool enableMaintenance = true;
  static const bool enablePrinting = true;
  static const bool enableCalendar = true;
  static const bool enableReports = true;
  static const bool enableAdminPanel = true;
  static const bool enableSelfHost = true;

  /// Build-time switch for the "Support the developer" page and its 30-day
  /// reminder. Turn off for a store build that must not carry donation links:
  /// `--dart-define=ENABLE_SUPPORT_PAGE=false`.
  static const bool enableSupportPage =
      String.fromEnvironment('ENABLE_SUPPORT_PAGE', defaultValue: 'true') ==
      'true';

  // ponytail: app is free for now — false unlocks every tier, skips the
  // subscription-status fetch (no offline "unable to verify access") and
  // hides paywall entry points. Flip to true to bring the paywall back.
  // The app side of PAY1–PAY3 is wired; before flipping, the store products
  // must exist in App Store Connect / Play Console, the server needs its
  // HBOX_STORE_* config, and one Sandbox purchase must verify end to end.
  static const bool paymentsEnabled = false;

  // ponytail: dev-only bypass for premium gates (stats lock, route guards,
  // SubscriptionGuard). Const-folded at compile time → always false in release.
  // Activate: flutter run --dart-define=DEV_UNLOCK_ALL=true
  static const bool devUnlockAll =
      kDebugMode &&
      String.fromEnvironment('DEV_UNLOCK_ALL', defaultValue: 'false') == 'true';
  // ── Auth settings ─────────────────────────────────────────────────────────
  static const int authTokenExpiryDays = 30;
  static const bool authAllowGuestMode = false;

  // ── Notification defaults ─────────────────────────────────────────────────
  static const bool notificationsEnabledDefault = true;

  // ── Search ────────────────────────────────────────────────────────────────
  static const int searchMinChars = 2;
  static const int searchDebounceMsec = 400;
  static const int globalSearchDebounceMsec = 300;
  static const int recentSearchesMax = 5;

  // ── UI / theme defaults ───────────────────────────────────────────────────
  /// Values: 'light', 'dark', 'system'
  static const String defaultThemeMode = 'system';

  /// Accent hue 0–359 (Frost preset pink).
  static const double defaultAccentHue = 340;

  /// Values: 'compact', 'comfortable', 'cozy'
  static const String defaultDensity = 'comfortable';

  /// Values: 'floating', 'docked'
  static const String defaultBottomBarStyle = 'floating';

  /// null = device default. Values: 'en', 'ar'
  static const String? defaultLocale = null;

  /// Values: 'grid', 'table'
  static const String defaultItemsViewMode = 'grid';

  static const bool defaultShowItems = false;

  // ── Splash / onboarding ───────────────────────────────────────────────────
  static const int splashDurationMsec = 1500;

  /// Ordered intro (informational) slides shown before the functional steps.
  /// Each entry is an intro key that maps to `onboarding<Key>Title/Body/Cta`
  /// l10n strings (see `IntroStep`). Add / remove / reorder entries here.
  /// Empty = no intro slides.
  static const List<String> onboardingIntroSlides = ['welcome'];

  /// Per-step enable flags for the functional onboarding steps. Set to false
  /// to hide a step from the wizard entirely.
  static const bool enableOnboardingLanguageStep = true;
  static const bool enableOnboardingCurrencyStep = true;
  static const bool enableOnboardingModulesStep = true;
  static const bool enableOnboardingDashboardStep = true;

  /// Order of the functional steps. Valid ids: 'language', 'currency',
  /// 'modules', 'dashboard'. Reorder to change sequence; unknown ids are
  /// ignored; a step also needs its enable flag above to appear.
  /// If the fully resolved step list ends up empty, the resolver falls back to
  /// the default order (see `resolveOnboardingSteps`).
  static const List<String> onboardingFunctionalStepOrder = [
    'language',
    'currency',
    'modules',
    'dashboard',
  ];

  // ── SharedPreferences keys ────────────────────────────────────────────────
  static const String keyCustomServerUrl = 'custom_server_url';
  static const String keyThemeMode = 'theme_mode';

  /// Secure-storage key (not SharedPreferences): header values may be secrets.
  static const String keyCustomHeaders = 'custom_server_headers';

  /// Legacy (pre-redesign) palette name; read once by the appearance
  /// migration, then removed.
  static const String keyAccentPalette = 'accent_palette';
  static const String keyAccentHue = 'accent_hue';
  static const String keyBgStyle = 'bg_style';
  static const String keyGlassBlur = 'glass_blur';
  static const String keyGlassOpacity = 'glass_opacity';
  static const String keyGlassTint = 'glass_tint';
  static const String keyCornerRadius = 'corner_radius';
  static const String keyTextSize = 'text_size';
  static const String keyCustomAccentHex = 'custom_accent_hex';
  static const String keyDensity = 'density';
  static const String keyCardStyle = 'card_style';
  static const String keyAppLocale = 'app_locale';
  static const String keyNotificationsEnabled = 'notifications_enabled';

  /// Privacy consent (GDPR): both default to off until the user chooses.
  static const String keyPrivacyCrashReporting = 'privacy_crash_reporting';
  static const String keyPrivacyAnalytics = 'privacy_analytics';

  /// True once the user answered the one-time consent prompt (or flipped a
  /// toggle in Settings), so the prompt is never shown again.
  static const String keyPrivacyDecided = 'privacy_consent_decided';

  /// True once the notification permission was requested after login.
  static const String keyNotificationPermissionAsked = 'fcm_permission_asked';
  static const String keyItemsViewMode = 'items_view_mode';
  static const String keyFoodViewMode = 'food_view_mode';
  static const String keyFoodVisibleColumns = 'food_visible_columns';
  static const String keyPrintingVisibleColumns = 'printing_visible_columns';
  static const String keyPrintingViewMode = 'printing_view_mode';
  static const String keyPrintingCatalogViewMode = 'printing_catalog_view_mode';
  static const String keyPrintingCatalogVisibleColumns =
      'printing_catalog_visible_columns';
  static const String keyPrintingManufacturersViewMode =
      'printing_manufacturers_view_mode';
  static const String keyPrintingMaterialsViewMode =
      'printing_materials_view_mode';
  static const String keyUtilitiesVisibleColumns = 'utilities_visible_columns';
  static const String keySubscriptionViewMode = 'subscription_view_mode';
  static const String keySubscriptionVisibleColumns =
      'subscription_visible_columns';
  static const String keyUtilitiesViewMode = 'utilities_view_mode';
  static const String keySuppliesViewMode = 'supplies_view_mode';
  static const String keySuppliesVisibleColumns = 'supplies_visible_columns';
  static const String keyShowItems = 'locations_show_items';
  static const String keyBottomBarStyle = 'bottom_bar_style';
  static const String keyRecentSearches = 'recent_searches';
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyOnboardingDraft = 'onboarding_prefs_draft';
  // ponytail: enabled modules are device-local UI toggles, not server state.
  // Persisted here so onboarding picks and settings toggles survive app
  // restarts without round-tripping through the backend.
  static const String keyEnabledModules = 'enabled_modules';
  static const String keyShellLayout = 'shell_layout_v1';
  static const String keySidebarCollapsed = 'sidebar_collapsed';
  static const String keyDashboardSectionOrder = 'dashboard_section_order';
  static const String keyDashboardHiddenSections = 'dashboard_hidden_sections';
  static const String keyDashboardDiscoverDismissed =
      'dashboard_discover_dismissed';

  // ── SecureStorage keys ────────────────────────────────────────────────────
  static const String keyAuthToken = 'auth_token';
}

/// Throws [StateError] if the app is running in release mode with a non-HTTPS
/// built-in API URL (none at all is fine). Call once from [main] before
/// [runApp].
void assertHttpsInRelease() {
  if (kReleaseMode && Env.hasDefaultServer) {
    const url = Env.defaultBaseUrl;
    if (!url.startsWith('https://')) {
      throw StateError(
        'Release build requires HTTPS API URL. '
        'Got: $url. Pass --dart-define=DEFAULT_BASE_URL=https://...',
      );
    }
  }
}
