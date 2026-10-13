import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_by_location_provider.dart';
import 'package:hoomi_app/features/food/data/food_expiry_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_by_location_screen.dart';
import 'package:hoomi_app/features/food/ui/food_items_list_screen.dart';

import 'food_browse_test_utils.dart';

/// In-memory preference store so the list screen can restore a view mode.
class _MemoryPreferences implements ServerPreferencesStore {
  _MemoryPreferences([Map<String, String>? seed]) : values = {...?seed};
  final Map<String, String> values;

  @override
  Future<String?> getString(String key) async => values[key];

  @override
  Future<void> setString(String key, String value) async => values[key] = value;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<Override> _listOverrides({String? viewMode, String? columns}) => [
  foodControllerProvider.overrideWith((ref) => FakeFoodController()),
  serverPreferencesStoreProvider.overrideWithValue(
    _MemoryPreferences({
      Env.keyFoodViewMode: ?viewMode,
      Env.keyFoodVisibleColumns: ?columns,
    }),
  ),
];

void main() {
  for (final mode in ['list', 'grid', 'table']) {
    testWidgets('FoodItemsListScreen ($mode) has no overflow or letter wrap', (
      tester,
    ) async {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => const FoodItemsListScreen(),
        overrides: _listOverrides(
          viewMode: mode,
          columns: 'name,category,quantity,price,expiry,location',
        ),
      );
    });
  }

  testWidgets('FoodByLocationScreen has no overflow or letter wrap', (
    tester,
  ) async {
    await pumpFoodBrowseMatrix(
      tester,
      screenBuilder: () => const FoodByLocationScreen(),
      overrides: [
        foodByLocationProvider.overrideWith(
          (ref) async => const [
            LocationCount(
              locationId: 'l1',
              locationName: 'Kühlschrank',
              count: 4,
            ),
            LocationCount(
              locationId: 'l2',
              locationName: 'Gefrierschrankschublade unten links im Keller',
              count: 128,
            ),
            LocationCount(locationId: '', locationName: '', count: 3),
          ],
        ),
      ],
    );
  });

  testWidgets('FoodDashboardScreen has no overflow or letter wrap', (
    tester,
  ) async {
    await pumpFoodBrowseMatrix(
      tester,
      screenBuilder: () => const FoodDashboardScreen(),
      overrides: [
        foodOverviewProvider.overrideWith(
          (ref) async => FoodOverview.fromItems(kFoodBrowseFixtures),
        ),
        foodStatsProvider.overrideWith(
          (ref) async => const FoodStats(
            totalItems: 1234,
            expiringSoon: 12,
            stockValue: 98765.43,
            healthScore: 87,
          ),
        ),
        foodExpiryStatsProvider.overrideWith(
          (ref) async =>
              const FoodExpiryStats(expiredCount: 3, expiringSoonCount: 12),
        ),
      ],
    );
  });

  testWidgets('list meets tap-target/label guidelines', (tester) async {
    await pumpFoodScreen(
      tester,
      screenBuilder: () => const FoodItemsListScreen(),
      overrides: _listOverrides(),
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('by-location meets tap-target/label guidelines', (tester) async {
    await pumpFoodScreen(
      tester,
      screenBuilder: () => const FoodByLocationScreen(),
      overrides: [
        foodByLocationProvider.overrideWith(
          (ref) async => const [
            LocationCount(locationId: 'l1', locationName: 'Fridge', count: 4),
          ],
        ),
      ],
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });
}
