import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_quantity_format.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_formatters.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../_shared/module_definitions.dart';

/// Supplies list row (design Pantry supplies tab, `hoomi-screens2.jsx:53`):
/// thumb, name, stock [HBar] with "Running low · N left" / "N left", the
/// category/location/expiry meta, a tonal "Buy" when low and the actions
/// menu (Restock, Edit, Delete).
class SupplyItemCard extends StatelessWidget {
  const SupplyItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
    this.onBuy,
    this.isBusy = false,
  });

  final SupplyItemOut item;
  final VoidCallback onTap;
  final VoidCallback onRestock;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  /// Opens the existing add-to-shopping sheet; null hides "Buy" (shopping
  /// module off).
  final VoidCallback? onBuy;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final lowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;
    final quantity = formatPantryAmount(context, item.quantity, item.unit);
    final level = supplyStockFraction(item.quantity, item.lowStockThreshold);
    final tone = supplyStockTone(item.quantity, item.lowStockThreshold);

    final menu = isBusy
        ? const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        : PopupMenuButton<_SupplyAction>(
            tooltip: l10n.actions,
            icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
            onSelected: (action) {
              switch (action) {
                case _SupplyAction.restock:
                  onRestock();
                case _SupplyAction.edit:
                  onEdit();
                case _SupplyAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _SupplyAction.restock,
                child: _MenuRow(
                  icon: Icons.add_box_outlined,
                  label: l10n.suppliesRestockAction,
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
                  color: g.danger.fg,
                ),
              ),
            ],
          );
    final buy = lowStock && onBuy != null
        ? HButton.tonal(label: l10n.pantryBuy, onPressed: onBuy)
        : null;

    return Semantics(
      button: true,
      // The name first: screen readers otherwise announced only the stock.
      label: '${item.name}, $quantity',
      child: AbsorbPointer(
        absorbing: isBusy,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Buy and the menu move under the stock line when the name
            // would get narrower than ~110 px (phones at large text).
            final scale = MediaQuery.textScalerOf(context).scale(1);
            final stacked =
                constraints.maxWidth <
                128 + (buy == null ? 0 : 100 * scale) + 110 * scale;
            return HRow(
              onTap: onTap,
              leading: _ItemIcon(icon: item.icon, name: item.name),
              title: Text(item.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (level != null) ...[
                    const SizedBox(height: 4),
                    HBar(
                      value: level,
                      hue: supplyStockHue(tone),
                      height: 8,
                      semanticLabel: l10n.pantryStockLevel,
                    ),
                    const SizedBox(height: 6),
                  ],
                  Text(
                    lowStock
                        ? l10n.pantryRunningLow(quantity)
                        : l10n.pantryAmountLeft(quantity),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: tone == null ? g.inkSoft : g.tone(tone).fg,
                    ),
                  ),
                  if (item.category != null ||
                      item.location != null ||
                      (item.expiryDate?.isNotEmpty ?? false)) ...[
                    const SizedBox(height: 4),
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
                        _ExpiryLabel(expiryIso: item.expiryDate),
                      ],
                    ),
                  ],
                  if (stacked)
                    Wrap(
                      alignment: WrapAlignment.end,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4,
                      runSpacing: 4,
                      children: [?buy, menu],
                    ),
                ],
              ),
              trailing: stacked
                  ? null
                  : Row(mainAxisSize: MainAxisSize.min, children: [?buy, menu]),
            );
          },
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
    final g = context.glass;
    final tone = g.modTone(HoomiModule.supplies.hue);
    final Widget content;
    if (icon.isNotEmpty) {
      content = Text(icon, style: const TextStyle(fontSize: 22));
    } else if (name.isNotEmpty) {
      content = Text(
        name.characters.first.toUpperCase(),
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: tone.fg,
        ),
      );
    } else {
      content = Icon(Icons.cleaning_services_rounded, color: tone.fg);
    }

    // Fixed-size tile: keep the glyph from scaling out of it at 2x text.
    return MediaQuery.withNoTextScaling(
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tone.bg,
          borderRadius: BorderRadius.circular(math.min(13, g.radius * 0.7)),
        ),
        child: ExcludeSemantics(child: content),
      ),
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
