import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/transaction_query.dart';

/// Glass pagination footer: "Showing a-b of N", page size, prev / next.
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
    final g = context.glass;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 6),
      child: GlassSurface(
        decoration: g.bar.copyWith(borderRadius: BorderRadius.circular(999)),
        blur: g.barBlur,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 6, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesTransactionsAllShowing(_start, _end, totalCount),
                  style: hText(
                    context,
                    13.5,
                    weight: FontWeight.w700,
                    color: g.inkSoft,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              // Flexible + isExpanded: at 320 px / 2x text the size label
              // ellipsizes instead of pushing the chevrons off screen.
              Flexible(
                child: DropdownButton<int>(
                  value: query.pageSize,
                  isExpanded: true,
                  underline: const SizedBox.shrink(),
                  borderRadius: BorderRadius.circular(g.radius),
                  icon: const Icon(Icons.arrow_drop_down_rounded, size: 22),
                  items: kTransactionPageSizeOptions
                      .map(
                        (s) => DropdownMenuItem(
                          value: s,
                          child: Text(
                            l10n.expensesTransactionsAllPageSize(s),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: hText(
                              context,
                              13.5,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) onPageSizeChanged(v);
                  },
                ),
              ),
              const SizedBox(width: 6),
              HIconButton(
                icon: Icons.chevron_left_rounded,
                label: l10n.expensesPaginationPrevious,
                onPressed: _isFirstPage ? null : onPrev,
              ),
              const SizedBox(width: 6),
              HIconButton(
                icon: Icons.chevron_right_rounded,
                label: l10n.expensesPaginationNext,
                onPressed: _isLastPage ? null : onNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
