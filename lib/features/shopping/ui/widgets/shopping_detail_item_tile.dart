import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

/// Per-item actions from the row's overflow menu.
enum ShoppingDetailItemAction { edit, recordPrice, move, photo, delete }

/// The design's 30 px rounded check (`hoomi-screens2.jsx:82`): an accent
/// square with a tick when [checked], an outlined one otherwise.
class ShoppingCheckBox extends StatelessWidget {
  const ShoppingCheckBox({super.key, required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: checked ? g.accent : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: checked ? null : Border.all(color: g.inkMuted, width: 2.5),
      ),
      child: checked
          ? Icon(Icons.check_rounded, size: 22, color: g.accentInk)
          : null,
    );
  }
}

/// One `Check` row of the shopping list (`hoomi-screens2.jsx:80`): tap
/// anywhere to check / uncheck, swipe towards the start edge to delete,
/// overflow menu for the rest. Checked rows are struck through.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final canToggle = editable && !pending;

    // One node: checkbox state + name, quantity, price and markers.
    final check = MergeSemantics(
      child: Semantics(
        checked: item.checked,
        enabled: canToggle,
        child: InkWell(
          onTap: canToggle ? onToggle : null,
          borderRadius: BorderRadius.circular(14),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 58),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 8),
              // The quantity is capped at 40 % of the row and wraps, so a
              // long unit at 2x text on a 320 px phone (Arabic "1 قطعة")
              // cannot push the row past its edge; the name keeps the rest.
              child: LayoutBuilder(
                builder: (context, box) => Row(
                  children: [
                    ShoppingCheckBox(checked: item.checked),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:
                                hText(
                                  context,
                                  16.5,
                                  weight: FontWeight.w700,
                                  color: item.checked ? g.inkMuted : g.ink,
                                ).copyWith(
                                  decoration: item.checked
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                          ),
                          _ItemMeta(item: item),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: box.maxWidth * 0.4),
                      child: Text(
                        shoppingQuantityLabel(
                          l10n,
                          item.actualQuantity ?? item.quantity,
                          item.unit,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: hText(
                          context,
                          14,
                          weight: FontWeight.w600,
                          color: g.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final row = Row(
      children: [
        Expanded(child: check),
        if (pending)
          const Padding(
            padding: EdgeInsetsDirectional.all(8),
            child: SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        if (editable)
          PopupMenuButton<ShoppingDetailItemAction>(
            enabled: !pending,
            tooltip: l10n.shoppingItemMoreActions(item.name),
            icon: Icon(Icons.more_horiz_rounded, color: g.inkMuted),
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
                color: g.danger.fg,
              ),
            ],
          ),
        if (reorderable)
          ReorderableDragStartListener(
            index: index,
            child: Tooltip(
              message: l10n.shoppingReorderItem,
              child: SizedBox.square(
                dimension: 48,
                child: Icon(Icons.drag_indicator, color: g.inkMuted),
              ),
            ),
          ),
      ],
    );

    if (!editable) return row;

    return Dismissible(
      key: ValueKey('dismiss-${item.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async => !pending,
      // The delete handler removes the item from state synchronously
      // (optimistic), so the dismissed row leaves the tree on the next build.
      onDismissed: (_) => onAction(ShoppingDetailItemAction.delete),
      background: const SizedBox.shrink(),
      secondaryBackground: ColoredBox(
        color: g.danger.bg,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                l10n.shoppingActionDelete,
                style: hText(
                  context,
                  14,
                  weight: FontWeight.w700,
                  color: g.danger.fg,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.delete_outline, color: g.danger.fg),
            ],
          ),
        ),
      ),
      child: row,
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
          const SizedBox(width: 8),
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

/// Price, notes and link / photo markers under the item name.
class _ItemMeta extends ConsumerWidget {
  const _ItemMeta({required this.item});

  final ShoppingItemOut item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(shoppingCurrencyProvider);
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final style = hText(context, 13.5, color: g.inkSoft);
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
    final hasPhoto = item.photoPath.isNotEmpty;
    if (price == null && !linked && !hasPhoto && item.notes.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (price != null || linked || hasPhoto)
          Wrap(
            spacing: 8,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (price != null) Text(price, style: style),
              if (linked)
                Tooltip(
                  message: l10n.shoppingItemLinkedSemantics,
                  child: Icon(Icons.link, size: 16, color: g.inkMuted),
                ),
              if (hasPhoto)
                Tooltip(
                  message: l10n.shoppingItemHasPhotoSemantics,
                  child: Icon(
                    Icons.photo_outlined,
                    size: 16,
                    color: g.inkMuted,
                  ),
                ),
            ],
          ),
        if (item.notes.isNotEmpty)
          Text(
            item.notes,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.copyWith(fontStyle: FontStyle.italic),
          ),
      ],
    );
  }
}
