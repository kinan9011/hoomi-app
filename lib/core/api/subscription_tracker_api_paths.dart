// Subscription Tracker module REST API path constants.

// ignore_for_file: prefer_single_quotes

abstract final class SubscriptionTrackerApiPaths {
  // --- Collection ---

  /// List / create subscriptions.
  static const String subscriptions = '/api/v1/subscriptions';

  /// Distinct categories for the group.
  static const String categories = '/api/v1/subscriptions/categories';

  /// Aggregated stats.
  static const String stats = '/api/v1/subscriptions/stats';

  /// Next 7 days renewals.
  static const String upcoming = '/api/v1/subscriptions/upcoming';

  /// Last 12 months spend reconstruction.
  static const String monthlyHistory = '/api/v1/subscriptions/monthly-history';

  // --- Single Subscription ---

  /// GET / PUT / DELETE a single subscription.
  static String subscription(String id) => '/api/v1/subscriptions/$id';

  /// POST cancel (soft cancel).
  static String cancel(String id) => '/api/v1/subscriptions/$id/cancel';

  /// POST reactivate.
  static String reactivate(String id) => '/api/v1/subscriptions/$id/reactivate';

  /// POST pause.
  static String pause(String id) => '/api/v1/subscriptions/$id/pause';

  /// POST resume.
  static String resume(String id) => '/api/v1/subscriptions/$id/resume';
}
