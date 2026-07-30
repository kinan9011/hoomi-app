import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/transaction_query.dart';

/// One UI compliant pagination footer for transaction views.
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
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.expensesTransactionsAllShowing(_start, _end, totalCount),
              style: HoomiOneUi.subList(
                context,
              )?.copyWith(color: colors.inkMuted, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          DropdownButton<int>(
            value: query.pageSize,
            underline: const SizedBox.shrink(),
            icon: const Icon(Icons.arrow_drop_down, size: 20),
            items: kTransactionPageSizeOptions
                .map(
                  (s) => DropdownMenuItem(
                    value: s,
                    child: Text(
                      l10n.expensesTransactionsAllPageSize(s),
                      style: HoomiOneUi.subList(context)?.copyWith(
                        color: colors.ink,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) onPageSizeChanged(v);
            },
          ),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton(
            icon: const Icon(Icons.chevron_left_rounded),
            tooltip: l10n.expensesPaginationPrevious,
            onPressed: _isFirstPage ? null : onPrev,
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right_rounded),
            tooltip: l10n.expensesPaginationNext,
            onPressed: _isLastPage ? null : onNext,
          ),
        ],
      ),
    );
  }
}
