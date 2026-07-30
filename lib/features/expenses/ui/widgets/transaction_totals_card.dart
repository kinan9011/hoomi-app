import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/transaction_list_out.dart';
import '../../models/transaction_query.dart';

class TransactionTotalsCard extends StatelessWidget {
  const TransactionTotalsCard({
    super.key,
    required this.data,
    required this.selectedCount,
    required this.view,
    required this.onViewChanged,
  });

  final TransactionListOut data;
  final int selectedCount;
  final TransactionView view;
  final ValueChanged<TransactionView> onViewChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _Stat(
                  label: l10n.expensesTransactionsAllSelectedCount,
                  value: '$selectedCount'),
              _Stat(label: 'Income', value: data.totalIncome),
              _Stat(label: 'Expense', value: data.totalExpense),
              _Stat(label: 'Net', value: data.totalNet),
              const SizedBox(width: 12),
              Semantics(
                label: l10n.expensesTransactionsAllViewMode,
                child: SegmentedButton<TransactionView>(
                  segments: [
                    ButtonSegment(
                        value: TransactionView.list,
                        label: Text(l10n.expensesTransactionsAllListView)),
                    ButtonSegment(
                        value: TransactionView.calendar,
                        label: Text(l10n.expensesTransactionsAllCalendarView)),
                  ],
                  selected: {view},
                  onSelectionChanged: (s) => onViewChanged(s.first),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.bodySmall),
          Text(value, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}