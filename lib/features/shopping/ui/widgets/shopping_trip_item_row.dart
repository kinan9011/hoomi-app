import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class ShoppingTripItemRow extends StatelessWidget {
  const ShoppingTripItemRow({
    super.key,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
    required this.onToggle,
  });

  final String name;
  final int quantity;
  final String unit;
  final bool checked;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '$name, ${checked ? 'checked' : 'unchecked'}',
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
                  value: checked,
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
                        name,
                        style: textTheme.titleLarge?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          decoration: checked
                              ? TextDecoration.lineThrough
                              : null,
                          color: checked ? colors.inkMuted : colors.ink,
                        ),
                      ),
                      if (quantity > 0)
                        Text(
                          '$quantity $unit',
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
