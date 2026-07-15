import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_list_enums.dart';

class SupplyTableView extends StatelessWidget {
  const SupplyTableView({
    super.key,
    required this.items,
    required this.visibleColumns,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
  });

  final List<SupplyItemOut> items;
  final Set<SupplyTableColumn> visibleColumns;
  final void Function(String id) onTap;
  final void Function(String id) onRestock;
  final void Function(String id) onEdit;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;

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
                Icons.inventory_2_outlined,
                size: 48,
                color: colors?.inkMuted ?? Theme.of(context).disabledColor,
              ),
              const SizedBox(height: 16),
              Text(
                'No supply items available',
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
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, index) {
              final item = items[index];
              return _buildMobileCard(
                context,
                item,
                colors,
                sortedColumns,
                l10n,
              );
            },
          );
        }
        return _buildDesktopTable(
          context,
          colors,
          sortedColumns,
          l10n,
        );
      },
    );
  }

  Widget _buildMobileCard(
    BuildContext context,
    SupplyItemOut item,
    HoomiColors? colors,
    List<SupplyTableColumn> sortedColumns,
    AppLocalizations l10n,
  ) {
    final isLowStock = item.quantity <= item.lowStockThreshold;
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
                  if (sortedColumns.contains(SupplyTableColumn.category))
                    _buildInfoChip(
                      Icons.category_outlined,
                      item.category?.name ?? '-',
                      colors,
                    ),
                  if (sortedColumns.contains(SupplyTableColumn.quantity))
                    _buildInfoChip(
                      Icons.scale_outlined,
                      '${item.quantity} ${item.unit.name}',
                      colors,
                      highlight: isLowStock,
                    ),
                  if (sortedColumns.contains(SupplyTableColumn.location))
                    _buildInfoChip(
                      Icons.place_outlined,
                      item.location?.name ?? '-',
                      colors,
                    ),
                  if (sortedColumns.contains(SupplyTableColumn.price))
                    _buildInfoChip(
                      Icons.attach_money_outlined,
                      _formatPrice(item.price),
                      colors,
                    ),
                  if (sortedColumns.contains(SupplyTableColumn.expiry))
                    _buildInfoChip(
                      Icons.event_outlined,
                      _formatExpiry(item.expiryDate),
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
    bool highlight = false,
  }) {
    final color = highlight
        ? (colors?.warning ?? Colors.orange)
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
            fontWeight: highlight ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopTable(
    BuildContext context,
    HoomiColors? colors,
    List<SupplyTableColumn> sortedColumns,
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
            headingTextStyle:
                Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors?.ink ?? Theme.of(context).colorScheme.onSurface,
                    ),
            columns: [
              ...sortedColumns.map((col) => DataColumn(label: Text(_label(col, l10n)))),
              DataColumn(label: Text(l10n.actions)),
            ],
            rows: items.map((item) {
              final isLowStock = item.quantity <= item.lowStockThreshold;
              return DataRow(
                onSelectChanged: (_) => onTap(item.id),
                cells: [
                  ...sortedColumns.map((col) {
                    switch (col) {
                      case SupplyTableColumn.name:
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
                      case SupplyTableColumn.category:
                        return DataCell(
                          Text(
                            item.category?.name ?? '-',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case SupplyTableColumn.quantity:
                        return DataCell(
                          Text(
                            '${item.quantity} ${item.unit.name}',
                            style: TextStyle(
                              color: isLowStock
                                  ? (colors?.warning ?? Colors.orange)
                                  : colors?.inkSoft,
                              fontWeight:
                                  isLowStock ? FontWeight.w600 : FontWeight.normal,
                            ),
                          ),
                        );
                      case SupplyTableColumn.location:
                        return DataCell(
                          Text(
                            item.location?.name ?? '-',
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case SupplyTableColumn.price:
                        return DataCell(
                          Text(
                            _formatPrice(item.price),
                            style: TextStyle(color: colors?.inkSoft),
                          ),
                        );
                      case SupplyTableColumn.expiry:
                        return DataCell(
                          Text(
                            _formatExpiry(item.expiryDate),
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
    SupplyItemOut item,
    HoomiColors? colors,
    AppLocalizations l10n,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined),
          color: colors?.success ?? Colors.green,
          tooltip: 'Restock',
          onPressed: () => onRestock(item.id),
        ),
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          color: colors?.ink ?? Theme.of(context).colorScheme.primary,
          tooltip: l10n.pantrySuppliesEditItemMenu,
          onPressed: () => onEdit(item.id),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          color: colors?.danger ?? Theme.of(context).colorScheme.error,
          tooltip: l10n.pantrySuppliesDeleteItemMenu,
          onPressed: () => onDelete(item.id),
        ),
      ],
    );
  }

  String _label(SupplyTableColumn col, AppLocalizations l10n) {
    switch (col) {
      case SupplyTableColumn.name:
        return l10n.name;
      case SupplyTableColumn.category:
        return l10n.category;
      case SupplyTableColumn.quantity:
        return l10n.quantity;
      case SupplyTableColumn.location:
        return l10n.location;
      case SupplyTableColumn.price:
        return l10n.price;
      case SupplyTableColumn.expiry:
        return l10n.expiry;
    }
  }

  String _formatPrice(num? price) {
    if (price == null || price == 0) return '-';
    return NumberFormat.simpleCurrency().format(price / 100);
  }

  String _formatExpiry(String? iso) {
    if (iso == null || iso.isEmpty) return '-';
    final d = DateTime.tryParse(iso);
    if (d == null) return '-';
    return DateFormat.yMd().format(d);
  }
}