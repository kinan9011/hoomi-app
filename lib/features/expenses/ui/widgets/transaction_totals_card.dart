import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';
import '../../models/transaction_query.dart';
import '../../models/expenses_money.dart';

/// Glass summary card for the transaction list: income / expense / net per
/// currency, the selection count and the List | Calendar switch.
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
    final g = context.glass;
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

    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.expensesDashboardTitle,
                    style: hText(
                      context,
                      14.5,
                      weight: FontWeight.w700,
                      color: g.inkSoft,
                    ),
                  ),
                  if (selectedCount > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        l10n.expensesTransactionsAllSelected(selectedCount),
                        style: hText(
                          context,
                          13.5,
                          weight: FontWeight.w700,
                          color: g.accentText,
                        ),
                      ),
                    ),
                ],
              ),
              Semantics(
                label: l10n.expensesTransactionsAllViewMode,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: HSeg<TransactionView>(
                    value: view,
                    onChanged: onViewChanged,
                    options: [
                      HSegOption(
                        value: TransactionView.list,
                        icon: Icons.format_list_bulleted_rounded,
                        label: l10n.expensesTransactionsAllListView,
                      ),
                      HSegOption(
                        value: TransactionView.calendar,
                        icon: Icons.calendar_month_rounded,
                        label: l10n.expensesTransactionsAllCalendarView,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (final (i, row) in rows.indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            if (showCodes)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
                child: Text(
                  row.currency,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w800,
                    color: g.inkMuted,
                  ),
                ),
              ),
            _TotalsRow(row: row, l10n: l10n),
          ],
        ],
      ),
    );
  }
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({required this.row, required this.l10n});

  final TransactionCurrencyTotal row;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final code = row.currency.trim();
    // Design minus (U+2212) for a negative net, as in the rows.
    String money(String minor) {
      final v = expensesMinorToMajor(minor);
      final text = formatExpensesMoney(
        context,
        v.abs(),
        currency: code.isEmpty ? null : code,
      );
      return v < 0 ? '\u2212$text' : text;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 480;
        final tiles = [
          _StatTile(
            icon: Icons.arrow_downward_rounded,
            tone: g.ok,
            label: l10n.expensesTotalsIncome,
            value: money(row.income),
            valueColor: g.ok.fg,
          ),
          _StatTile(
            icon: Icons.arrow_upward_rounded,
            tone: g.danger,
            label: l10n.expensesTotalsExpense,
            value: money(row.expense),
            valueColor: g.danger.fg,
          ),
          _StatTile(
            icon: Icons.account_balance_wallet_rounded,
            tone: HoomiTone(g.ink, g.field),
            label: l10n.expensesTotalsNet,
            value: money(row.net),
            valueColor: g.ink,
          ),
        ];

        if (isCompact) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: tiles[0]),
                  const SizedBox(width: 8),
                  Expanded(child: tiles[1]),
                ],
              ),
              const SizedBox(height: 8),
              tiles[2],
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: tiles[0]),
            const SizedBox(width: 8),
            Expanded(child: tiles[1]),
            const SizedBox(width: 8),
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
    required this.tone,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final IconData icon;
  final HoomiTone tone;
  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(g.radius * 0.7),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: tone.bg, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: tone.fg),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: hText(
                    context,
                    12.5,
                    weight: FontWeight.w700,
                    color: g.inkMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: hText(
                    context,
                    15,
                    weight: FontWeight.w800,
                    color: valueColor,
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
