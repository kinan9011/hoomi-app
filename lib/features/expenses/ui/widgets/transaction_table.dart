import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hidden_amount_text.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../models/transaction_list_out.dart';
import '../../models/expenses_money.dart';

/// One UI compliant data table for transaction listings on tablet and desktop screens.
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

  String _sign(TransactionType t) => switch (t) {
    TransactionType.income => '+',
    TransactionType.expense => '-',
    _ => '',
  };

  Color _typeColor(TransactionType t, HoomiColors colors) => switch (t) {
    TransactionType.income => colors.success,
    TransactionType.expense => colors.danger,
    _ => colors.ink,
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
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final dateFormat = DateFormat.yMd(
      Localizations.localeOf(context).toString(),
    );

    return HoomiOneUiFocusBlock(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HoomiOneUi.focusBlockRadius),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(
              Theme.of(context).colorScheme.surfaceContainerLow,
            ),
            dataRowMinHeight: 56,
            dataRowMaxHeight: 64,
            horizontalMargin: HoomiOneUi.minimumSideMargin,
            columnSpacing: HoomiSpacing.md,
            columns: [
              DataColumn(
                label: Text(
                  l10n.expensesTransactionsAllSortDate,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTransactionsAllSortType,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTableCommentColumn,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTransactionCategoryLabel,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTableAccountColumn,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTagsTitle,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTransactionsAllSortAmount,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
                numeric: true,
              ),
              DataColumn(
                label: Text(
                  l10n.expensesTableActionsColumn,
                  style: HoomiOneUi.subheader(context)?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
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
                      style: HoomiOneUi.body(
                        context,
                      )?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    HoomiMetaChip(
                      icon: Icons.label_outline,
                      label: _typeLabel(t.type, l10n),
                      color: _typeColor(t.type, colors),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(
                      t.comment.isEmpty ? '-' : t.comment,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: HoomiOneUi.body(context),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(
                      cat?.name ?? '-',
                      style: HoomiOneUi.body(
                        context,
                      )?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Text(acc?.name ?? '-', style: HoomiOneUi.body(context)),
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
                      style: HoomiOneUi.subList(
                        context,
                      )?.copyWith(color: colors.inkMuted),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    HiddenAmountText(
                      text: '${_sign(t.type)}$formattedAmount',
                      hidden: t.hideAmount,
                      revealKey: t.id,
                      style: HoomiOneUi.body(context)?.copyWith(
                        color: _typeColor(t.type, colors),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onTap: () => onTap(t.id),
                  ),
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          tooltip: l10n.edit,
                          onPressed: () => onEdit(t.id),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: colors.danger,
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
