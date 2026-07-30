import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/transaction_query.dart';

class TransactionPagination extends StatelessWidget {
  const TransactionPagination({
    super.key,
    required this.query,
    required this.totalCount,
    required this.onPageSizeChanged,
    required this.onPrev,
    required this.onNext,
  });

  final TransactionQuery query;
  final int totalCount;
  final ValueChanged<int> onPageSizeChanged;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  int get _start => totalCount == 0 ? 0 : (query.page - 1) * query.pageSize + 1;
  int get _end {
    final e = query.page * query.pageSize;
    return e > totalCount ? totalCount : e;
  }

  bool get _isLastPage => query.page * query.pageSize >= totalCount;
  bool get _isFirstPage => query.page <= 1;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Text(l10n.expensesTransactionsAllShowing(_start, _end, totalCount)),
            const SizedBox(width: 16),
            DropdownButton<int>(
              value: query.pageSize,
              items: kTransactionPageSizeOptions
                  .map((s) => DropdownMenuItem(
                      value: s,
                      child: Text(l10n.expensesTransactionsAllPageSize(s))))
                  .toList(),
              onChanged: (v) {
                if (v != null) onPageSizeChanged(v);
              },
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: 'Previous',
              onPressed: _isFirstPage ? null : onPrev,
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              tooltip: 'Next',
              onPressed: _isLastPage ? null : onNext,
            ),
          ],
        ),
      ),
    );
  }
}