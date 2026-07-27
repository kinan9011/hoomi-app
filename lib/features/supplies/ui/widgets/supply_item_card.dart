import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_formatters.dart';

class SupplyItemCard extends StatelessWidget {
  const SupplyItemCard({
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
    final l10n = AppLocalizations.of(context)!;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final quantity = formatSupplyQuantity(context, item.quantity);
    final unit = l10n.foodUnitName(item.unit.name);

    return AbsorbPointer(
      absorbing: isBusy,
      child: HoomiCard(
        onTap: onTap,
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ItemIcon(icon: item.icon, name: item.name),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (item.category != null)
                        _MetaPill(
                          icon: Icons.category_outlined,
                          label: item.category!.name,
                        ),
                      if (item.location != null)
                        _MetaPill(
                          icon: Icons.place_outlined,
                          label: item.location!.name,
                        ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        l10n.pantrySuppliesQuantityWithUnit(quantity, unit),
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: isLowStock ? colors.warning : colors.inkSoft,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (isLowStock)
                        _StatusPill(
                          icon: Icons.warning_amber_rounded,
                          label: l10n.pantrySuppliesLowStockChip,
                          foreground: colors.warning,
                        ),
                      _ExpiryPill(expiryIso: item.expiryDate),
                    ],
                  ),
                ],
              ),
            ),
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
                icon: const Icon(Icons.more_vert),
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
                    child: _MenuRow(
                      icon: Icons.add_box_outlined,
                      label: l10n.suppliesRestockAction,
                      color: colors.success,
                    ),
                  ),
                  PopupMenuItem(
                    value: _SupplyAction.edit,
                    child: _MenuRow(
                      icon: Icons.edit_outlined,
                      label: l10n.pantrySuppliesEditItemMenu,
                    ),
                  ),
                  PopupMenuItem(
                    value: _SupplyAction.delete,
                    child: _MenuRow(
                      icon: Icons.delete_outline,
                      label: l10n.pantrySuppliesDeleteItemMenu,
                      color: colors.danger,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ItemIcon extends StatelessWidget {
  const _ItemIcon({required this.icon, required this.name});

  final String icon;
  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hasIcon = icon.isNotEmpty;
    final Widget content;
    if (hasIcon) {
      content = Text(icon, style: const TextStyle(fontSize: 26));
    } else if (name.isNotEmpty) {
      content = Text(
        name.characters.first.toUpperCase(),
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: colors.inkSoft,
        ),
      );
    } else {
      content = Icon(Icons.inventory_2_outlined, color: colors.inkSoft);
    }

    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: content,
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 180),
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.label,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: label,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: foreground.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpiryPill extends StatelessWidget {
  const _ExpiryPill({required this.expiryIso});

  final String? expiryIso;

  @override
  Widget build(BuildContext context) {
    final iso = expiryIso;
    if (iso == null || iso.isEmpty) return const SizedBox.shrink();
    final expiry = DateTime.tryParse(iso);
    if (expiry == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final today = DateUtils.dateOnly(DateTime.now());
    final date = DateUtils.dateOnly(expiry);
    final days = date.difference(today).inDays;

    final String label;
    final Color foreground;
    if (days < 0) {
      label = l10n.foodBatchExpired;
      foreground = colors.danger;
    } else if (days == 0) {
      label = l10n.foodBatchExpiresToday;
      foreground = colors.warning;
    } else if (days == 1) {
      label = l10n.foodBatchExpiresTomorrow;
      foreground = colors.warning;
    } else if (days <= 30) {
      label = l10n.foodBatchExpiresInDays(days);
      foreground = colors.warning;
    } else {
      label = l10n.foodBatchExpiresOn(formatSupplyShortDate(context, expiry));
      foreground = colors.success;
    }

    return _StatusPill(
      icon: Icons.event_outlined,
      label: label,
      foreground: foreground,
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? Theme.of(context).colorScheme.onSurface;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(label, style: TextStyle(color: foreground)),
          ),
        ],
      ),
    );
  }
}

enum _SupplyAction { restock, edit, delete }
