import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

enum ShoppingListCardAction { archive, restore, delete }

class ShoppingListCard extends ConsumerWidget {
  const ShoppingListCard({
    super.key,
    required this.list,
    this.onTap,
    this.onAction,
    this.fillHeight = false,
  });

  final ShoppingListOut list;
  final VoidCallback? onTap;

  /// Shows an overflow menu with the actions valid for [list]'s status.
  final ValueChanged<ShoppingListCardAction>? onAction;

  /// True when the parent gives the card a fixed height (grid cells); the
  /// progress row is then pinned to the bottom. In a list it sizes to content.
  final bool fillHeight;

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

    final actions = <ShoppingListCardAction>[
      list.status == ShoppingListStatus.archived
          ? ShoppingListCardAction.restore
          : ShoppingListCardAction.archive,
      ShoppingListCardAction.delete,
    ];
    final showMenu = onAction != null;

    final content = Semantics(
      button: onTap != null,
      label: l10n.shoppingListCardSemantics(
        list.name,
        statusLabel,
        list.checkedCount,
        list.itemCount,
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
              mainAxisSize: MainAxisSize.min,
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
                    HoomiStatusPill(label: statusLabel, color: statusColor),
                    // Room for the overflow button stacked on top.
                    if (showMenu) const SizedBox(width: 40),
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
                if (fillHeight)
                  const Spacer()
                else
                  const SizedBox(height: HoomiSpacing.md),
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
                            formatShoppingMinorAmount(
                              context,
                              list.budget,
                              currency: ref.watch(shoppingCurrencyProvider),
                            ),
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
                    Icon(shoppingForwardIcon(context), color: colors.inkMuted),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Stack(
        children: [
          MergeSemantics(child: content),
          if (list.color.isNotEmpty)
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              width: 6,
              child: ColoredBox(color: hexStringToColor(list.color)),
            ),
          if (showMenu)
            PositionedDirectional(
              top: density.cardPad - HoomiSpacing.sm,
              end: HoomiSpacing.xs,
              child: PopupMenuButton<ShoppingListCardAction>(
                tooltip: l10n.shoppingMoreActions,
                icon: Icon(Icons.more_vert, color: colors.inkMuted),
                onSelected: onAction,
                itemBuilder: (context) => [
                  for (final action in actions)
                    PopupMenuItem<ShoppingListCardAction>(
                      value: action,
                      child: _ActionMenuRow(action: action),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionMenuRow extends StatelessWidget {
  const _ActionMenuRow({required this.action});

  final ShoppingListCardAction action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final error = Theme.of(context).colorScheme.error;
    final (icon, label, color) = switch (action) {
      ShoppingListCardAction.archive => (
        Icons.archive_outlined,
        l10n.shoppingArchiveAction,
        null,
      ),
      ShoppingListCardAction.restore => (
        Icons.unarchive_outlined,
        l10n.shoppingRestoreListAction,
        null,
      ),
      ShoppingListCardAction.delete => (
        Icons.delete_outline,
        l10n.shoppingDeleteListAction,
        error,
      ),
    };
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
