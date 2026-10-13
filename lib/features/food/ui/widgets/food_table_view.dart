import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';
import 'food_list_enums.dart';

class FoodTableView extends StatelessWidget {
  const FoodTableView({
    super.key,
    required this.items,
    required this.visibleColumns,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
    this.busyItemIds = const <String>{},
  });

  final List<FoodItemOut> items;
  final Set<FoodTableColumn> visibleColumns;
  final void Function(String id) onTap;
  final void Function(String id) onMarkConsumed;
  final void Function(String id) onDelete;
  final Set<String> busyItemIds;

  @override
  Widget build(BuildContext context) {
    final sortedColumns = visibleColumns.toList()
      ..sort((first, second) => first.index.compareTo(second.index));

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 720) {
          return Column(
            children: <Widget>[
              for (var index = 0; index < items.length; index++) ...<Widget>[
                _MobileTableCard(
                  item: items[index],
                  visibleColumns: sortedColumns,
                  isBusy: busyItemIds.contains(items[index].id),
                  onTap: () => onTap(items[index].id),
                  onMarkConsumed: () => onMarkConsumed(items[index].id),
                  onDelete: () => onDelete(items[index].id),
                ),
                if (index != items.length - 1)
                  const SizedBox(height: HoomiSpacing.sm),
              ],
            ],
          );
        }

        return _DesktopTable(
          items: items,
          visibleColumns: sortedColumns,
          busyItemIds: busyItemIds,
          onTap: onTap,
          onMarkConsumed: onMarkConsumed,
          onDelete: onDelete,
          minimumWidth: constraints.maxWidth,
        );
      },
    );
  }
}

class _MobileTableCard extends StatelessWidget {
  const _MobileTableCard({
    required this.item,
    required this.visibleColumns,
    required this.isBusy,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
  });

  final FoodItemOut item;
  final List<FoodTableColumn> visibleColumns;
  final bool isBusy;
  final VoidCallback onTap;
  final VoidCallback onMarkConsumed;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      button: true,
      label: foodItemSemanticsLabel(context, item),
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
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.xs,
                HoomiSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final hasIcon = item.icon.trim().isNotEmpty;
                      final icon = ExcludeSemantics(
                        child: MediaQuery.withNoTextScaling(
                          child: Text(
                            item.icon,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                      );
                      final name = Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      );
                      final menu = FoodItemActionsMenu(
                        isBusy: isBusy,
                        onMarkConsumed: onMarkConsumed,
                        onDelete: onDelete,
                      );
                      if (foodCardShouldStack(
                        context,
                        constraints.maxWidth - 48 - (hasIcon ? 40 : 0),
                      )) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                if (hasIcon) icon,
                                const Spacer(),
                                menu,
                              ],
                            ),
                            name,
                          ],
                        );
                      }
                      return Row(
                        children: <Widget>[
                          if (hasIcon) ...<Widget>[
                            icon,
                            const SizedBox(width: HoomiSpacing.sm),
                          ],
                          Expanded(child: name),
                          menu,
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: HoomiSpacing.sm,
                    ),
                    child: Wrap(
                      spacing: HoomiSpacing.md,
                      runSpacing: HoomiSpacing.sm,
                      children: <Widget>[
                        for (final column in visibleColumns)
                          if (column != FoodTableColumn.name)
                            _MobileField(
                              label: column.label(l10n),
                              value: _cellText(context, item, column),
                              color: _cellColor(context, item, column),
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
}

class _MobileField extends StatelessWidget {
  const _MobileField({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 120, maxWidth: 220),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: color ?? colorScheme.onSurface,
              fontWeight: color == null ? FontWeight.w500 : FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopTable extends StatelessWidget {
  const _DesktopTable({
    required this.items,
    required this.visibleColumns,
    required this.busyItemIds,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
    required this.minimumWidth,
  });

  final List<FoodItemOut> items;
  final List<FoodTableColumn> visibleColumns;
  final Set<String> busyItemIds;
  final void Function(String id) onTap;
  final void Function(String id) onMarkConsumed;
  final void Function(String id) onDelete;
  final double minimumWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minimumWidth),
          child: DataTable(
            showCheckboxColumn: false,
            headingRowColor: WidgetStatePropertyAll<Color>(
              colorScheme.surfaceContainerHighest,
            ),
            headingTextStyle: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
            dataTextStyle: theme.textTheme.bodyMedium,
            horizontalMargin: HoomiSpacing.md,
            columnSpacing: HoomiSpacing.lg,
            columns: <DataColumn>[
              for (final column in visibleColumns)
                DataColumn(label: Text(column.label(l10n))),
              DataColumn(label: Text(l10n.actions)),
            ],
            rows: <DataRow>[
              for (final item in items)
                DataRow(
                  onSelectChanged: busyItemIds.contains(item.id)
                      ? null
                      : (_) => onTap(item.id),
                  cells: <DataCell>[
                    for (final column in visibleColumns)
                      DataCell(_DesktopCell(item: item, column: column)),
                    DataCell(
                      busyItemIds.contains(item.id)
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  tooltip: l10n.markConsumed,
                                  onPressed: () => onMarkConsumed(item.id),
                                  icon: const Icon(Icons.check_circle_outline),
                                ),
                                IconButton(
                                  tooltip: l10n.delete,
                                  color: colorScheme.error,
                                  onPressed: () => onDelete(item.id),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesktopCell extends StatelessWidget {
  const _DesktopCell({required this.item, required this.column});

  final FoodItemOut item;
  final FoodTableColumn column;

  @override
  Widget build(BuildContext context) {
    if (column == FoodTableColumn.name) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 260),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            FoodItemAvatar(item: item, size: 32),
            const SizedBox(width: HoomiSpacing.sm),
            Flexible(
              child: Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      );
    }

    final color = _cellColor(context, item, column);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 220),
      child: Text(
        _cellText(context, item, column),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: color == null ? null : FontWeight.w700,
        ),
      ),
    );
  }
}

String _cellText(
  BuildContext context,
  FoodItemOut item,
  FoodTableColumn column,
) {
  final l10n = AppLocalizations.of(context)!;
  final locale = Localizations.localeOf(context).toString();

  return switch (column) {
    FoodTableColumn.name => item.name,
    FoodTableColumn.category => item.category?.name ?? l10n.foodNoCategory,
    FoodTableColumn.quantity => foodQuantityLabel(context, item),
    FoodTableColumn.price =>
      item.price == null
          ? l10n.foodNoPrice
          : NumberFormat.simpleCurrency(locale: locale).format(item.price),
    FoodTableColumn.expiry =>
      item.expiryDate == null
          ? l10n.foodNoExpiry
          : DateFormat.yMMMd(locale).format(item.expiryDate!),
    FoodTableColumn.location =>
      item.location?.name ?? l10n.foodDetailNoLocation,
  };
}

/// Highlight colour for expired / soon-expiring dates; null = default.
Color? _cellColor(
  BuildContext context,
  FoodItemOut item,
  FoodTableColumn column,
) {
  if (column != FoodTableColumn.expiry) return null;
  final info = FoodExpiryInfo.of(context, item.expiryDate);
  return switch (info.level) {
    FoodExpiryLevel.expired ||
    FoodExpiryLevel.today ||
    FoodExpiryLevel.tomorrow ||
    FoodExpiryLevel.soon => info.tone(context),
    _ => null,
  };
}
