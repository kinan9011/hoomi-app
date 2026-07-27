import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_data_table.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_formatters.dart';
import 'supplies_list_enums.dart';
import 'supplies_one_ui.dart';

class SupplyTableView extends StatelessWidget {
  const SupplyTableView({
    super.key,
    required this.items,
    required this.visibleColumns,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
    this.busyItemIds = const <String>{},
  });

  final List<SupplyItemOut> items;
  final Set<SupplyTableColumn> visibleColumns;
  final void Function(String id) onTap;
  final void Function(String id) onRestock;
  final void Function(String id) onEdit;
  final void Function(String id) onDelete;
  final Set<String> busyItemIds;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final columns = <SupplyTableColumn>{
      SupplyTableColumn.name,
      ...visibleColumns,
    }.toList()..sort((a, b) => a.index.compareTo(b.index));

    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: 48,
                color: colors.inkMuted,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.pantrySuppliesEmpty,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: colors.inkMuted),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: SuppliesOneUi.minimumSideMargin,
            ),
            child: Column(
              children: [
                for (var index = 0; index < items.length; index++) ...[
                  SupplyTableItemCard(
                    item: items[index],
                    visibleColumns: columns.toSet(),
                    onTap: () => onTap(items[index].id),
                    onRestock: () => onRestock(items[index].id),
                    onEdit: () => onEdit(items[index].id),
                    onDelete: () => onDelete(items[index].id),
                    isBusy: busyItemIds.contains(items[index].id),
                  ),
                  if (index != items.length - 1)
                    const SizedBox(height: HoomiSpacing.sm),
                ],
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: SuppliesOneUi.minimumSideMargin,
          ),
          child: Scrollbar(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: HoomiDataTable(
                columns: [
                  for (final column in columns)
                    DataColumn(label: Text(_label(column, l10n))),
                  DataColumn(label: Text(l10n.actions)),
                ],
                rows: [
                  for (final item in items)
                    DataRow(
                      onSelectChanged: busyItemIds.contains(item.id)
                          ? null
                          : (_) => onTap(item.id),
                      cells: [
                        for (final column in columns)
                          _buildDataCell(context, item, column),
                        DataCell(
                          _DesktopActions(
                            isBusy: busyItemIds.contains(item.id),
                            onRestock: () => onRestock(item.id),
                            onEdit: () => onEdit(item.id),
                            onDelete: () => onDelete(item.id),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  DataCell _buildDataCell(
    BuildContext context,
    SupplyItemOut item,
    SupplyTableColumn column,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;

    switch (column) {
      case SupplyTableColumn.name:
        return DataCell(
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item.icon.isNotEmpty) ...[
                  Text(item.icon),
                  const SizedBox(width: HoomiSpacing.sm),
                ],
                Flexible(
                  child: Text(
                    item.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      case SupplyTableColumn.category:
        return DataCell(
          Text(item.category?.name ?? l10n.pantrySuppliesTotalCategoryNone),
        );
      case SupplyTableColumn.quantity:
        return DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.pantrySuppliesQuantityWithUnit(
                  formatSupplyQuantity(context, item.quantity),
                  l10n.foodUnitName(item.unit.name),
                ),
                style: TextStyle(
                  color: isLowStock ? colors.warning : colors.inkSoft,
                  fontWeight: isLowStock ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
              if (isLowStock) ...[
                const SizedBox(width: 6),
                Icon(
                  Icons.warning_amber_rounded,
                  size: 16,
                  color: colors.warning,
                ),
              ],
            ],
          ),
        );
      case SupplyTableColumn.location:
        return DataCell(Text(item.location?.name ?? l10n.foodLocationNone));
      case SupplyTableColumn.price:
        return DataCell(
          Text(
            formatSupplyPrice(
              context,
              item.price,
              unavailable: l10n.foodAuditNotAvailable,
            ),
          ),
        );
      case SupplyTableColumn.expiry:
        final date = item.expiryDate == null
            ? null
            : DateTime.tryParse(item.expiryDate!);
        return DataCell(
          Text(
            date == null
                ? l10n.foodDateNotSet
                : formatSupplyDate(context, date),
          ),
        );
    }
  }

  static String _label(SupplyTableColumn column, AppLocalizations l10n) {
    switch (column) {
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
}

class SupplyTableItemCard extends StatelessWidget {
  const SupplyTableItemCard({
    super.key,
    required this.item,
    required this.visibleColumns,
    required this.onTap,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
    this.isBusy = false,
  });

  final SupplyItemOut item;
  final Set<SupplyTableColumn> visibleColumns;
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
    final details = <SupplyTableColumn>{
      SupplyTableColumn.name,
      ...visibleColumns,
    }.toList()..sort((a, b) => a.index.compareTo(b.index));
    final visibleDetails = details
        .where((column) => column != SupplyTableColumn.name)
        .toList(growable: false);

    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          SuppliesOneUi.compactThumbnailRadius,
        ),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isBusy ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.icon.isNotEmpty) ...[
                    Text(item.icon, style: const TextStyle(fontSize: 26)),
                    const SizedBox(width: HoomiSpacing.sm),
                  ],
                  Expanded(
                    child: Text(
                      item.name,
                      style: SuppliesOneUi.mainList(
                        context,
                      )?.copyWith(fontWeight: FontWeight.w500),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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
                    PopupMenuButton<_TableAction>(
                      tooltip: l10n.actions,
                      onSelected: (action) {
                        switch (action) {
                          case _TableAction.restock:
                            onRestock();
                            break;
                          case _TableAction.edit:
                            onEdit();
                            break;
                          case _TableAction.delete:
                            onDelete();
                            break;
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: _TableAction.restock,
                          child: _ActionRow(
                            icon: Icons.add_box_outlined,
                            label: l10n.suppliesRestockAction,
                            color: colors.success,
                          ),
                        ),
                        PopupMenuItem(
                          value: _TableAction.edit,
                          child: _ActionRow(
                            icon: Icons.edit_outlined,
                            label: l10n.pantrySuppliesEditItemMenu,
                          ),
                        ),
                        PopupMenuItem(
                          value: _TableAction.delete,
                          child: _ActionRow(
                            icon: Icons.delete_outline,
                            label: l10n.pantrySuppliesDeleteItemMenu,
                            color: colors.danger,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              if (visibleDetails.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.md),
                Wrap(
                  spacing: HoomiSpacing.lg,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final column in visibleDetails)
                      _MobileDetail(item: item, column: column),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileDetail extends StatelessWidget {
  const _MobileDetail({required this.item, required this.column});

  final SupplyItemOut item;
  final SupplyTableColumn column;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isLowStock =
        item.lowStockThreshold > 0 && item.quantity <= item.lowStockThreshold;

    final IconData icon;
    final String value;
    Color foreground = colors.inkSoft;

    switch (column) {
      case SupplyTableColumn.name:
        return const SizedBox.shrink();
      case SupplyTableColumn.category:
        icon = Icons.category_outlined;
        value = item.category?.name ?? l10n.pantrySuppliesTotalCategoryNone;
        break;
      case SupplyTableColumn.quantity:
        icon = Icons.scale_outlined;
        value = l10n.pantrySuppliesQuantityWithUnit(
          formatSupplyQuantity(context, item.quantity),
          l10n.foodUnitName(item.unit.name),
        );
        if (isLowStock) foreground = colors.warning;
        break;
      case SupplyTableColumn.location:
        icon = Icons.place_outlined;
        value = item.location?.name ?? l10n.foodLocationNone;
        break;
      case SupplyTableColumn.price:
        icon = Icons.payments_outlined;
        value = formatSupplyPrice(
          context,
          item.price,
          unavailable: l10n.foodAuditNotAvailable,
        );
        break;
      case SupplyTableColumn.expiry:
        icon = Icons.event_outlined;
        final date = item.expiryDate == null
            ? null
            : DateTime.tryParse(item.expiryDate!);
        value = date == null
            ? l10n.foodDateNotSet
            : formatSupplyDate(context, date);
        break;
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 220),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              value,
              style: SuppliesOneUi.subList(context)?.copyWith(
                color: foreground,
                fontWeight: isLowStock && column == SupplyTableColumn.quantity
                    ? FontWeight.w700
                    : FontWeight.normal,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopActions extends StatelessWidget {
  const _DesktopActions({
    required this.isBusy,
    required this.onRestock,
    required this.onEdit,
    required this.onDelete,
  });

  final bool isBusy;
  final VoidCallback onRestock;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    if (isBusy) {
      return const SizedBox.square(
        dimension: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.add_box_outlined),
          color: colors.success,
          tooltip: l10n.suppliesRestockAction,
          onPressed: onRestock,
        ),
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: l10n.pantrySuppliesEditItemMenu,
          onPressed: onEdit,
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          color: colors.danger,
          tooltip: l10n.pantrySuppliesDeleteItemMenu,
          onPressed: onDelete,
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.icon, required this.label, this.color});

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

enum _TableAction { restock, edit, delete }
