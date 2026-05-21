import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

class ShoppingTripItemRow extends StatelessWidget {
  const ShoppingTripItemRow({
    super.key,
    required this.item,
    required this.onToggle,
  });

  final ShoppingTripItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '${item.name}, ${item.checked ? 'checked' : 'unchecked'}',
      button: true,
      child: InkWell(
        onTap: onToggle,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Checkbox(
                  value: item.checked,
                  activeColor: colors.success,
                  onChanged: (_) => onToggle(),
                ),
                const SizedBox(width: HoomiSpacing.md),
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
                          decoration: item.checked
                              ? TextDecoration.lineThrough
                              : null,
                          color:
                              item.checked ? colors.inkMuted : colors.ink,
                        ),
                      ),
                      if (item.quantity > 0)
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
