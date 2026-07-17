import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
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
  });

  final List<FoodItemOut> items;
  final Set<FoodTableColumn> visibleColumns;
  final void Function(String id) onTap;
  final void Function(String id) onMarkConsumed;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    // We gracefully fallback to default themes if HoomiColors is missing,
    // though the app ensures it is provided.
    final colors = Theme.of(context).extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Sort columns based on their enum index to maintain a consistent order
    final sortedColumns = visibleColumns.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.fastfood_outlined,
                size: 48,
                color: colors?.inkMuted ?? Theme.of(context).disabledColor,
              ),
              const SizedBox(height: 16),
              Text(
                'No food items available', // Kept generic as empty state localization wasn't added
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colors?.inkMuted ?? Theme.of(context).disabledColor,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        if (isMobile) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return _buildMobileCard(context, item, colors, isDarkMode, l10n);
            },
          );
        }

        return _buildDesktopTable(
          context,
          colors,
          isDarkMode,
          sortedColumns,
          l10n,
        );
      },
    );
  }

  Widget _buildMobileCard(
    BuildContext context,
    FoodItemOut item,
    HoomiColors? colors,
    bool isDarkMode,
    AppLocalizations l10n,
  ) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors?.surface ?? Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colors?.hairline ?? Theme.of(context).dividerColor,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: () => onTap(item.id),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (item.icon.isNotEmpty) ...[
                    Text(item.icon, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      item.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors?.ink,
                      ),
                    ),
                  ),
                  _buildActionButtons(context, item, colors, l10n),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  if (visibleColumns.contains(FoodTableColumn.category))
                    _buildInfoChip(
                      Icons.category_outlined,
                      item.category?.name ?? '-',
                      colors,
                    ),
                  if (visibleColumns.contains(FoodTableColumn.quantity))
                    _buildInfoChip(
                      Icons.scale_outlined,
                      '${item.quantity} ${item.unit.name}',
                      colors,
                    ),
                  if (visibleColumns.contains(FoodTableColumn.price))
                    _buildInfoChip(
                      Icons.attach_money_outlined,
                      item.price != null
                          ? NumberFormat.currency(
                              symbol: '\$',
                            ).format(item.price)
                          : '-',
                      colors,
                    ),
                  if (visibleColumns.contains(FoodTableColumn.expiry))
                    _buildInfoChip(
                      Icons.event_outlined,
                      item.expiryDate != null
                          ? DateFormat.yMd().format(item.expiryDate!)
                          : '-',
                      colors,
                      isExpired:
                          item.expiryDate != null &&
                          item.expiryDate!.isBefore(DateTime.now()),
                    ),
                  if (visibleColumns.contains(FoodTableColumn.location))
                    _buildInfoChip(
                      Icons.place_outlined,
                      item.location?.name ?? '-',
                      colors,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(
    IconData icon,
    String text,
    HoomiColors? colors, {
    bool isExpired = false,
  }) {
    final color = isExpired
        ? (colors?.danger ?? Colors.red)
        : (colors?.inkMuted ?? Colors.grey);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: isExpired ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopTable(
    BuildContext context,
    HoomiColors? colors,
    bool isDarkMode,
    List<FoodTableColumn> sortedColumns,
    AppLocalizations l10n,
  ) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.all(16),
      color: colors?.surface ?? Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colors?.hairline ?? Theme.of(context).dividerColor,
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: DataTable(
            showCheckboxColumn: false,
            headingRowColor: WidgetStateProperty.resolveWith(
              (states) =>
                  colors?.surfaceAlt ??
                  Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            headingTextStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors?.ink ?? Theme.of(context).colorScheme.onSurface,
            ),
            columns: [
              ...sortedColumns.map((col) {
                switch (col) {
                  case FoodTableColumn.name:
                    return DataColumn(label: Text(l10n.name));
                  case FoodTableColumn.category:
                    return DataColumn(label: Text(l10n.category));
                  case FoodTableColumn.quantity:
                    return DataColumn(label: Text(l10n.quantity));
                  case FoodTableColumn.price:
                    return DataColumn(label: Text(l10n.price));
                  case FoodTableColumn.expiry:
                    return DataColumn(label: Text(l10n.expiry));
                  case FoodTableColumn.location:
                    return DataColumn(label: Text(l10n.location));
                }
              }),
              DataColumn(label: Text(l10n.actions)),
            ],
            rows: items.map((item) {
              return DataRow(
                onSelectChanged: (_) => onTap(item.id),
                cells: [
                  ...sortedColumns.map((col) {
                    switch (col) {
                      case FoodTableColumn.name:
                        return DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (item.icon.isNotEmpty) ...[
                                Text(item.icon),
                                const SizedBox(width: 8),
                              ],
                              Text(
                                item.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: colors?.ink,
                                ),
                              ),
                            ],
                          ),
                        );
                      case FoodTableColumn.category:
                        return DataCell(
                          Text(
                            item.category?.name ?? '-',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case FoodTableColumn.quantity:
                        return DataCell(
                          Text(
                            '${item.quantity} ${item.unit.name}',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case FoodTableColumn.price:
                        return DataCell(
                          Text(
                            item.price != null
                                ? NumberFormat.currency(
                                    symbol: '\$',
                                  ).format(item.price)
                                : '-',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case FoodTableColumn.expiry:
                        final isExpired =
                            item.expiryDate != null &&
                            item.expiryDate!.isBefore(DateTime.now());
                        return DataCell(
                          Text(
                            item.expiryDate != null
                                ? DateFormat.yMd().format(item.expiryDate!)
                                : '-',
                            style: TextStyle(
                              color: isExpired
                                  ? (colors?.danger ??
                                        Theme.of(context).colorScheme.error)
                                  : colors?.inkSoft,
                              fontWeight: isExpired
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        );
                      case FoodTableColumn.location:
                        return DataCell(
                          Text(
                            item.location?.name ?? '-',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                    }
                  }),
                  DataCell(_buildActionButtons(context, item, colors, l10n)),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    FoodItemOut item,
    HoomiColors? colors,
    AppLocalizations l10n,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.check_circle_outline),
          color: colors?.success ?? Colors.green,
          tooltip: l10n.markConsumed,
          onPressed: () => onMarkConsumed(item.id),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          color: colors?.danger ?? Theme.of(context).colorScheme.error,
          tooltip: l10n.delete,
          onPressed: () => onDelete(item.id),
        ),
      ],
    );
  }
}
