import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/dashboard/pantry/active_recipes_widget.dart';
import 'package:hoomi_app/features/dashboard/pantry/pantry_food_warnings_widget.dart';
import 'package:hoomi_app/features/dashboard/pantry/pantry_recent_food_section.dart';
import 'package:hoomi_app/features/dashboard/pantry_registry.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/active_shopping_list_widget.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/pantry_expiry_widget.dart';

void main() {
  group('pantry dashboard registry', () {
    test('contains 5 widgets in expected order', () {
      expect(pantryDashboardWidgets.length, 5);
      expect(
        pantryDashboardWidgets.map((e) => e.id),
        [
          'pantry.warnings',
          'pantry.recentFood',
          'pantry.expiry',
          'pantry.activeShoppingList',
          'pantry.activeRecipes',
        ],
      );
    });

    test('orders are sequential starting at 0', () {
      for (var i = 0; i < pantryDashboardWidgets.length; i++) {
        expect(pantryDashboardWidgets[i].order, i);
      }
    });

    test('every builder returns the expected widget subtype', () {
      expect(
        pantryDashboardWidgets[0].builder(),
        isA<PantryFoodWarningsWidget>(),
      );
      expect(
        pantryDashboardWidgets[1].builder(),
        isA<PantryRecentFoodSection>(),
      );
      expect(
        pantryDashboardWidgets[2].builder(),
        isA<PantryExpiryWidget>(),
      );
      expect(
        pantryDashboardWidgets[3].builder(),
        isA<ActiveShoppingListWidget>(),
      );
      expect(
        pantryDashboardWidgets[4].builder(),
        isA<ActiveRecipesWidget>(),
      );
    });

    test('every component string points to a Dashboard/Pantry/* path', () {
      for (final entry in pantryDashboardWidgets) {
        expect(
          entry.component.startsWith('Dashboard/Pantry/'),
          isTrue,
          reason: 'component ${entry.component} must live under Dashboard/Pantry/',
        );
      }
    });
  });
}