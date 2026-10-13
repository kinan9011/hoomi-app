import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';
import '../../models/transaction_query.dart';
import '../../models/expenses_money.dart';

/// One UI compliant summary card for transaction totals and view controls.
class TransactionTotalsCard extends StatelessWidget {
  const TransactionTotalsCard({
    super.key,
    required this.data,
    required this.selectedCount,
    required this.view,
    required this.onViewChanged,
    this.currency,
  });

  final TransactionListOut data;
  final int selectedCount;
  final TransactionView view;
  final ValueChanged<TransactionView> onViewChanged;

  /// Currency of the scoped wallet, when the list is limited to one wallet.
  /// Totals over mixed wallets are shown as plain numbers.
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    // One block per currency (D5). Older servers only send the legacy
    // single totals; show those in the scoped wallet's currency.
    final rows = data.totals.isNotEmpty
        ? data.totals
        : [
            TransactionCurrencyTotal(
              currency: currency ?? '',
              income: data.totalIncome,
              expense: data.totalExpense,
              net: data.totalNet,
            ),
          ];
    final showCodes = rows.length > 1;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.expensesDashboardTitle,
                    style: HoomiOneUi.title(
                      context,
                    )?.copyWith(fontWeight: FontWeight.w700, color: colors.ink),
                  ),
                  if (selectedCount > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        l10n.expensesTransactionsAllSelected(selectedCount),
                        style: HoomiOneUi.subList(context)?.copyWith(
                          color: colors.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              Semantics(
                label: l10n.expensesTransactionsAllViewMode,
                child: SegmentedButton<TransactionView>(
                  segments: [
                    ButtonSegment(
                      value: TransactionView.list,
                      icon: const Icon(Icons.format_list_bulleted, size: 18),
                      label: Text(l10n.expensesTransactionsAllListView),
                    ),
                    ButtonSegment(
                      value: TransactionView.calendar,
                      icon: const Icon(Icons.calendar_month, size: 18),
                      label: Text(l10n.expensesTransactionsAllCalendarView),
                    ),
                  ],
                  selected: {view},
                  showSelectedIcon: false,
                  style: const ButtonStyle(
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onSelectionChanged: (s) => onViewChanged(s.first),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          for (final (i, row) in rows.indexed) ...[
            if (i > 0) const SizedBox(height: HoomiSpacing.sm),
            if (showCodes)
              Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                child: Text(
                  row.currency,
                  style: HoomiOneUi.subList(context)?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            _TotalsRow(row: row, colors: colors, l10n: l10n),
          ],
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({
    required this.row,
    required this.colors,
    required this.l10n,
  });

  final TransactionCurrencyTotal row;
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final code = row.currency.trim();
    String money(String minor) => formatExpensesMoney(
      context,
      expensesMinorToMajor(minor),
      currency: code.isEmpty ? null : code,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 480;
        final tiles = [
          _StatTile(
            icon: Icons.arrow_downward_rounded,
            iconBg: colors.success.withValues(alpha: 0.12),
            iconColor: colors.success,
            label: l10n.expensesTotalsIncome,
            value: money(row.income),
            valueColor: colors.success,
          ),
          _StatTile(
            icon: Icons.arrow_upward_rounded,
            iconBg: colors.danger.withValues(alpha: 0.12),
            iconColor: colors.danger,
            label: l10n.expensesTotalsExpense,
            value: money(row.expense),
            valueColor: colors.danger,
          ),
          _StatTile(
            icon: Icons.account_balance_wallet_outlined,
            iconBg: colors.surfaceAlt,
            iconColor: colors.ink,
            label: l10n.expensesTotalsNet,
            value: money(row.net),
            valueColor: colors.ink,
          ),
        ];

        if (isCompact) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: tiles[0]),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(child: tiles[1]),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              tiles[2],
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: tiles[0]),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: tiles[1]),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: tiles[2]),
          ],
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiOneUi.compactThumbnailRadius),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: iconBg,
            foregroundColor: iconColor,
            child: Icon(icon, size: 16),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: HoomiOneUi.subList(
                    context,
                  )?.copyWith(color: colors.inkMuted, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: HoomiOneUi.mainList(context)?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: valueColor,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
