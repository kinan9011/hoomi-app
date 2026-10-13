import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_formatters.dart';
import '../../../../core/widgets/one_ui.dart';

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
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final lowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final quantity = formatSupplyQuantity(context, item.quantity);
    final unit = l10n.foodUnitName(item.unit.name);

    return Semantics(
      button: true,
      // The name first: screen readers otherwise announced only the stock.
      label:
          '${item.name}, ${l10n.pantrySuppliesQuantityWithUnit(quantity, unit)}',
      child: AbsorbPointer(
        absorbing: isBusy,
        child: Material(
          color: colorScheme.surface,
          child: InkWell(
            onTap: onTap,
            child: Column(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 92),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      HoomiOneUi.internalPadding,
                      14,
                      8,
                      14,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ItemIcon(icon: item.icon, name: item.name),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: HoomiOneUi.mainList(context),
                              ),
                              const SizedBox(height: 5),
                              Wrap(
                                spacing: 12,
                                runSpacing: 4,
                                children: [
                                  if (item.category != null)
                                    _MetaValue(
                                      icon: Icons.category_outlined,
                                      label: item.category!.name,
                                    ),
                                  if (item.location != null)
                                    _MetaValue(
                                      icon: Icons.place_outlined,
                                      label: item.location!.name,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 7),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    l10n.pantrySuppliesQuantityWithUnit(
                                      quantity,
                                      unit,
                                    ),
                                    style: HoomiOneUi.body(context)?.copyWith(
                                      color: lowStock
                                          ? colors.warning
                                          : colorScheme.onSurface,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  if (lowStock)
                                    _StatusLabel(
                                      icon: Icons.warning_amber_rounded,
                                      label: l10n.pantrySuppliesLowStockChip,
                                      tone: colors.warning,
                                    ),
                                  _ExpiryLabel(expiryIso: item.expiryDate),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        if (isBusy)
                          const Padding(
                            padding: EdgeInsets.all(14),
                            child: SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else
                          PopupMenuButton<_SupplyAction>(
                            tooltip: l10n.actions,
                            onSelected: (action) {
                              switch (action) {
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
                                  color: colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  height: 1,
                  indent: 84,
                  color: colorScheme.outlineVariant,
                ),
              ],
            ),
          ),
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
    final colorScheme = Theme.of(context).colorScheme;
    final Widget content;
    if (icon.isNotEmpty) {
      content = Text(icon, style: const TextStyle(fontSize: 26));
    } else if (name.isNotEmpty) {
      content = Text(
        name.characters.first.toUpperCase(),
        style: HoomiOneUi.title(context)?.copyWith(
          color: colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w500,
        ),
      );
    } else {
      content = Icon(
        Icons.inventory_2_outlined,
        color: colorScheme.onPrimaryContainer,
      );
    }

    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(HoomiOneUi.compactThumbnailRadius),
      ),
      child: content,
    );
  }
}

class _MetaValue extends StatelessWidget {
  const _MetaValue({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 4),
        // Flexible: a fixed 190dp box overflowed narrow phones.
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: HoomiOneUi.subList(context)?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

class _StatusLabel extends StatelessWidget {
  const _StatusLabel({
    required this.icon,
    required this.label,
    required this.tone,
  });

  final IconData icon;
  final String label;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: label,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: tone),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: tone, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpiryLabel extends StatelessWidget {
  const _ExpiryLabel({required this.expiryIso});

  final String? expiryIso;

  @override
  Widget build(BuildContext context) {
    final raw = expiryIso;
    if (raw == null || raw.isEmpty) return const SizedBox.shrink();
    final expiry = DateTime.tryParse(raw);
    if (expiry == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final days = DateUtils.dateOnly(
      expiry,
    ).difference(DateUtils.dateOnly(DateTime.now())).inDays;

    final String label;
    final Color tone;
    if (days < 0) {
      label = l10n.foodBatchExpired;
      tone = colors.danger;
    } else if (days == 0) {
      label = l10n.foodBatchExpiresToday;
      tone = colors.warning;
    } else if (days == 1) {
      label = l10n.foodBatchExpiresTomorrow;
      tone = colors.warning;
    } else if (days <= 30) {
      label = l10n.foodBatchExpiresInDays(days);
      tone = colors.warning;
    } else {
      label = l10n.foodBatchExpiresOn(formatSupplyShortDate(context, expiry));
      tone = Theme.of(context).colorScheme.onSurfaceVariant;
    }

    return _StatusLabel(
      icon: days < 0 ? Icons.event_busy_outlined : Icons.event_outlined,
      label: label,
      tone: tone,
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
      constraints: const BoxConstraints(
        minHeight: HoomiOneUi.minimumTouchTarget,
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: HoomiOneUi.body(context)?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

enum _SupplyAction { restock, edit, delete }
