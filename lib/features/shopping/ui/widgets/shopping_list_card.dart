import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/pantry/pantry_enums.dart';
import '../../models/shopping_models.dart';

class ShoppingListCard extends ConsumerWidget {
  const ShoppingListCard({
    super.key,
    required this.list,
    required this.onTap,
  });

  final ShoppingListOut list;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final itemCount = list.itemCount > 0 ? list.itemCount : list.items.length;
    final checkedCount = list.itemCount > 0 ? list.checkedCount : list.items.where((i) => i.status == ShoppingItemStatus.checked).length;

    return Semantics(
      label: '${list.name}, ${list.status.name}, $itemCount items',
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Card(
          color: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Padding(
            padding: EdgeInsets.all(density.cardPad),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        list.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (list.description != null &&
                          list.description!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          list.description!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.xs),
                      Row(
                        children: [
                          _StatusChip(status: list.status, colors: colors),
                          const SizedBox(width: HoomiSpacing.xs),
                          Text(
                            '$checkedCount/$itemCount items',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkMuted,
                            ),
                          ),
                          if (itemCount > 0) ...[
                            const SizedBox(width: HoomiSpacing.xs),
                            SizedBox(
                              width: 36,
                              child: LinearProgressIndicator(
                                value: itemCount > 0
                                    ? checkedCount / itemCount
                                    : 0,
                                minHeight: 4,
                                backgroundColor:
                                    colors.surfaceAlt,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    colors.success),
                              ),
                            ),
                          ],
                          if (list.store != null) ...[
                            const SizedBox(width: HoomiSpacing.xs),
                            Icon(
                              Icons.store_outlined,
                              size: 14,
                              color: colors.inkMuted,
                            ),
                            const SizedBox(width: 2),
                            Flexible(
                              child: Text(
                                list.store!.name,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.inkMuted,
                                  fontSize: 12,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ] else if (list.storeId != null) ...[
                            const SizedBox(width: HoomiSpacing.xs),
                            Icon(
                              Icons.store_outlined,
                              size: 14,
                              color: colors.inkMuted,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (list.budget != null)
                      Text(
                        '${list.budget}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    Icon(
                      Icons.chevron_right,
                      color: colors.inkMuted,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status, required this.colors});

  final ShoppingListStatus status;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isActive = status == ShoppingListStatus.active;
    final bg = isActive
        ? colors.success.withValues(alpha: 0.12)
        : colors.surfaceAlt;
    final fg = isActive ? colors.success : colors.inkMuted;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        status.name,
        style: theme.textTheme.bodySmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
