import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hidden_amount_text.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';
import '../../models/expenses_money.dart';
import 'transaction_list_row.dart';

/// Transaction data table for tablet and desktop widths, in a glass card.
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
    this.onSelectAll,
  });

  final TransactionListOut data;
  final Map<String, AccountOut> accountsById;
  final Map<String, CategoryOut> categoriesById;
  final Set<String> selectedIds;
  final ValueChanged<String?> onToggleRow;
  final void Function(String) onEdit;
  final void Function(String) onDelete;
  final void Function(String) onTap;

  /// Header "select all" checkbox. Without it DataTable would call every
  /// row's toggle, which inverts a partial selection instead of selecting all.
  final ValueChanged<bool?>? onSelectAll;

  HTone? _typeTone(TransactionType t) => switch (t) {
    TransactionType.income => HTone.ok,
    TransactionType.expense => HTone.danger,
    _ => null,
  };

  String _typeLabel(TransactionType t, AppLocalizations l10n) => switch (t) {
    TransactionType.modifyBalance => l10n.expensesTransactionTypeModifyBalance,
    TransactionType.income => l10n.expensesTransactionTypeIncome,
    TransactionType.expense => l10n.expensesTransactionTypeExpense,
    TransactionType.transfer => l10n.expensesTransactionTypeTransfer,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final head = hText(context, 13, weight: FontWeight.w700, color: g.inkMuted);
    final body = hText(context, 14);
    final dateFormat = DateFormat.yMd(
      Localizations.localeOf(context).toString(),
    );

    return GlassCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(g.radius),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(g.field),
            dividerThickness: 1,
            dataRowMinHeight: 56,
            dataRowMaxHeight: 64,
            horizontalMargin: 16,
            columnSpacing: HoomiSpacing.md,
            columns: [
              DataColumn(
                label: Text(l10n.expensesTransactionsAllSortDate, style: head),
              ),
              DataColumn(
                label: Text(l10n.expensesTransactionsAllSortType, style: head),
              ),
              DataColumn(
                label: Text(l10n.expensesTableCommentColumn, style: head),
              ),
              DataColumn(
                label: Text(l10n.expensesTransactionCategoryLabel, style: head),
              ),
              DataColumn(
                label: Text(l10n.expensesTableAccountColumn, style: head),
              ),
              DataColumn(label: Text(l10n.expensesTagsTitle, style: head)),
              DataColumn(
                label: Text(
                  l10n.expensesTransactionsAllSortAmount,
                  style: head,
                ),
                numeric: true,
              ),
              DataColumn(
                label: Text(l10n.expensesTableActionsColumn, style: head),
              ),
            ],
            rows: data.transactions.map((t) {
              final acc = accountsById[t.accountId];
              final cat = categoriesById[t.categoryId ?? ''];
              final formattedAmount = formatExpensesMoney(
                context,
                t.displayAmount,
                currency: acc?.currency,
              );

              return DataRow(
                selected: selectedIds.contains(t.id),
                onSelectChanged: (_) => onToggleRow(t.id),
                cells: [
                  DataCell(
                    Text(
                      t.date == null ? '-' : dateFormat.format(t.date!),
                      style: body,
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    HPill(
                      label: _typeLabel(t.type, l10n),
                      tone: _typeTone(t.type) ?? HTone.info,
                      icon: transactionTypeIcon(t.type),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(
                      t.comment.isEmpty ? '-' : t.comment,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body,
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(cat?.name ?? '-', style: body),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(acc?.name ?? '-', style: body),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(
                      t.tags.isEmpty
                          ? '-'
                          : t.tags.take(3).map((x) => x.name).join(', ') +
                                (t.tags.length > 3
                                    ? ' +${t.tags.length - 3}'
                                    : ''),
                      style: hText(context, 13, color: g.inkMuted),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    HiddenAmountText(
                      text: '${transactionAmountSign(t.type)}$formattedAmount',
                      hidden: t.hideAmount,
                      revealKey: t.id,
                      style: hText(
                        context,
                        15,
                        weight: FontWeight.w800,
                        color: transactionAmountColor(context, t.type),
                      ),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.edit_rounded,
                            size: 20,
                            color: g.inkSoft,
                          ),
                          tooltip: l10n.edit,
                          onPressed: () => onEdit(t.id),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                            color: g.danger.fg,
                          ),
                          tooltip: l10n.delete,
                          onPressed: () => onDelete(t.id),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
            showCheckboxColumn: true,
            onSelectAll: onSelectAll,
          ),
        ),
      ),
    );
  }
}
