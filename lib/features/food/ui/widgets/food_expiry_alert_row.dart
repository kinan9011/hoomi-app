import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/food_models.dart';

class FoodExpiryAlertRow extends StatelessWidget {
  const FoodExpiryAlertRow({
    super.key,
    required this.item,
    required this.onTap,
  });

  final FoodItemOut item;
  final VoidCallback onTap;

  ({String label, Color color, IconData icon}) _expiryDetails(
    DateTime? expiryDate,
    HoomiColors colors,
  ) {
    if (expiryDate == null) {
      return (
        label: '',
        color: colors.inkMuted,
        icon: Icons.schedule_outlined,
      );
    }
    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final days = expiry.difference(today).inDays;
    if (days < 0) {
      return (
        label: 'Expired',
        color: colors.danger,
        icon: Icons.schedule_outlined,
      );
    } else if (days <= 7) {
      return (
        label: 'Expires in ${days}d',
        color: colors.warning,
        icon: Icons.schedule_outlined,
      );
    } else {
      return (
        label: 'Expires ${DateFormat('MMM d').format(expiryDate)}',
        color: colors.inkMuted,
        icon: Icons.schedule_outlined,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final details = _expiryDetails(item.expiryDate, colors);

    return SizedBox(
      width: 160,
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(details.icon, size: 20, color: details.color),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (details.label.isNotEmpty)
                    Text(
                      details.label,
                      style: TextStyle(
                        fontSize: 13,
                        color: details.color,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
