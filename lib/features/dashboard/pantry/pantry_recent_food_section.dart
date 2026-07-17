import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../food/data/food_controller.dart';
import '../../food/ui/widgets/food_recent_items_section.dart';

class PantryRecentFoodSection extends ConsumerWidget {
  const PantryRecentFoodSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(
      foodControllerProvider.select((state) => state.items.take(5).toList()),
    );

    return FoodRecentItemsSection(
      items: items,
      onSeeAll: () => context.go(Routes.pantryFood_),
      onOpenItem: (id) => context.go(Routes.pantryFoodDetail_(id: id)),
    );
  }
}
