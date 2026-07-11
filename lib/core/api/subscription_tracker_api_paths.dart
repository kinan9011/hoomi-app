// Subscription Tracker module REST API path constants.

// ignore_for_file: prefer_single_quotes

abstract final class SubscriptionTrackerApiPaths {
  // --- Collection ---

  /// List / create subscriptions.
  static const String subscriptions = '/api/v1/subscriptions';

  /// Distinct categories for the group (legacy).
  static const String categories = '/api/v1/subscriptions/categories';

  /// Managed categories with counts + isCustom.
  static const String managedCategories =
      '/api/v1/subscriptions/categories/managed';

  /// Aggregated stats.
  static const String stats = '/api/v1/subscriptions/stats';

  /// Dashboard bundle (7 tiles).
  static const String dashboardInsights =
      '/api/v1/subscriptions/dashboard-insights';

  /// Calendar map for one month.
  static const String calendar = '/api/v1/subscriptions/calendar';

  /// Next N days renewals.
  static const String upcoming = '/api/v1/subscriptions/upcoming';

  /// Last N months spend reconstruction.
  static const String monthlyHistory =
      '/api/v1/subscriptions/monthly-history';

  /// Budgets status (GET) + replace (PUT).
  static const String budgets = '/api/v1/subscriptions/budgets';

  /// Distinct tags.
  static const String tags = '/api/v1/subscriptions/tags';

  /// Saved views CRUD.
  static const String savedViews = '/api/v1/subscriptions/saved-views';

  /// Bulk reminder.
  static const String bulkReminder = '/api/v1/subscriptions/bulk/reminder';

  /// Export.
  static const String export = '/api/v1/subscriptions/export';

  /// Import (two-step).
  static const String importPreview =
      '/api/v1/subscriptions/import/preview';
  static const String importCommit =
      '/api/v1/subscriptions/import/commit';

  // --- Single Subscription ---

  /// GET / PUT / DELETE a single subscription.
  static String subscription(String id) => '/api/v1/subscriptions/$id';

  /// POST cancel (soft cancel).
  static String cancel(String id) => '/api/v1/subscriptions/$id/cancel';

  /// POST reactivate.
  static String reactivate(String id) =>
      '/api/v1/subscriptions/$id/reactivate';

  /// POST pause.
  static String pause(String id) => '/api/v1/subscriptions/$id/pause';

  /// POST resume.
  static String resume(String id) => '/api/v1/subscriptions/$id/resume';

  /// GET detail-page insights bundle.
  static String insights(String id) =>
      '/api/v1/subscriptions/$id/insights';

  /// Document links collection.
  static String documents(String id) =>
      '/api/v1/subscriptions/$id/documents';

  /// Single document link.
  static String document(String id, String docId) =>
      '/api/v1/subscriptions/$id/documents/$docId';

  // --- Saved views single ---
  static String savedView(String key) =>
      '/api/v1/subscriptions/saved-views/$key';

  // --- Managed categories single ---
  static String managedCategory(String name) =>
      '/api/v1/subscriptions/categories/managed/$name';
}
