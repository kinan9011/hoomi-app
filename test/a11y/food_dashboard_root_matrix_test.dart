import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_expiry_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';

import '../helpers/screen_matrix.dart';

final _foodItemFixtures = <FoodItemOut>[
  FoodItemOut(
    id: 'food-1',
    name: 'Milk',
    description: 'Whole milk, 1L carton',
    quantity: 2,
    unit: PantryUnit.liter,
    expiryDate: DateTime.now().add(const Duration(days: 2)),
    lowStockThreshold: 1,
    price: 3.5,
    barcode: '1234567890123',
    notes: '',
    icon: '🥛',
    imageURL: '',
    firedReminders: const <int>[],
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    category: const FoodCategoryOut(
      id: 'cat-dairy',
      name: 'Dairy',
      description: '',
      itemCount: 4,
    ),
    location: const FoodLocationSummary(
      id: 'loc-fridge',
      name: 'Fridge',
      description: '',
    ),
    warnings: const <FoodWarningOut>[],
    batches: const <FoodItemBatchOut>[],
  ),
  FoodItemOut(
    id: 'food-2',
    name: 'Canned Beans',
    description: 'Black beans, 400g can',
    quantity: 6,
    unit: PantryUnit.can,
    expiryDate: DateTime.now().add(const Duration(days: 180)),
    lowStockThreshold: 2,
    price: 1.2,
    barcode: '9876543210123',
    notes: '',
    icon: '🥫',
    imageURL: '',
    firedReminders: const <int>[],
    createdAt: DateTime.parse('2026-04-10T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-04-12T09:45:00.000Z'),
    category: const FoodCategoryOut(
      id: 'cat-pantry',
      name: 'Pantry',
      description: '',
      itemCount: 12,
    ),
    location: const FoodLocationSummary(
      id: 'loc-pantry',
      name: 'Pantry Shelf',
      description: '',
    ),
    warnings: const <FoodWarningOut>[],
    batches: const <FoodItemBatchOut>[],
  ),
];

List<Override> _buildOverrides() {
  return [
    // The dashboard reads the unfiltered item list, not foodControllerProvider.
    foodOverviewProvider.overrideWith(
      (ref) async => FoodOverview.fromItems(_foodItemFixtures),
    ),
    foodStatsProvider.overrideWith(
      (ref) async => const FoodStats(
        totalItems: 8,
        expiringSoon: 2,
        stockValue: 42.75,
        healthScore: 87,
      ),
    ),
    foodExpiryStatsProvider.overrideWith(
      (ref) async =>
          const FoodExpiryStats(expiredCount: 0, expiringSoonCount: 2),
    ),
  ];
}

void main() {
  testWidgets(
    'FoodDashboardScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const FoodDashboardScreen(),
        overrides: _buildOverrides(),
      );
    },
  );

  testWidgets(
    'FoodDashboardScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const FoodDashboardScreen(),
        overrides: _buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      // Design rule is 44 px (HIconButton); Wave 7 precedent.
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
