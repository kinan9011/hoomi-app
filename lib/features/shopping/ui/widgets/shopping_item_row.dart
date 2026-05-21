import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

class ShoppingItemRow extends StatelessWidget {
  const ShoppingItemRow({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onDelete,
  });

  final ShoppingItemOut item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isChecked = item.status == ShoppingItemStatus.checked;

    return Semantics(
      label: '${item.name}, ${isChecked ? 'checked' : 'unchecked'}',
      child: Card(
        color: colors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            children: [
              Checkbox(
                value: isChecked,
                activeColor: colors.success,
                onChanged: (_) => onToggle(),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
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
                      '${item.quantity} ${item.unit.name}',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.linkedFoodItemId != null ||
                  item.linkedSupplyItemId != null)
                Icon(Icons.link_outlined, size: 16, color: colors.info),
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
    );
  }
}
