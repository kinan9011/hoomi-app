import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/widgets/hoomi_data_table.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_meters_controller.dart';
import '../../models/utilities_models.dart';
import 'utilities_meter_card.dart';

import 'utilities_list_enums.dart';

class UtilitiesTableView extends StatelessWidget {
  const UtilitiesTableView({
    super.key,
    required this.meters,
    required this.state,
    required this.visibleColumns,
    required this.onTap,
  });

  final List<MeterOut> meters;
  final UtilitiesMetersState state;
  final Set<UtilitiesTableColumn> visibleColumns;
  final void Function(String id) onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final sortedColumns = visibleColumns.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    if (meters.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.electrical_services_outlined,
                size: 48,
                color: colors.inkMuted,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.utilitiesEmptyHeading,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: colors.inkMuted),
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
            itemCount: meters.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, index) {
              final meter = meters[index];
              final stats = state.meterStatsById[meter.id];
              final statsLoading =
                  state.isLoadingStats &&
                  (stats == null || stats.costToDate.total == 0);
              return UtilitiesMeterCard(
                meter: meter,
                stats: stats,
                statsLoading: statsLoading,
                onTap: () => onTap(meter.id),
              );
            },
          );
        }
        return _buildDesktopTable(context, colors, l10n, sortedColumns);
      },
    );
  }

  Widget _buildDesktopTable(
    BuildContext context,
    HoomiColors colors,
    AppLocalizations l10n,
    List<UtilitiesTableColumn> sortedColumns,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: HoomiDataTable(
        columns: [
          ...sortedColumns.map((col) {
            switch (col) {
              case UtilitiesTableColumn.name:
                return DataColumn(label: Text(l10n.name));
              case UtilitiesTableColumn.category:
                return DataColumn(label: Text(l10n.category));
              case UtilitiesTableColumn.consumed:
                return DataColumn(label: Text(l10n.utilitiesTableConsumed));
              case UtilitiesTableColumn.cost:
                return DataColumn(label: Text(l10n.utilitiesTableCost));
              case UtilitiesTableColumn.balance:
                return DataColumn(label: Text(l10n.utilitiesTableBalance));
            }
          }),
          DataColumn(label: Text(l10n.actions)),
        ],
        rows: meters.map((meter) {
          final stats = state.meterStatsById[meter.id];
          final typeStr = meterTypeLabel(l10n, meter.type);
          final status = balanceStatusFor(stats);
          final statusColor = balanceStatusColor(colors, status);
          final statusLabel = balanceStatusLabel(l10n, status);

          return DataRow(
            onSelectChanged: (_) => onTap(meter.id),
            cells: [
              ...sortedColumns.map((col) {
                switch (col) {
                  case UtilitiesTableColumn.name:
                    return DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            meterTypeIcon(meter.type),
                            size: 20,
                            color: meterTypeColor(colors, meter.type),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            meter.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                    );
                  case UtilitiesTableColumn.category:
                    return DataCell(
                      Text(typeStr, style: TextStyle(color: colors.inkSoft)),
                    );
                  case UtilitiesTableColumn.consumed:
                    return DataCell(
                      Text(
                        stats == null
                            ? '-'
                            : l10n.utilitiesCardConsumed(
                                _formatConsumed(stats.consumed),
                                meter.unit,
                              ),
                        style: TextStyle(color: colors.inkSoft),
                      ),
                    );
                  case UtilitiesTableColumn.cost:
                    return DataCell(
                      Text(
                        stats == null
                            ? '-'
                            : utilitiesMoney(
                                context,
                                stats.costToDate.total,
                                stats.currency,
                              ),
                        style: TextStyle(color: colors.inkSoft),
                      ),
                    );
                  case UtilitiesTableColumn.balance:
                    return DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: statusColor,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            stats == null
                                ? statusLabel
                                : l10n.utilitiesCardBalance(
                                    utilitiesMoney(
                                      context,
                                      stats.balance,
                                      stats.currency,
                                      signed: true,
                                    ),
                                  ),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                    );
                }
              }),
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      color: colors.inkMuted,
                      onPressed: () => onTap(meter.id),
                    ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  String _formatConsumed(double value) {
    if (value.abs() >= 100) return value.toStringAsFixed(0);
    if (value.abs() >= 10) return value.toStringAsFixed(1);
    return value.toStringAsFixed(2);
  }
}
