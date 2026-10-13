import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hidden_amount_text.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../models/expenses_models.dart';
import '../../models/expenses_money.dart';

/// One UI compliant list item row for an individual transaction.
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

  Color _amountColor(BuildContext context, HoomiColors colors) {
    switch (tx.type) {
      case TransactionType.income:
        return colors.success;
      case TransactionType.expense:
        return colors.danger;
      default:
        return colors.ink;
    }
  }

  String _sign() => switch (tx.type) {
    TransactionType.income => '+',
    TransactionType.expense => '-',
    _ => '',
  };

  IconData _iconForType() => switch (tx.type) {
    TransactionType.income => Icons.arrow_downward_rounded,
    TransactionType.expense => Icons.arrow_upward_rounded,
    TransactionType.transfer => Icons.swap_horiz_rounded,
    TransactionType.modifyBalance => Icons.tune_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : (category?.name ?? account?.name ?? '');
    final ts = tx.date;
    final locale = Localizations.localeOf(context).toString();
    final time = ts == null ? '' : DateFormat.Hm(locale).format(ts);
    final formattedAmount = formatExpensesMoney(
      context,
      tx.displayAmount,
      currency: account?.currency,
    );

    return Semantics(
      button: true,
      label:
          '$title, ${HiddenAmountText.semanticsAmount(context, amount: '${_sign()}$formattedAmount', hidden: tx.hideAmount, revealKey: tx.id)}',
      child: Material(
        color: isSelected
            ? colors.accent.withValues(alpha: 0.08)
            : Theme.of(context).colorScheme.surface,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
              vertical: HoomiSpacing.md,
            ),
            child: Row(
              children: [
                if (onSelectToggle != null) ...[
                  Checkbox(value: isSelected, onChanged: onSelectToggle),
                  const SizedBox(width: HoomiSpacing.xs),
                ],
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _amountColor(
                      context,
                      colors,
                    ).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                  child: Icon(
                    _iconForType(),
                    color: _amountColor(context, colors),
                    size: 20,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: HoomiOneUi.mainList(context)?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          if (category != null) ...[
                            Flexible(
                              child: Text(
                                category!.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: HoomiOneUi.subList(context)?.copyWith(
                                  color: colors.inkMuted,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            if (tx.comment.isNotEmpty || time.isNotEmpty)
                              Text(
                                ' • ',
                                style: TextStyle(color: colors.inkSoft),
                              ),
                          ],
                          if (tx.comment.isNotEmpty) ...[
                            Expanded(
                              child: Text(
                                tx.comment,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: HoomiOneUi.subList(context)?.copyWith(
                                  color: colors.inkMuted,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (time.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          time,
                          style: HoomiOneUi.subList(
                            context,
                          )?.copyWith(color: colors.inkSoft, fontSize: 12),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HiddenAmountText(
                      text: '${_sign()}$formattedAmount',
                      hidden: tx.hideAmount,
                      revealKey: tx.id,
                      style: HoomiOneUi.mainList(context)?.copyWith(
                        color: _amountColor(context, colors),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (account != null) ...[
                      const SizedBox(height: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        constraints: const BoxConstraints(maxWidth: 120),
                        child: Text(
                          account!.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: HoomiOneUi.subList(context)?.copyWith(
                            color: colors.inkMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
