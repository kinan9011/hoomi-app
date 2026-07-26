import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

enum _FoodItemAction { consume, delete }

class FoodItemCard extends StatelessWidget {
  const FoodItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.onMarkConsumed,
    this.onDelete,
    this.isBusy = false,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback? onMarkConsumed;
  final VoidCallback? onDelete;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final unit = l10n.foodUnitName(item.unit.name);
    final quantity = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    ).format(item.quantity);
    final hasActions = onMarkConsumed != null || onDelete != null;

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
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isBusy ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final compact = constraints.maxWidth < 430;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _FoodAvatar(item: item),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    item.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                                if (isBusy) ...<Widget>[
                                  const SizedBox(width: HoomiSpacing.sm),
                                  const SizedBox.square(
                                    dimension: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ] else if (hasActions)
                                  _FoodItemMenu(
                                    onMarkConsumed: onMarkConsumed,
                                    onDelete: onDelete,
                                  ),
                              ],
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
                            const SizedBox(height: HoomiSpacing.sm),
                            if (compact)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  _MetaLine(
                                    icon: Icons.inventory_2_outlined,
                                    label: '$quantity $unit',
                                  ),
                                  const SizedBox(height: HoomiSpacing.xs),
                                  _MetaLine(
                                    icon: Icons.place_outlined,
                                    label: item.location?.name ??
                                        l10n.foodDetailNoLocation,
                                  ),
                                ],
                              )
                            else
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: _MetaLine(
                                      icon: Icons.inventory_2_outlined,
                                      label: '$quantity $unit',
                                    ),
                                  ),
                                  const SizedBox(width: HoomiSpacing.md),
                                  Expanded(
                                    child: _MetaLine(
                                      icon: Icons.place_outlined,
                                      label: item.location?.name ??
                                          l10n.foodDetailNoLocation,
                                    ),
                                  ),
                                ],
                              ),
                            const SizedBox(height: HoomiSpacing.sm),
                            _ExpiryBadge(expiryDate: item.expiryDate),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FoodAvatar extends StatelessWidget {
  const _FoodAvatar({required this.item});

  final FoodItemOut item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasIcon = item.icon.trim().isNotEmpty;

    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: hasIcon
          ? Text(item.icon, style: const TextStyle(fontSize: 27))
          : Text(
        item.name.trim().isEmpty ? '?' : item.name.trim()[0].toUpperCase(),
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  const _MetaLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 17, color: color),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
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

class _ExpiryBadge extends StatelessWidget {
  const _ExpiryBadge({required this.expiryDate});

  final DateTime? expiryDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    if (expiryDate == null) {
      return _StatusPill(
        icon: Icons.event_outlined,
        label: l10n.foodNoExpiry,
        foreground: colorScheme.onSurfaceVariant,
        background: colorScheme.surfaceContainerHighest,
      );
    }

    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate!);
    final days = expiry.difference(today).inDays;
    final String label;
    final IconData icon;
    final Color foreground;
    final Color background;

    if (days < 0) {
      label = l10n.foodBatchExpired;
      icon = Icons.event_busy_outlined;
      foreground = colorScheme.onErrorContainer;
      background = colorScheme.errorContainer;
    } else if (days == 0) {
      label = l10n.foodBatchExpiresToday;
      icon = Icons.warning_amber_rounded;
      foreground = colorScheme.onTertiaryContainer;
      background = colorScheme.tertiaryContainer;
    } else if (days == 1) {
      label = l10n.foodBatchExpiresTomorrow;
      icon = Icons.schedule_outlined;
      foreground = colorScheme.onTertiaryContainer;
      background = colorScheme.tertiaryContainer;
    } else if (days <= 7) {
      label = l10n.foodBatchExpiresInDays(days);
      icon = Icons.schedule_outlined;
      foreground = colorScheme.onTertiaryContainer;
      background = colorScheme.tertiaryContainer;
    } else {
      label = l10n.foodBatchExpiresOn(
        DateFormat.yMMMd(locale).format(expiryDate!),
      );
      icon = Icons.event_available_outlined;
      foreground = colorScheme.onSecondaryContainer;
      background = colorScheme.secondaryContainer;
    }

    return _StatusPill(
      icon: icon,
      label: label,
      foreground: foreground,
      background: background,
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.label,
    required this.foreground,
    required this.background,
  });

  final IconData icon;
  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 15, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FoodItemMenu extends StatelessWidget {
  const _FoodItemMenu({this.onMarkConsumed, this.onDelete});

  final VoidCallback? onMarkConsumed;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return PopupMenuButton<_FoodItemAction>(
      tooltip: l10n.foodItemOptions,
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        switch (action) {
          case _FoodItemAction.consume:
            onMarkConsumed?.call();
            return;
          case _FoodItemAction.delete:
            onDelete?.call();
            return;
        }
      },
      itemBuilder: (context) => <PopupMenuEntry<_FoodItemAction>>[
        if (onMarkConsumed != null)
          PopupMenuItem<_FoodItemAction>(
            value: _FoodItemAction.consume,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(l10n.markConsumed),
              dense: true,
            ),
          ),
        if (onDelete != null)
          PopupMenuItem<_FoodItemAction>(
            value: _FoodItemAction.delete,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.delete_outline, color: colorScheme.error),
              title: Text(
                l10n.delete,
                style: TextStyle(color: colorScheme.error),
              ),
              dense: true,
            ),
          ),
      ],
    );
  }
}