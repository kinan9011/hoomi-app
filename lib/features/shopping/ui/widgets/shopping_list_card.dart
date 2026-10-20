import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

enum ShoppingListCardAction { archive, restore, delete }

/// Shopping home list card (`hoomi-details1.jsx:184`): thumb, name, "N to
/// buy", "N of M in the cart" and an `HBar`. A list colour tints the thumb.
class ShoppingListCard extends ConsumerWidget {
  const ShoppingListCard({
    super.key,
    required this.list,
    this.onTap,
    this.onAction,
  });

  final ShoppingListOut list;
  final VoidCallback? onTap;

  /// Shows an overflow menu with the actions valid for [list]'s status.
  final ValueChanged<ShoppingListCardAction>? onAction;

  /// Design hue of the shopping module.
  static const double _hue = 25;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final total = list.itemCount;
    final done = list.checkedCount.clamp(0, total);
    final left = total - done;
    final progress = total == 0 ? 0.0 : done / total;
    final hue = list.color.isEmpty
        ? _hue
        : HSVColor.fromColor(hexStringToColor(list.color)).hue;

    final statusLabel = switch (list.status) {
      ShoppingListStatus.active => l10n.shoppingListTabActive,
      ShoppingListStatus.completed => l10n.shoppingListTabCompleted,
      ShoppingListStatus.archived => l10n.shoppingListTabArchived,
    };
    final sub = [
      if (list.description.isNotEmpty) list.description,
      if (list.budget > 0)
        l10n.shoppingBudgetPrefix(
          formatShoppingMinorAmount(
            context,
            list.budget,
            currency: ref.watch(shoppingCurrencyProvider),
          ),
        ),
    ].join(' · ');

    final actions = <ShoppingListCardAction>[
      list.status == ShoppingListStatus.archived
          ? ShoppingListCardAction.restore
          : ShoppingListCardAction.archive,
      ShoppingListCardAction.delete,
    ];

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            HThumb(icon: Icons.shopping_cart_rounded, hue: hue, size: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    list.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                  if (sub.isNotEmpty)
                    Text(
                      sub,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 13.5, color: g.inkSoft),
                    ),
                ],
              ),
            ),
            if (list.status != ShoppingListStatus.active) ...[
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 120),
                child: HPill(
                  label: statusLabel,
                  tone: list.status == ShoppingListStatus.completed
                      ? HTone.ok
                      : HTone.info,
                ),
              ),
            ],
            // Room for the overflow button stacked on top.
            if (onAction != null) const SizedBox(width: 40),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8,
          runSpacing: 2,
          children: [
            Text(
              left > 0 ? l10n.shopHomeToBuy(left) : l10n.shopHomeAllDone,
              style: hText(context, 14, weight: FontWeight.w700),
            ),
            Text(
              l10n.shopHomeInCart(done, total),
              style: hText(
                context,
                14,
                weight: FontWeight.w700,
                color: g.inkSoft,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        HBar(value: progress, hue: _hue, height: 8),
      ],
    );

    return Stack(
      children: [
        GlassCard(
          onTap: onTap,
          child: Semantics(
            button: onTap != null,
            label: l10n.shoppingListCardSemantics(
              list.name,
              statusLabel,
              list.checkedCount,
              list.itemCount,
            ),
            child: ExcludeSemantics(child: info),
          ),
        ),
        if (onAction != null)
          PositionedDirectional(
            top: 4,
            end: 0,
            child: PopupMenuButton<ShoppingListCardAction>(
              tooltip: l10n.shoppingMoreActions,
              icon: Icon(Icons.more_horiz_rounded, color: g.inkMuted),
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
    );
  }
}

class _ActionMenuRow extends StatelessWidget {
  const _ActionMenuRow({required this.action});

  final ShoppingListCardAction action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final error = context.glass.danger.fg;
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
        const SizedBox(width: 8),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
