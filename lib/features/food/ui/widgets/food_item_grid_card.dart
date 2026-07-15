import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/food_models.dart';

class FoodItemGridCard extends StatelessWidget {
  const FoodItemGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback onMarkConsumed;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hasIcon = item.icon.isNotEmpty;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusXs),
                    ),
                    child: Text(
                      hasIcon ? item.icon : '\u{1F37D}',
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, size: 18),
                    onSelected: (v) {
                      if (v == 'consume') onMarkConsumed();
                      if (v == 'delete') onDelete();
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'consume',
                        child: ListTile(
                          leading: Icon(Icons.check),
                          title: Text('Mark consumed'),
                          dense: true,
                        ),
                      ),
                      PopupMenuItem(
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
              const SizedBox(height: 8),
              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              if (item.category != null)
                Text(
                  item.category!.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              const Spacer(),
              Text(
                '${item.quantity} ${item.unit.name}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (item.expiryDate != null)
                Text(
                  'Exp ${item.expiryDate!.toIso8601String().substring(0, 10)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}