/// Canonical path constants for admin-side subscription operations
/// (bulk-assign, per-user payment history, per-user usage).
///
/// Distinct from `subscription_tracker_api_paths.dart` (user/group tracker
/// module). These are admin tools operating under `/api/v1/admin/subscription/*`.
abstract final class SubscriptionsAdminApiPaths {
  /// POST /api/v1/admin/subscription/bulk-assign
  static const String bulkAssign = '/api/v1/admin/subscription/bulk-assign';

  /// GET /api/v1/admin/subscription/payments/{userId}
  static String payments(String userId) =>
      '/api/v1/admin/subscription/payments/$userId';

  /// GET /api/v1/admin/subscription/usage/{userId}
  static String usage(String userId) =>
      '/api/v1/admin/subscription/usage/$userId';
}
