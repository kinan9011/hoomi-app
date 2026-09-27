import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../items/models/item_models.dart' show ItemSummary;

class AnalyticsItemRow extends StatelessWidget {
  const AnalyticsItemRow({
    super.key,
    required this.item,
    required this.subtitle,
    int? rank,
    Widget? trailing,
  }) : _rank = rank,
       _trailing = trailing;

  final ItemSummary item;
  final String subtitle;
  final int? _rank;
  final Widget? _trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: InkWell(
        onTap: () => context.push(Routes.itemsDetail_(id: item.id)),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              if (_rank != null) ...[
                SizedBox(
                  width: 24,
                  child: Text(
                    '$_rank',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
              ],
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: const Icon(Icons.inventory_2_outlined),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              _trailing ??
                  Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
