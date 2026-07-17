import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/food_expiry_stats_provider.dart';

class FoodExpiryStatsChip extends ConsumerWidget {
  const FoodExpiryStatsChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(foodExpiryStatsProvider);
    final stats = async.valueOrNull;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Text(
            'Expired: ${stats?.expiredCount ?? 0}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.red,
            ),
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: Colors.amber.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Text(
            'Soon: ${stats?.expiringSoonCount ?? 0}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.amber,
            ),
          ),
        ),
      ],
    );
  }
}
