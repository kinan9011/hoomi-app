import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';

class SupplyItemCard extends ConsumerWidget {
  const SupplyItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
  });

  final SupplyItemOut item;
  final VoidCallback onTap;
  final VoidCallback onRestock;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isLowStock = item.quantity <= item.lowStockThreshold;
    final hasIcon = item.icon.isNotEmpty;

    return Semantics(
      label:
          '${item.name}, ${item.quantity} ${item.unit.name}${isLowStock ? ", low stock" : ""}',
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
                      Expanded(
                        child: Text(
                          item.name,
                          style: Theme.of(context).textTheme.titleLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (item.location != null)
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
                  const SizedBox(height: HoomiSpacing.xs),
                  Row(
                    children: [
                      _categoryBadge(item.category?.name, colors),
                      if (isLowStock) ...[
                        const SizedBox(width: HoomiSpacing.xs),
                        _lowStockBadge(l10n, colors),
                      ],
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
                  _expiryChip(item.expiryDate, l10n, colors),
                ],
              ),
            ),
            PopupMenuButton<_SupplyAction>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                switch (value) {
                  case _SupplyAction.restock:
                    onRestock();
                  case _SupplyAction.edit:
                    onEdit();
                  case _SupplyAction.delete:
                    onDelete();
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _SupplyAction.restock,
                  child: ListTile(
                    leading: const Icon(Icons.shopping_cart_outlined),
                    title: Text(l10n.suppliesRestockAction),
                    dense: true,
                  ),
                ),
                PopupMenuItem(
                  value: _SupplyAction.edit,
                  child: ListTile(
                    leading: const Icon(Icons.edit_outlined),
                    title: Text(l10n.pantrySuppliesEditItemMenu),
                    dense: true,
                  ),
                ),
                PopupMenuItem(
                  value: _SupplyAction.delete,
                  child: ListTile(
                    leading: Icon(
                      Icons.delete_outline,
                      color: colors.danger,
                    ),
                    title: Text(
                      l10n.pantrySuppliesDeleteItemMenu,
                      style: TextStyle(color: colors.danger),
                    ),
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

Widget _lowStockBadge(AppLocalizations l10n, HoomiColors colors) {
  return Container(
    decoration: BoxDecoration(
      color: colors.warning.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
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

Widget _expiryChip(String? expiryIso, AppLocalizations l10n, HoomiColors colors) {
  if (expiryIso == null || expiryIso.isEmpty) {
    return const SizedBox.shrink();
  }
  final expiry = DateTime.tryParse(expiryIso);
  if (expiry == null) return const SizedBox.shrink();
  final today = DateUtils.dateOnly(DateTime.now());
  final daysUntilExpiry =
      DateUtils.dateOnly(expiry).difference(today).inDays;

  final String label;
  final Color bg;
  if (daysUntilExpiry < 0) {
    label = 'Expired';
    bg = colors.danger;
  } else if (daysUntilExpiry <= 30) {
    label = 'Expires in ${daysUntilExpiry}d';
    bg = colors.warning;
  } else {
    label = 'Expires ${DateFormat('MMM d').format(expiry)}';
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

enum _SupplyAction { restock, edit, delete }