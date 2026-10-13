import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../items/models/item_models.dart' show ItemSummary;
import 'analytics_chart_utils.dart';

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
    final muted = theme.colorScheme.onSurfaceVariant;

    return MergeSemantics(
      child: InkWell(
        onTap: () => context.push(Routes.itemsDetail_(id: item.id)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) => Row(
                children: [
                  if (_rank != null) ...[
                    SizedBox(
                      // Grows with text scale so "10" never wraps digit by digit.
                      width: scaledChartExtent(context, 24),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '$_rank',
                          maxLines: 1,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: muted,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                  ],
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      size: 20,
                      color: muted,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.name,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle.isNotEmpty) ...[
                          const SizedBox(height: HoomiSpacing.xs / 2),
                          Text(
                            subtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: muted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  // Capped so a wide badge cannot squeeze the name to nothing.
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.4,
                    ),
                    child:
                        _trailing ??
                        Icon(Icons.chevron_right, size: 20, color: muted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
