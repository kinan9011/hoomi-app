import '../_shared/module_definitions.dart';
import 'pantry/active_recipes_widget.dart';
import 'pantry/pantry_food_warnings_widget.dart';
import 'pantry/pantry_recent_food_section.dart';
import 'registry.dart';
import 'ui/widgets/active_shopping_list_widget.dart';
import 'ui/widgets/pantry_expiry_widget.dart';

final pantryDashboardWidgets = <DashboardWidgetRegistration>[
  DashboardWidgetRegistration(
    id: 'pantry.warnings',
    component: 'Dashboard/Pantry/FoodWarningsWidget.vue',
    order: 0,
    builder: () => const PantryFoodWarningsWidget(),
    module: HoomiModule.food,
  ),
  DashboardWidgetRegistration(
    id: 'pantry.recentFood',
    component: 'Dashboard/Pantry/RecentFoodItemsSection.vue',
    order: 1,
    builder: () => const PantryRecentFoodSection(),
    module: HoomiModule.food,
  ),
  DashboardWidgetRegistration(
    id: 'pantry.expiry',
    component: 'Dashboard/Pantry/PantryExpiryWidget.vue',
    order: 2,
    builder: () => const PantryExpiryWidget(),
    module: HoomiModule.food,
  ),
  DashboardWidgetRegistration(
    id: 'pantry.activeShoppingList',
    component: 'Dashboard/Pantry/ActiveShoppingListWidget.vue',
    order: 3,
    builder: () => const ActiveShoppingListWidget(),
    module: HoomiModule.shopping,
  ),
  DashboardWidgetRegistration(
    id: 'pantry.activeRecipes',
    component: 'Dashboard/Pantry/ActiveRecipesWidget.vue',
    order: 4,
    builder: () => const ActiveRecipesWidget(),
    module: HoomiModule.recipes,
  ),
];
