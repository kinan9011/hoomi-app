import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hidden_amount_text.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/expenses_models.dart';
import '../../models/expenses_money.dart';

/// Design sign for a transaction amount (`eur(n, sign)`,
/// `hoomi-core.jsx:119`): "+" for income, "−" (U+2212) for expense, none for
/// transfers and balance changes.
String transactionAmountSign(TransactionType type) => switch (type) {
  TransactionType.income => '+',
  TransactionType.expense => '−',
  _ => '',
};

/// Amount colour: income in the ok tone, everything else ink (design
/// `t.amt > 0 ? T.ok.fg : T.ink`).
Color transactionAmountColor(BuildContext context, TransactionType type) {
  final g = context.glass;
  return type == TransactionType.income ? g.ok.fg : g.ink;
}

IconData transactionTypeIcon(TransactionType type) => switch (type) {
  TransactionType.income => Icons.arrow_downward_rounded,
  TransactionType.expense => Icons.arrow_upward_rounded,
  TransactionType.transfer => Icons.swap_horiz_rounded,
  TransactionType.modifyBalance => Icons.tune_rounded,
};

/// One transaction as a glass list row (`Row`, `hoomi-screens2.jsx:156`):
/// 44 px type thumb, merchant, "category • comment · time", signed amount
/// (masked while `hideAmount`) and the wallet name.
class TransactionListRow extends StatelessWidget {
  const TransactionListRow({
    super.key,
    required this.tx,
    required this.account,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    this.isSelected = false,
    this.onSelectToggle,
  });

  final TransactionOut tx;
  final AccountOut? account;
  final CategoryOut? category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isSelected;
  final ValueChanged<bool?>? onSelectToggle;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : (category?.name ?? account?.name ?? '');
    final ts = tx.date;
    final locale = Localizations.localeOf(context).toString();
    final time = ts == null ? '' : DateFormat.Hm(locale).format(ts);
    final amount =
        '${transactionAmountSign(tx.type)}'
        '${formatExpensesMoney(context, tx.displayAmount, currency: account?.currency)}';
    final sub = [
      if (category != null) category!.name,
      if (tx.comment.isNotEmpty) tx.comment,
      if (time.isNotEmpty) time,
    ].join(' · ');

    final row = HRow(
      onTap: onTap,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onSelectToggle != null) ...[
            Checkbox(value: isSelected, onChanged: onSelectToggle),
            const SizedBox(width: 2),
          ],
          // Income in the ok tone, everything else in the Money hue.
          if (tx.type == TransactionType.income)
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: g.ok.bg,
                // Same corner as HThumb.
                borderRadius: BorderRadius.circular(
                  math.min(44 * 0.3, g.radius * 0.7),
                ),
              ),
              child: Icon(
                transactionTypeIcon(tx.type),
                size: 44 * 0.48,
                color: g.ok.fg,
              ),
            )
          else
            HThumb(
              icon: transactionTypeIcon(tx.type),
              hue: HoomiModule.expenses.hue,
              size: 44,
            ),
        ],
      ),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: sub.isEmpty
          ? null
          : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 150),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            HiddenAmountText(
              text: amount,
              hidden: tx.hideAmount,
              revealKey: tx.id,
              style: hText(
                context,
                16,
                weight: FontWeight.w800,
                color: transactionAmountColor(context, tx.type),
              ),
            ),
            if (account != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  account!.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(
                    context,
                    12.5,
                    weight: FontWeight.w700,
                    color: g.inkMuted,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return Semantics(
      button: true,
      selected: isSelected,
      label:
          '$title, ${HiddenAmountText.semanticsAmount(context, amount: amount, hidden: tx.hideAmount, revealKey: tx.id)}',
      child: isSelected
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: g.accentSoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: row,
            )
          : row,
    );
  }
}
