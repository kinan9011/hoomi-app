/// Canonical path constants for Statistics aggregates served under
/// `/api/v1/groups/statistics/*` and `/api/v1/lending/*` (active lending count).
abstract final class StatisticsApiPaths {
  // ── Group statistics aggregates ────────────────────────────────────────────
  static const String groupsStatistics =
      '/api/v1/groups/statistics';
  static const String groupsStatisticsTags =
      '/api/v1/groups/statistics/tags';
  static const String groupsStatisticsLocations =
      '/api/v1/groups/statistics/locations';
  static const String groupsStatisticsMostExpensive =
      '/api/v1/groups/statistics/most-expensive';
  static const String groupsStatisticsWarrantyExpiring =
      '/api/v1/groups/statistics/warranty-expiring';
  static const String groupsStatisticsMaintenanceCosts =
      '/api/v1/groups/statistics/maintenance-costs';
  static const String groupsStatisticsPurchasePrice =
      '/api/v1/groups/statistics/purchase-price';

  // ── Lending (dashboard) ────────────────────────────────────────────────────
  static const String lendingActiveCount = '/api/v1/lending/active-count';
}
