import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';

class TransactionTable extends StatelessWidget {
  const TransactionTable({
    super.key,
    required this.data,
    required this.accountsById,
    required this.categoriesById,
    required this.selectedIds,
    required this.onToggleRow,
    required this.onEdit,
    required this.onDelete,
    required this.onTap,
  });

  final TransactionListOut data;
  final Map<String, AccountOut> accountsById;
  final Map<String, CategoryOut> categoriesById;
  final Set<String> selectedIds;
  final ValueChanged<String?> onToggleRow;
  final void Function(String) onEdit;
  final void Function(String) onDelete;
  final void Function(String) onTap;

  String _sign(TransactionType t) => switch (t) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          DataColumn(label: Text(l10n.expensesTransactionsAllSortDate)),
          DataColumn(label: Text(l10n.expensesTransactionsAllSortType)),
          const DataColumn(label: Text('Comment')),
          DataColumn(label: Text(l10n.expensesTransactionCategoryLabel)),
          const DataColumn(label: Text('Account')),
          DataColumn(label: Text(l10n.expensesTagsTitle)),
          DataColumn(label: Text(l10n.expensesTransactionsAllSortAmount), numeric: true),
          const DataColumn(label: Text('')),
        ],
        rows: data.transactions.map((t) {
          final acc = accountsById[t.accountId];
          final cat = categoriesById[t.categoryId ?? ''];
          return DataRow(
            selected: selectedIds.contains(t.id),
            onSelectChanged: (_) => onToggleRow(t.id),
            cells: [
              DataCell(Text(t.date == null
                  ? '-'
                  : DateFormat.yMd().format(t.date!))),
              DataCell(Text(t.type.name)),
              DataCell(Text(t.comment.isEmpty ? '-' : t.comment,
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              DataCell(Text(cat?.name ?? '-')),
              DataCell(Text(acc?.name ?? '-')),
              DataCell(Text(
                t.tags.isEmpty
                    ? '-'
                    : t.tags.take(3).map((x) => x.name).join(', ') +
                        (t.tags.length > 3 ? ' +${t.tags.length - 3}' : ''),
              )),
              DataCell(Text(
                  '${_sign(t.type)}${t.amount} ${acc?.currency.toUpperCase() ?? ''}')),
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => onEdit(t.id)),
                IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => onDelete(t.id)),
              ])),
            ],
          );
        }).toList(),
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        sortColumnIndex: null,
        showCheckboxColumn: false,
      ),
    );
  }
}