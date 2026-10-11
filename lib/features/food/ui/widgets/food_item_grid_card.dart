import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

enum _GridItemAction { consume, delete }

class FoodItemGridCard extends StatelessWidget {
  const FoodItemGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
    this.isBusy = false,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback onMarkConsumed;
  final VoidCallback onDelete;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final expiry = _expiryPresentation(context, item.expiryDate);
    final locale = Localizations.localeOf(context).toString();
    final quantity = NumberFormat.decimalPattern(locale).format(item.quantity);
    final unit = l10n.foodUnitName(item.unit.name);

    return Semantics(
      button: true,
      label: '${item.name}, $quantity $unit',
      child: AnimatedOpacity(
        opacity: isBusy ? 0.62 : 1,
        duration: const Duration(milliseconds: 180),
        child: Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: colorScheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            side: BorderSide(
              color: expiry.isExpired
                  ? colorScheme.error.withValues(alpha: 0.55)
                  : colorScheme.outlineVariant,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isBusy ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: expiry.isExpired
                              ? colorScheme.errorContainer
                              : colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                        child: item.icon.trim().isNotEmpty
                            ? Text(
                                item.icon,
                                style: const TextStyle(fontSize: 26),
                              )
                            : Text(
                                item.name.trim().isEmpty
                                    ? '?'
                                    : item.name.trim()[0].toUpperCase(),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: expiry.isExpired
                                      ? colorScheme.onErrorContainer
                                      : colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                      ),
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
                        PopupMenuButton<_GridItemAction>(
                          tooltip: l10n.foodItemOptions,
                          icon: const Icon(Icons.more_horiz),
                          onSelected: (action) {
                            switch (action) {
                              case _GridItemAction.consume:
                                onMarkConsumed();
                                return;
                              case _GridItemAction.delete:
                                onDelete();
                                return;
                            }
                          },
                          itemBuilder: (context) =>
                              <PopupMenuEntry<_GridItemAction>>[
                                PopupMenuItem<_GridItemAction>(
                                  value: _GridItemAction.consume,
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: const Icon(
                                      Icons.check_circle_outline,
                                    ),
                                    title: Text(l10n.markConsumed),
                                    dense: true,
                                  ),
                                ),
                                PopupMenuItem<_GridItemAction>(
                                  value: _GridItemAction.delete,
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: Icon(
                                      Icons.delete_outline,
                                      color: colorScheme.error,
                                    ),
                                    title: Text(
                                      l10n.delete,
                                      style: TextStyle(
                                        color: colorScheme.error,
                                      ),
                                    ),
                                    dense: true,
                                  ),
                                ),
                              ],
                        ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    item.category?.name ?? l10n.foodNoCategory,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  _GridMetaRow(
                    icon: Icons.inventory_2_outlined,
                    label: '$quantity $unit',
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  _GridMetaRow(
                    icon: Icons.place_outlined,
                    label: item.location?.name ?? l10n.foodDetailNoLocation,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: expiry.background,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(expiry.icon, size: 16, color: expiry.foreground),
                        const SizedBox(width: HoomiSpacing.xs),
                        Expanded(
                          child: Text(
                            expiry.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: expiry.foreground,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ({
    String label,
    IconData icon,
    Color foreground,
    Color background,
    bool isExpired,
  })
  _expiryPresentation(BuildContext context, DateTime? expiryDate) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    if (expiryDate == null) {
      return (
        label: l10n.foodNoExpiry,
        icon: Icons.event_outlined,
        foreground: colorScheme.onSurfaceVariant,
        background: colorScheme.surfaceContainerHighest,
        isExpired: false,
      );
    }

    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final days = expiry.difference(today).inDays;

    if (days < 0) {
      return (
        label: l10n.foodBatchExpired,
        icon: Icons.event_busy_outlined,
        foreground: colorScheme.onErrorContainer,
        background: colorScheme.errorContainer,
        isExpired: true,
      );
    }
    if (days == 0) {
      return (
        label: l10n.foodBatchExpiresToday,
        icon: Icons.warning_amber_rounded,
        foreground: colorScheme.onTertiaryContainer,
        background: colorScheme.tertiaryContainer,
        isExpired: false,
      );
    }
    if (days == 1) {
      return (
        label: l10n.foodBatchExpiresTomorrow,
        icon: Icons.schedule_outlined,
        foreground: colorScheme.onTertiaryContainer,
        background: colorScheme.tertiaryContainer,
        isExpired: false,
      );
    }
    if (days <= 7) {
      return (
        label: l10n.foodBatchExpiresInDays(days),
        icon: Icons.schedule_outlined,
        foreground: colorScheme.onTertiaryContainer,
        background: colorScheme.tertiaryContainer,
        isExpired: false,
      );
    }

    return (
      label: l10n.foodBatchExpiresOn(
        DateFormat.yMMMd(locale).format(expiryDate),
      ),
      icon: Icons.event_available_outlined,
      foreground: colorScheme.onSecondaryContainer,
      background: colorScheme.secondaryContainer,
      isExpired: false,
    );
  }
}

class _GridMetaRow extends StatelessWidget {
  const _GridMetaRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;

    return Row(
      children: <Widget>[
        Icon(icon, size: 16, color: color),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
