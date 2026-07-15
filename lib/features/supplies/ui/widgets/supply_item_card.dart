import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/supplies_models.dart';
import '../../../../l10n/app_localizations.dart';

class SupplyItemCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isLowStock = item.quantity <= item.lowStockThreshold;

    return Semantics(
      label:
          '${item.name}, ${item.quantity} ${item.unit.name}${isLowStock ? ", low stock" : ""}',
      child: HoomiCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _avatar(item.name, colors),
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
                      Wrap(
                        spacing: HoomiSpacing.sm,
                        runSpacing: HoomiSpacing.xs,
                        children: [
                          if (item.category != null)
                            _pill(item.category!.name, colors.surfaceAlt, colors.inkSoft),
                          if (isLowStock)
                            _pill(
                              l10n.pantrySuppliesLowStockChip,
                              colors.warning.withValues(alpha: 0.12),
                              colors.warning,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<_SupplyAction>(
                  tooltip: l10n.commonMore,
                  onSelected: (value) {
                    switch (value) {
                      case _SupplyAction.edit:
                        onEdit();
                      case _SupplyAction.delete:
                        onDelete();
                      case _SupplyAction.restock:
                        onRestock();
                    }
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: _SupplyAction.restock,
                      child: Row(
                        children: [
                          const Icon(Icons.shopping_cart_outlined, size: 18),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(l10n.suppliesRestockAction),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: _SupplyAction.edit,
                      child: Row(
                        children: [
                          const Icon(Icons.edit_outlined, size: 18),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(l10n.pantrySuppliesEditItemMenu),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: _SupplyAction.delete,
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: colors.danger,
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(
                            l10n.pantrySuppliesDeleteItemMenu,
                            style: TextStyle(color: colors.danger),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _metric(
                    context,
                    l10n.pantrySuppliesQuantityLabel,
                    '${item.quantity} ${item.unit.name}',
                    colors,
                  ),
                ),
                Expanded(
                  child: _metric(
                    context,
                    l10n.pantrySuppliesLocationLabel,
                    item.location?.name ?? '—',
                    colors,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: _metric(
                    context,
                    l10n.pantrySuppliesPriceLabel,
                    _formatPrice(item.price),
                    colors,
                  ),
                ),
                Expanded(
                  child: _metric(
                    context,
                    l10n.pantrySuppliesExpiryLabel,
                    _formatExpiry(item.expiryDate),
                    colors,
                    accentExpiry: _isExpiringSoon(item.expiryDate),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _avatar(String name, HoomiColors colors) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Center(
        child: Text(
          name.isNotEmpty ? name[0].toUpperCase() : '?',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: colors.inkSoft,
          ),
        ),
      ),
    );
  }

  Widget _pill(String text, Color bg, Color fg) {
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }

  Widget _metric(
    BuildContext context,
    String label,
    String value,
    HoomiColors colors, {
    bool accentExpiry = false,
  }) {
    final valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: accentExpiry ? colors.warning : null,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 11, color: colors.inkSoft),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: valueStyle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  String _formatPrice(num? price) {
    if (price == null || price == 0) return '—';
    // backend stores cents
    return NumberFormat.simpleCurrency().format(price / 100);
  }

  String _formatExpiry(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    final d = DateTime.tryParse(iso);
    if (d == null) return '—';
    return DateFormat.yMMMd().format(d);
  }

  bool _isExpiringSoon(String? iso) {
    if (iso == null || iso.isEmpty) return false;
    final d = DateTime.tryParse(iso);
    if (d == null) return false;
    final cutoff = DateTime.now().add(const Duration(days: 30));
    return d.isBefore(cutoff);
  }
}

enum _SupplyAction { restock, edit, delete }