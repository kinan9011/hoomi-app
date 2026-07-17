import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/shopping_models.dart';

class ShoppingListCard extends ConsumerWidget {
  const ShoppingListCard({super.key, required this.list, this.onTap});
  final ShoppingListOut list;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    
    final progress = list.itemCount == 0
        ? 0.0
        : list.checkedCount / list.itemCount;

    final statusColor = switch (list.status) {
      ShoppingListStatus.active => colors.success,
      ShoppingListStatus.completed => colors.info,
      ShoppingListStatus.archived => colors.inkMuted,
    };
    final statusLabel = switch (list.status) {
      ShoppingListStatus.active => l10n.shoppingListTabActive,
      ShoppingListStatus.completed => l10n.shoppingListTabCompleted,
      ShoppingListStatus.archived => l10n.shoppingListTabArchived,
    };

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.md),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: InkWell(
        onTap: onTap,
        hoverColor: colors.surfaceAlt.withValues(alpha: 0.5),
        focusColor: colors.surfaceAlt.withValues(alpha: 0.5),
        child: Padding(
          padding: EdgeInsets.all(density.cardPad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      list.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
              if (list.description.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  list.description,
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: HoomiSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.xs),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: colors.surfaceAlt,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  Text(
                    '${list.checkedCount} / ${list.itemCount}',
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  if (list.budget > 0)
                    Text(
                      l10n.shoppingBudgetPrefix((list.budget / 100).toStringAsFixed(0)),
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  const Spacer(),
                  Icon(Icons.chevron_right, color: colors.inkMuted),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
