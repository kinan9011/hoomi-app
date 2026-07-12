import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/food/ui/food_dashboard_screen.dart';
import '../../features/food/ui/food_item_detail_screen.dart';

typedef ScreenFactory = Widget Function(BuildContext, GoRouterState);

final Map<String, ScreenFactory> screenFactories = {
  'pantryRoot': (c, s) => const FoodDashboardScreen(),
  'pantryFoodDetail': (c, s) =>
      FoodItemDetailScreen(itemId: s.pathParameters['id']!),
};