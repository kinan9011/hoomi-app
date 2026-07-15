import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/food_models.dart';

class FoodItemCard extends ConsumerWidget {
  const FoodItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.onMarkConsumed,
    this.onDelete,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback? onMarkConsumed;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hasIcon = item.icon.isNotEmpty;

    return Semantics(
      label: '${item.name}, ${item.quantity} ${item.unit.name}',
      child: HoomiCard(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: hasIcon
                  ? Text(item.icon, style: const TextStyle(fontSize: 26))
                  : Text(
                      item.name.isNotEmpty ? item.name[0].toUpperCase() : '?',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: colors.inkSoft,
                      ),
                    ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    item.location!.name,
                    textAlign: TextAlign.end,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colors.inkSoft),
                  ),
              ],
              ),
                  Row(
                    children: [
                      _categoryBadge(item.category?.name, colors),
                      const Spacer(),
                      Text(
                        '${item.quantity} ${item.unit.name}',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: colors.inkSoft),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  _expiryChip(item.expiryDate, colors),
                ],
              ),
            ),
            if (onMarkConsumed != null || onDelete != null)
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (v) {
                  if (v == 'consume') onMarkConsumed?.call();
                  if (v == 'delete') onDelete?.call();
                },
                itemBuilder: (_) => [
                  if (onMarkConsumed != null)
                    const PopupMenuItem(
                      value: 'consume',
                      child: ListTile(
                        leading: Icon(Icons.check),
                        title: Text('Mark consumed'),
                        dense: true,
                      ),
                    ),
                  if (onDelete != null)
                    const PopupMenuItem(
                      value: 'delete',
                      child: ListTile(
                        leading: Icon(Icons.delete_outline),
                        title: Text('Delete'),
                        dense: true,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

Widget _categoryBadge(String? name, HoomiColors colors) {
  if (name == null) return const SizedBox.shrink();
  return Container(
    decoration: BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    child: Text(
      name,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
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
