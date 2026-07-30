import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';

class TransactionListRow extends StatelessWidget {
  const TransactionListRow({
    super.key,
    required this.tx,
    required this.account,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionOut tx;
  final AccountOut? account;
  final CategoryOut? category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  Color _amountColor(BuildContext context) {
    switch (tx.type) {
      case TransactionType.income:
        return Colors.green.shade700;
      case TransactionType.expense:
        return Theme.of(context).colorScheme.error;
      default:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _sign() => switch (tx.type) {
        TransactionType.income => '+',
        TransactionType.expense => '-',
        _ => '',
      };

  @override
  Widget build(BuildContext context) {
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : (category?.name ?? account?.name ?? '');
    final ts = tx.date;
    final time = ts == null ? '' : DateFormat.Hm().format(ts);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  if (tx.comment.isNotEmpty)
                    Text(tx.comment, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(time, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${_sign()}${tx.amount}',
                  style: TextStyle(
                    color: _amountColor(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (account != null)
                  Text(
                    account!.currency.toUpperCase(),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}