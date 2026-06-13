import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../food/data/food_controller.dart';
import '../../../food/ui/widgets/food_expiry_alert_row.dart';

class PantryExpiryWidget extends ConsumerWidget {
  const PantryExpiryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(foodControllerProvider);

    final now = DateTime.now();
    final expiring = (state.items
            .where((i) {
              final expiry = i.expiryDate;
              return expiry != null && expiry.difference(now).inDays <= 7;
            })
            .toList()
          ..sort(
            (a, b) => (a.expiryDate ?? DateTime(0))
                .compareTo(b.expiryDate ?? DateTime(0)),
          ))
        .take(3)
        .toList();

    if (expiring.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: const Center(
          child: Text('No items expiring soon'),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in expiring)
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: FoodExpiryAlertRow(
              item: item,
              onTap: () => context.push(AppRoutes.pantryFood),
            ),
          ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => context.push(AppRoutes.pantryFood),
            child: const Text('See all'),
          ),
        ),
      ],
    );
  }
}
