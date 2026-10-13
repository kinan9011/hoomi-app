import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_list_enums.dart';

class PrintingTableView extends StatelessWidget {
  const PrintingTableView({
    super.key,
    required this.spools,
    required this.selectedIds,
    required this.selecting,
    required this.visibleColumns,
    required this.onTap,
    required this.onToggleSelected,
    required this.onLongPress,
  });

  final List<SpoolOut> spools;
  final Set<String> selectedIds;
  final bool selecting;
  final Set<PrintingTableColumn> visibleColumns;
  final void Function(String id) onTap;
  final void Function(String id) onToggleSelected;
  final void Function(String id) onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: true,
        headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
        headingTextStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: colors.ink,
        ),
        dataTextStyle: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: colors.ink),
        dataRowColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.accentSoft.withValues(alpha: 0.15);
          }
          return colors.surface;
        }),
        columns: [
          if (visibleColumns.contains(PrintingTableColumn.name))
            DataColumn(label: Text(l10n.printingFilamentName)),
          if (visibleColumns.contains(PrintingTableColumn.material))
            DataColumn(label: Text(l10n.printingFilamentMaterial)),
          if (visibleColumns.contains(PrintingTableColumn.weight))
            DataColumn(label: Text(l10n.printingInventoryStatWeight)),
          if (visibleColumns.contains(PrintingTableColumn.notes))
            DataColumn(label: Text(l10n.printingSpoolNotes)),
        ],
        rows: spools.map((spool) {
          final isSelected = selectedIds.contains(spool.id);
          return DataRow(
            selected: isSelected,
            onSelectChanged: selecting
                ? (selected) => onToggleSelected(spool.id)
                : null,
            cells: [
              if (visibleColumns.contains(PrintingTableColumn.name))
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color:
                              _parseHex(
                                spool.filament?.colors.isNotEmpty == true
                                    ? spool.filament!.colors.first
                                    : null,
                              ) ??
                              colors.surfaceAlt,
                          shape: BoxShape.circle,
                          border: Border.all(color: colors.hairline),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      // Bounded so one long name can't stretch the table.
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 240),
                        child: Text(
                          spool.filament?.name ??
                              l10n.printingSpoolUnknownFilament,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  onTap: () =>
                      selecting ? onToggleSelected(spool.id) : onTap(spool.id),
                  onLongPress: () => onLongPress(spool.id),
                ),
              if (visibleColumns.contains(PrintingTableColumn.material))
                DataCell(
                  Text(spool.filament?.material ?? '-'),
                  onTap: () =>
                      selecting ? onToggleSelected(spool.id) : onTap(spool.id),
                  onLongPress: () => onLongPress(spool.id),
                ),
              if (visibleColumns.contains(PrintingTableColumn.weight))
                DataCell(
                  Text(
                    '${spool.weightRemaining.toStringAsFixed(0)}g / ${spool.weightTotal.toStringAsFixed(0)}g',
                  ),
                  onTap: () =>
                      selecting ? onToggleSelected(spool.id) : onTap(spool.id),
                  onLongPress: () => onLongPress(spool.id),
                ),
              if (visibleColumns.contains(PrintingTableColumn.notes))
                DataCell(
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: Text(
                      spool.notes.isNotEmpty ? spool.notes : '-',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onTap: () =>
                      selecting ? onToggleSelected(spool.id) : onTap(spool.id),
                  onLongPress: () => onLongPress(spool.id),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Color? _parseHex(String? hexStr) {
    if (hexStr == null || hexStr.isEmpty) return null;
    final buffer = StringBuffer();
    if (hexStr.length == 6 || hexStr.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexStr.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return null;
    }
  }
}
