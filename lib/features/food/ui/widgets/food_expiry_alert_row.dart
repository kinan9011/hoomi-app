import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

class FoodExpiryAlertRow extends StatelessWidget {
  const FoodExpiryAlertRow({
    super.key,
    required this.item,
    required this.onTap,
  });

  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final expiry = FoodExpiryInfo.of(context, item.expiryDate);
    final tone = expiry.tone(context);

    return Semantics(
      button: true,
      label: '${item.name}, ${expiry.label}',
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        onTap: onTap,
        child: ExcludeSemantics(
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(expiry.icon, size: 20, color: tone),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      expiry.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tone,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              // chevron_right mirrors itself in RTL (matchTextDirection).
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
