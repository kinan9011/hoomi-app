import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemDetailHeader extends StatelessWidget {
  const ItemDetailHeader({
    super.key,
    required this.item,
    required this.onBack,
    required this.onShare,
    this.onEdit,
    this.onDelete,
  });

  final ItemDetail item;
  final VoidCallback onBack;
  final VoidCallback onShare;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currency = NumberFormat.simpleCurrency(locale: locale);
    final value = item.insuranceValue ?? item.purchasePrice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: l10n.itemBackToInventory,
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back),
            ),
            const Spacer(),
            IconButton(
              tooltip: l10n.itemShareTooltip,
              onPressed: onShare,
              icon: const Icon(Icons.share_outlined),
            ),
            if (onEdit != null)
              IconButton(
                tooltip: l10n.itemEditTooltip,
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
            if (onDelete != null)
              IconButton(
                tooltip: l10n.itemDeleteTooltip,
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        HoomiCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  Chip(label: Text(l10n.itemQuantityChip(item.quantity))),
                  Chip(
                    label: Text(
                      value == null
                          ? l10n.itemDetailsNoValue
                          : currency.format(value),
                    ),
                  ),
                  if ((item.condition ?? '').isNotEmpty)
                    Chip(label: Text(item.condition!)),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(item.location?.name ?? l10n.itemDetailsNoLocation),
              if (item.assetId.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(l10n.itemAssetId(item.assetId)),
              ],
              if (item.tags.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: item.tags
                      .map((tag) => Chip(label: Text(tag.name)))
                      .toList(growable: false),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
