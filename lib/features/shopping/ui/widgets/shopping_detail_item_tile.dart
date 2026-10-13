import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

/// Per-item actions from the row's overflow menu.
enum ShoppingDetailItemAction { edit, recordPrice, move, photo, delete }

/// One row of the shopping list detail: tap anywhere to check / uncheck,
/// swipe towards the start edge to delete, overflow menu for the rest.
class ShoppingDetailItemTile extends StatelessWidget {
  const ShoppingDetailItemTile({
    super.key,
    required this.item,
    required this.index,
    required this.reorderable,
    required this.pending,
    required this.editable,
    required this.onToggle,
    required this.onAction,
  });

  final ShoppingItemOut item;
  final int index;
  final bool reorderable;
  final bool pending;

  /// False on completed / archived lists: the row is read-only.
  final bool editable;
  final VoidCallback onToggle;
  final ValueChanged<ShoppingDetailItemAction> onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final muted = theme.colorScheme.onSurfaceVariant;

    final tile = CheckboxListTile(
      value: item.checked,
      enabled: editable && !pending,
      onChanged: (_) => onToggle(),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.xs,
        HoomiSpacing.xs,
        0,
        HoomiSpacing.xs,
      ),
      title: Text(
        item.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: item.checked ? muted : null,
          decoration: item.checked ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: _ItemMeta(item: item),
      secondary: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pending)
            const Padding(
              padding: EdgeInsetsDirectional.all(HoomiSpacing.sm),
              child: SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          if (editable)
            PopupMenuButton<ShoppingDetailItemAction>(
              enabled: !pending,
              tooltip: l10n.shoppingItemMoreActions(item.name),
              onSelected: onAction,
              itemBuilder: (_) => [
                _menuItem(
                  ShoppingDetailItemAction.edit,
                  Icons.edit_outlined,
                  l10n.shoppingItemMenuEdit,
                ),
                _menuItem(
                  ShoppingDetailItemAction.recordPrice,
                  Icons.payments_outlined,
                  l10n.shoppingItemMenuRecordPrice,
                ),
                _menuItem(
                  ShoppingDetailItemAction.move,
                  Icons.drive_file_move_outline,
                  l10n.shoppingItemMenuMove,
                ),
                _menuItem(
                  ShoppingDetailItemAction.photo,
                  Icons.photo_camera_outlined,
                  l10n.shoppingItemMenuPhoto,
                ),
                const PopupMenuDivider(),
                _menuItem(
                  ShoppingDetailItemAction.delete,
                  Icons.delete_outline,
                  l10n.shoppingItemMenuDelete,
                  color: theme.colorScheme.error,
                ),
              ],
            ),
          if (reorderable)
            ReorderableDragStartListener(
              index: index,
              child: Tooltip(
                message: l10n.shoppingReorderItem,
                child: const SizedBox.square(
                  dimension: 48,
                  child: Icon(Icons.drag_indicator),
                ),
              ),
            ),
        ],
      ),
    );

    if (!editable) return tile;

    return Dismissible(
      key: ValueKey('dismiss-${item.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async => !pending,
      // The delete handler removes the item from state synchronously
      // (optimistic), so the dismissed row leaves the tree on the next build.
      onDismissed: (_) => onAction(ShoppingDetailItemAction.delete),
      background: const SizedBox.shrink(),
      secondaryBackground: ColoredBox(
        color: theme.colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: HoomiSpacing.lg,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                l10n.shoppingActionDelete,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Icon(
                Icons.delete_outline,
                color: theme.colorScheme.onErrorContainer,
              ),
            ],
          ),
        ),
      ),
      child: tile,
    );
  }

  PopupMenuItem<ShoppingDetailItemAction> _menuItem(
    ShoppingDetailItemAction action,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return PopupMenuItem(
      value: action,
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: color == null ? null : TextStyle(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Quantity, price, notes and link / photo markers under the item name.
class _ItemMeta extends ConsumerWidget {
  const _ItemMeta({required this.item});

  final ShoppingItemOut item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(shoppingCurrencyProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final style = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final iconColor = theme.colorScheme.onSurfaceVariant;
    final price = item.actualPrice > 0
        ? l10n.shoppingItemPricePaid(
            formatShoppingMinorAmount(
              context,
              item.actualPrice,
              currency: currency,
            ),
          )
        : item.estimatedPrice > 0
        ? l10n.shoppingItemPriceEstimate(
            formatShoppingMinorAmount(
              context,
              item.estimatedPrice,
              currency: currency,
            ),
          )
        : null;
    final linked = item.foodItem != null || item.suppliesItem != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              shoppingQuantityLabel(
                l10n,
                item.actualQuantity ?? item.quantity,
                item.unit,
              ),
              style: style,
            ),
            if (price != null) Text(price, style: style),
            if (linked)
              Semantics(
                label: l10n.shoppingItemLinkedSemantics,
                child: Tooltip(
                  message: l10n.shoppingItemLinkedSemantics,
                  child: Icon(Icons.link, size: 16, color: iconColor),
                ),
              ),
            if (item.photoPath.isNotEmpty)
              Semantics(
                label: l10n.shoppingItemHasPhotoSemantics,
                child: Tooltip(
                  message: l10n.shoppingItemHasPhotoSemantics,
                  child: Icon(Icons.photo_outlined, size: 16, color: iconColor),
                ),
              ),
          ],
        ),
        if (item.notes.isNotEmpty)
          Text(
            item.notes,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }
}
