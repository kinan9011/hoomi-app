import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingItemRow extends StatelessWidget {
  const ShoppingItemRow({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
    this.onEdit,
    this.onMove,
    this.onPhoto,
  });

  final ShoppingItemOut item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onMove;
  final VoidCallback? onPhoto;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final isChecked = item.status == ShoppingItemStatus.checked;

    final subtitleParts = ['${item.quantity} ${item.unit.name}'];
    if (item.estimatedPrice != null && !isChecked) {
      subtitleParts.add('Est. ${item.estimatedPrice}');
    } else if (item.actualPrice != null && isChecked) {
      subtitleParts.add('Paid ${item.actualPrice}');
    }

    return Semantics(
      label: '${item.name}, ${isChecked ? 'checked' : 'unchecked'}',
      button: true,
      child: Card(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Checkbox(
                  value: isChecked,
                  activeColor: colors.success,
                  onChanged: (_) => onToggle(),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Semantics(
                    label: l10n.semanticsOpenShoppingItem,
                    button: true,
                    child: InkWell(
                      onTap: onEdit,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusMd),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.xs,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              item.name,
                              style: textTheme.titleLarge?.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                decoration:
                                    isChecked ? TextDecoration.lineThrough : null,
                                color: isChecked ? colors.inkMuted : colors.ink,
                              ),
                            ),
                            Text(
                              subtitleParts.join(' · '),
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 13,
                                color: colors.inkSoft,
                              ),
                            ),
                            if (item.stores.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 4,
                                runSpacing: 4,
                                children: item.stores
                                    .map(
                                      (store) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.surfaceAlt,
                                          borderRadius: BorderRadius.circular(
                                              HoomiSpacing.radiusXs),
                                        ),
                                        child: Text(
                                          store.name,
                                          style: textTheme.bodySmall?.copyWith(
                                            fontSize: 10,
                                            color: colors.inkMuted,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (item.category != null && item.category!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: item.category == 'food'
                            ? colors.success.withValues(alpha: 0.12)
                            : colors.info.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(HoomiSpacing.radiusXs),
                      ),
                      child: Text(
                        item.category!,
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: item.category == 'food'
                              ? colors.success
                              : colors.info,
                        ),
                      ),
                    ),
                  ),
                if (item.notes != null && item.notes!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Tooltip(
                      message: item.notes!,
                      child: Icon(Icons.notes_outlined,
                          size: 16, color: colors.inkMuted),
                    ),
                  ),
                if (item.linkedFoodItemId != null ||
                    item.linkedSupplyItemId != null)
                  Icon(Icons.link_outlined, size: 16, color: colors.info),
                if (onPhoto != null)
                  IconButton(
                    icon: const Icon(Icons.image_outlined),
                    tooltip: 'Photo',
                    onPressed: onPhoto,
                    iconSize: 20,
                  ),
                if (onMove != null)
                  IconButton(
                    icon: const Icon(Icons.drive_file_move_outlined),
                    tooltip: 'Move to list',
                    onPressed: onMove,
                    iconSize: 20,
                  ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Remove item',
                  onPressed: onDelete,
                  iconSize: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
