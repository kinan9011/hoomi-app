import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/supplies_models.dart';
import '../../../../l10n/app_localizations.dart';

class SupplyItemCard extends ConsumerWidget {
  const SupplyItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRestock,
  });

  final SupplyItemOut item;
  final VoidCallback onTap;
  final VoidCallback onRestock;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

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
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Center(
                child: Text(
                  item.name.isNotEmpty ? item.name[0].toUpperCase() : '?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: colors.inkSoft,
                  ),
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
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
                  _lowStockChip(
                    item.quantity < item.lowStockThreshold,
                    l10n,
                    colors,
                  ),
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            IconButton(
              icon: const Icon(Icons.shopping_cart_outlined),
              tooltip: l10n.suppliesRestockAction,
              onPressed: onRestock,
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

Widget _lowStockChip(bool isLowStock, AppLocalizations l10n, HoomiColors colors) {
  if (!isLowStock) return const SizedBox.shrink();
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: colors.warning.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(
      l10n.pantrySuppliesLowStockChip,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colors.warning,
      ),
    ),
  );
}
