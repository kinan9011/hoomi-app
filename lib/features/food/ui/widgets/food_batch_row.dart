import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/food_models.dart';

class FoodBatchRow extends StatelessWidget {
  const FoodBatchRow({
    super.key,
    required this.batch,
    required this.unitName,
    required this.onConsume,
  });

  final FoodItemBatchOut batch;
  final String unitName;
  final VoidCallback onConsume;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isConsumed = batch.consumedAt != null;

    return Opacity(
      opacity: isConsumed ? 0.6 : 1.0,
      child: HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  batch.batchNumber.isEmpty ? 'Batch' : batch.batchNumber,
                  style: textTheme.titleMedium,
                ),
                const Spacer(),
                Text(
                  '${batch.quantity} $unitName',
                  style: textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Row(
              children: [
                _expiryChip(batch.expiryDate, colors),
                const Spacer(),
                if (batch.price != null)
                  Text(
                    NumberFormat.simpleCurrency().format(batch.price),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
              ],
            ),
            if (isConsumed) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                'Consumed',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
              ),
            ] else ...[
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  const Spacer(),
                  SizedBox(
                    height: 44,
                    child: TextButton(
                      onPressed: onConsume,
                      child: Text(
                        'Consume',
                        style: TextStyle(color: colors.accent),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Widget _expiryChip(DateTime? expiryDate, HoomiColors colors) {
  if (expiryDate == null) return const SizedBox.shrink();
  final today = DateUtils.dateOnly(DateTime.now());
  final expiry = DateUtils.dateOnly(expiryDate);
  final daysUntilExpiry = expiry.difference(today).inDays;
  final String label;
  final Color bg;
  if (daysUntilExpiry < 0) {
    label = 'Expired';
    bg = colors.danger;
  } else if (daysUntilExpiry <= 7) {
    label = 'Expires in ${daysUntilExpiry}d';
    bg = colors.warning;
  } else {
    label = 'Expires ${DateFormat('MMM d').format(expiryDate)}';
    bg = colors.success;
  }
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: bg.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: bg,
      ),
    ),
  );
}
