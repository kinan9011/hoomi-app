import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingListCard extends ConsumerWidget {
  const ShoppingListCard({super.key, required this.list, this.onTap});

  final ShoppingListOut list;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;
    final progress = list.itemCount == 0
        ? 0.0
        : (list.checkedCount / list.itemCount).clamp(0.0, 1.0);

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

    return Semantics(
      button: onTap != null,
      label: l10n.shoppingListCardSemantics(
        list.name,
        statusLabel,
        list.checkedCount,
        list.itemCount,
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        child: InkWell(
          onTap: onTap,
          hoverColor: theme.colorScheme.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
          focusColor: theme.colorScheme.surfaceContainerHighest.withValues(
            alpha: 0.55,
          ),
          child: Padding(
            padding: EdgeInsets.all(density.cardPad),
            child: ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          list.name,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      _StatusPill(label: statusLabel, color: statusColor),
                    ],
                  ),
                  if (list.description.isNotEmpty) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      list.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.inkMuted,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          l10n.shoppingHeaderCheckedCount(
                            list.checkedCount,
                            list.itemCount,
                          ),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.inkMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (list.budget > 0) ...[
                        const SizedBox(width: HoomiSpacing.sm),
                        Flexible(
                          child: Text(
                            l10n.shoppingBudgetPrefix(
                              formatShoppingMinorAmount(context, list.budget),
                            ),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.inkMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      const Spacer(),
                      Icon(
                        shoppingForwardIcon(context),
                        color: colors.inkMuted,
                      ),
                    ],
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

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.26)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}