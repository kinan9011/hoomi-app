import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/statistics_api_paths.dart';

void main() {
  group('StatisticsApiPaths', () {
    test('groupsStatistics base path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatistics,
        equals('/api/v1/groups/statistics'),
      );
    });

    test('groupsStatisticsTags path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsTags,
        equals('/api/v1/groups/statistics/tags'),
      );
    });

    test('groupsStatisticsLocations path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsLocations,
        equals('/api/v1/groups/statistics/locations'),
      );
    });

    test('groupsStatisticsMostExpensive path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsMostExpensive,
        equals('/api/v1/groups/statistics/most-expensive'),
      );
    });

    test('groupsStatisticsWarrantyExpiring path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsWarrantyExpiring,
        equals('/api/v1/groups/statistics/warranty-expiring'),
      );
    });

    test('groupsStatisticsMaintenanceCosts path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsMaintenanceCosts,
        equals('/api/v1/groups/statistics/maintenance-costs'),
      );
    });

    test('groupsStatisticsPurchasePrice path matches backend spec', () {
      expect(
        StatisticsApiPaths.groupsStatisticsPurchasePrice,
        equals('/api/v1/groups/statistics/purchase-price'),
      );
    });

    test('lendingActiveCount path matches backend spec', () {
      expect(
        StatisticsApiPaths.lendingActiveCount,
        equals('/api/v1/lending/active-count'),
      );
    });
  });
}
