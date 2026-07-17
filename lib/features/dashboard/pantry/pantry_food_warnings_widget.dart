import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../food/data/food_controller.dart';
import '../../food/models/food_models.dart';
import '../../food/ui/widgets/food_warning_banner.dart';

class PantryFoodWarningsWidget extends ConsumerWidget {
  const PantryFoodWarningsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final warnings = ref.watch(
      foodControllerProvider.select((state) {
        final all = <FoodWarningOut>[];
        for (final item in state.items) {
          all.addAll(item.warnings);
        }
        return all;
      }),
    );

    if (warnings.isEmpty) return const SizedBox.shrink();

    return FoodWarningBanner(warnings: warnings);
  }
}
