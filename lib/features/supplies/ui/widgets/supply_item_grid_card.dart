import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_formatters.dart';
import 'supplies_one_ui.dart';

class SupplyItemGridCard extends StatelessWidget {
  const SupplyItemGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
    this.isBusy = false,
  });

  final SupplyItemOut item;
  final VoidCallback onTap;
  final VoidCallback onRestock;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final quantity = formatSupplyQuantity(context, item.quantity);
    final cardRadius = MediaQuery.sizeOf(context).width < 600
        ? SuppliesOneUi.focusBlockRadius
        : SuppliesOneUi.mediumGridRadius;
    final unit = l10n.foodUnitName(item.unit.name);

    return Material(
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isBusy ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GridIcon(icon: item.icon, name: item.name),
                  const Spacer(),
                  if (isBusy)
                    const Padding(
                      padding: EdgeInsets.all(HoomiSpacing.sm),
                      child: SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  else
                    PopupMenuButton<_SupplyAction>(
                      tooltip: l10n.actions,
                      icon: Icon(Icons.more_horiz, color: colors.inkMuted),
                      onSelected: (value) {
                        switch (value) {
                          case _SupplyAction.restock:
                            onRestock();
                            break;
                          case _SupplyAction.edit:
                            onEdit();
                            break;
                          case _SupplyAction.delete:
                            onDelete();
                            break;
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: _SupplyAction.restock,
                          child: _GridMenuRow(
                            icon: Icons.add_box_outlined,
                            label: l10n.suppliesRestockAction,
                            color: colors.success,
                          ),
                        ),
                        PopupMenuItem(
                          value: _SupplyAction.edit,
                          child: _GridMenuRow(
                            icon: Icons.edit_outlined,
                            label: l10n.pantrySuppliesEditItemMenu,
                          ),
                        ),
                        PopupMenuItem(
                          value: _SupplyAction.delete,
                          child: _GridMenuRow(
                            icon: Icons.delete_outline,
                            label: l10n.pantrySuppliesDeleteItemMenu,
                            color: colors.danger,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: SuppliesOneUi.mainList(
                  context,
                )?.copyWith(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              if (item.category != null)
                Text(
                  item.category!.name,
                  style: SuppliesOneUi.subList(
                    context,
                  )?.copyWith(color: colors.inkMuted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              const Spacer(),
              if (item.location != null) ...[
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: Text(
                        item.location!.name,
                        style: SuppliesOneUi.subList(
                          context,
                        )?.copyWith(color: colors.inkSoft),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.pantrySuppliesQuantityWithUnit(quantity, unit),
                    style: SuppliesOneUi.body(context)?.copyWith(
                      color: isLowStock ? colors.warning : colors.ink,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (isLowStock)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          size: 16,
                          color: colors.warning,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.pantrySuppliesLowStockChip,
                          style: SuppliesOneUi.subList(context)?.copyWith(
                            color: colors.warning,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              if (item.expiryDate != null) ...[
                const SizedBox(height: HoomiSpacing.xs),
                _ExpiryLine(expiryIso: item.expiryDate!),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GridIcon extends StatelessWidget {
  const _GridIcon({required this.icon, required this.name});

  final String icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final Widget content;
    if (icon.isNotEmpty) {
      content = Text(icon, style: const TextStyle(fontSize: 26));
    } else if (name.isNotEmpty) {
      content = Text(
        name.characters.first.toUpperCase(),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: colors.inkSoft,
        ),
      );
    } else {
      content = Icon(Icons.inventory_2_outlined, color: colors.inkSoft);
    }

    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(
          SuppliesOneUi.compactThumbnailRadius,
        ),
      ),
      child: content,
    );
  }
}

class _ExpiryLine extends StatelessWidget {
  const _ExpiryLine({required this.expiryIso});

  final String expiryIso;

  @override
  Widget build(BuildContext context) {
    final date = DateTime.tryParse(expiryIso);
    if (date == null) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      children: [
        Icon(Icons.event_outlined, size: 15, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            formatSupplyDate(context, date),
            style: SuppliesOneUi.subList(
              context,
            )?.copyWith(color: colors.inkMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _GridMenuRow extends StatelessWidget {
  const _GridMenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? Theme.of(context).colorScheme.onSurface;
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: SuppliesOneUi.minimumTouchTarget,
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: SuppliesOneUi.body(context)?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

enum _SupplyAction { restock, edit, delete }
