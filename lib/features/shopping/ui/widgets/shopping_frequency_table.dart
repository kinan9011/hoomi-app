import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../models/shopping_models.dart';

/// Table of most-purchased items with purchase counts and intervals.
class ShoppingFrequencyTable extends StatelessWidget {
  const ShoppingFrequencyTable({super.key, required this.frequency});

  final ShoppingFrequencyAnalytics frequency;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (frequency.mostPurchased.isEmpty) {
      return Center(
        child: Text(
          'No frequency data yet.',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: colors.inkMuted,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Column(
      children: frequency.mostPurchased.map((item) {
        return ListTile(
          title: Text(
            item.itemName,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${item.purchaseCount}x',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              if (item.avgIntervalDays != null)
                Text(
                  'every ${item.avgIntervalDays!.round()}d',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: colors.inkMuted,
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
