import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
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

    return AnimatedOpacity(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    if (item.icon.trim().isNotEmpty) ...<Widget>[
                      Text(item.icon, style: const TextStyle(fontSize: 25)),
                      const SizedBox(width: HoomiSpacing.sm),
                    ],
                    Expanded(
                      child: Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (isBusy)
                      const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    else
                      PopupMenuButton<_TableAction>(
                        tooltip: l10n.foodItemOptions,
                        onSelected: (action) {
                          switch (action) {
                            case _TableAction.consume:
                              onMarkConsumed();
                              return;
                            case _TableAction.delete:
                              onDelete();
                              return;
                          }
                        },
                        itemBuilder: (context) =>
                            <PopupMenuEntry<_TableAction>>[
                              PopupMenuItem<_TableAction>(
                                value: _TableAction.consume,
                                child: ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: const Icon(
                                    Icons.check_circle_outline,
                                  ),
                                  title: Text(l10n.markConsumed),
                                  dense: true,
                                ),
                              ),
                              PopupMenuItem<_TableAction>(
                                value: _TableAction.delete,
                                child: ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(
                                    Icons.delete_outline,
                                    color: colorScheme.error,
                                  ),
                                  title: Text(
                                    l10n.delete,
                                    style: TextStyle(color: colorScheme.error),
                                  ),
                                  dense: true,
                                ),
                              ),
                            ],
                      ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.md,
                  runSpacing: HoomiSpacing.sm,
                  children: <Widget>[
                    for (final column in visibleColumns)
                      if (column != FoodTableColumn.name)
                        _MobileField(
                          label: _columnLabel(l10n, column),
                          value: _cellText(context, item, column),
                          isError:
                              column == FoodTableColumn.expiry &&
                              _isExpired(item.expiryDate),
                        ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileField extends StatelessWidget {
  const _MobileField({
    required this.label,
    required this.value,
    required this.isError,
  });

  final String label;
  final String value;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final valueColor = isError
        ? colorScheme.error
        : colorScheme.onSurfaceVariant;

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 120, maxWidth: 220),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            label,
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
              color: valueColor,
              fontWeight: isError ? FontWeight.w700 : FontWeight.w500,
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
                DataColumn(label: Text(_columnLabel(l10n, column))),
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
    final colorScheme = Theme.of(context).colorScheme;
    final isExpiryError =
        column == FoodTableColumn.expiry && _isExpired(item.expiryDate);

    if (column == FoodTableColumn.name) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 260),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (item.icon.trim().isNotEmpty) ...<Widget>[
              Text(item.icon, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: HoomiSpacing.sm),
            ],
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

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 220),
      child: Text(
        _cellText(context, item, column),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: isExpiryError
              ? colorScheme.error
              : colorScheme.onSurfaceVariant,
          fontWeight: isExpiryError ? FontWeight.w700 : null,
        ),
      ),
    );
  }
}

enum _TableAction { consume, delete }

String _columnLabel(AppLocalizations l10n, FoodTableColumn column) {
  return switch (column) {
    FoodTableColumn.name => l10n.name,
    FoodTableColumn.category => l10n.category,
    FoodTableColumn.quantity => l10n.quantity,
    FoodTableColumn.price => l10n.price,
    FoodTableColumn.expiry => l10n.expiry,
    FoodTableColumn.location => l10n.location,
  };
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
    FoodTableColumn.quantity =>
      '${NumberFormat.decimalPattern(locale).format(item.quantity)} '
          '${l10n.foodUnitName(item.unit.name)}',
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

bool _isExpired(DateTime? expiryDate) {
  if (expiryDate == null) {
    return false;
  }
  return DateUtils.dateOnly(
    expiryDate,
  ).isBefore(DateUtils.dateOnly(DateTime.now()));
}
