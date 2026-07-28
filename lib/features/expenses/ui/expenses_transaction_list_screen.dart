import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';

/// S1 — Account-scoped transaction list screen.
class ExpensesTransactionListScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionListScreen({
    super.key,
    required this.accountId,
    this.showAppBar = false,
  });

  final String accountId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionListScreen> createState() =>
      _ExpensesTransactionListScreenState();
}

class _ExpensesTransactionListScreenState
    extends ConsumerState<ExpensesTransactionListScreen> {
  TransactionType? _typeFilter;

  @override
  void initState() {
    super.initState();
  }

  List<TransactionOut> _getFilteredTransactions(List<TransactionOut> all) {
    if (_typeFilter == null) return all;
    return all.where((t) => t.type == _typeFilter).toList();
  }

  Map<String, List<TransactionOut>> _groupTransactionsByDate(
    List<TransactionOut> transactions,
    AppLocalizations l10n,
  ) {
    final Map<String, List<TransactionOut>> map = {};
    for (final tx in transactions) {
      final dateStr = _formatDate(tx.date, l10n);
      if (!map.containsKey(dateStr)) {
        map[dateStr] = [];
      }
      map[dateStr]!.add(tx);
    }
    return map;
  }

  String _formatDate(DateTime? date, AppLocalizations l10n) {
    if (date == null) return '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final d = DateTime(date.year, date.month, date.day);

    if (d == today) return l10n.expensesTransactionToday;
    if (d == yesterday) return l10n.expensesTransactionYesterday;
    return DateFormat.yMMMd().format(date);
  }

  double _calculateBalance(List<TransactionOut> txs) {
    double total = 0.0;
    for (final tx in txs) {
      final amount = double.tryParse(tx.amount) ?? 0.0;
      if (tx.type == TransactionType.income) {
        total += amount;
      } else if (tx.type == TransactionType.expense) {
        total -= amount;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(transactionListControllerProvider(widget.accountId));

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(
          '${Routes.expensesTransactionCreate_}?accountId=${widget.accountId}',
        ),
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesTransactionAddTitle),
      ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          child: _buildBody(context, state, l10n, colors),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TransactionListState state,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    if (state.status == TransactionListStatus.initial ||
        (state.status == TransactionListStatus.loading && state.transactions.isEmpty)) {
      return const LoadingView();
    }

    if (state.status == TransactionListStatus.error && state.transactions.isEmpty) {
      return ErrorView(
        message: l10n.expensesTransactionListLoadError,
        onRetry: () => ref
            .read(transactionListControllerProvider(widget.accountId).notifier)
            .load(),
      );
    }

    final filtered = _getFilteredTransactions(state.transactions);
    final grouped = _groupTransactionsByDate(filtered, l10n);
    final balance = _calculateBalance(state.transactions);
    final balanceStr = NumberFormat('#,##0.00').format(balance);
    final txCount = state.transactions.length;

    return CustomScrollView(
      slivers: [
        if (widget.showAppBar)
          SliverAppBar(
            title: Text(l10n.expensesTransactionTitle),
            pinned: true,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: HoomiOneUiViewingHeader(
                title: l10n.expensesTransactionTitle,
                subtitle: 'Total: $balanceStr • $txCount transactions',
              ),
            ),
          )
        else
          SliverToBoxAdapter(
            child: HoomiOneUiViewingHeader(
              title: l10n.expensesTransactionTitle,
              subtitle: 'Total: $balanceStr • $txCount transactions',
            ),
          ),
        if (state.status == TransactionListStatus.error)
          SliverToBoxAdapter(
            child: HoomiInlineErrorBanner(
              message: l10n.expensesTransactionListLoadError,
              retryLabel: l10n.commonRetry,
              onRetry: () => ref
                  .read(transactionListControllerProvider(widget.accountId).notifier)
                  .load(),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
              vertical: HoomiSpacing.md,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    selected: _typeFilter == null,
                    onSelected: () => setState(() => _typeFilter = null),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _FilterChip(
                    label: l10n.expensesTransactionTypeIncome,
                    selected: _typeFilter == TransactionType.income,
                    onSelected: () =>
                        setState(() => _typeFilter = TransactionType.income),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _FilterChip(
                    label: l10n.expensesTransactionTypeExpense,
                    selected: _typeFilter == TransactionType.expense,
                    onSelected: () =>
                        setState(() => _typeFilter = TransactionType.expense),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _FilterChip(
                    label: l10n.expensesTransactionTypeTransfer,
                    selected: _typeFilter == TransactionType.transfer,
                    onSelected: () =>
                        setState(() => _typeFilter = TransactionType.transfer),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (filtered.isEmpty)
          SliverFillRemaining(
            child: EmptyStateView(
              icon: Icons.receipt_long_outlined,
              title: l10n.expensesTransactionListEmpty,
              subtitle: l10n.expensesTransactionListEmptyBody,
            ),
          )
        else
          for (final entry in grouped.entries) ...[
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickyHeaderDelegate(
                title: entry.key,
                color: colors.surface,
                textColor: colors.inkMuted,
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final tx = entry.value[index];
                  return _TransactionTile(
                    transaction: tx,
                    onTap: () => context.push(
                      Routes.expensesTransactionDetail_(txId: tx.id),
                    ),
                  );
                },
                childCount: entry.value.length,
              ),
            ),
          ],
        const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      showCheckmark: false,
      backgroundColor: colors.surfaceAlt,
      selectedColor: colors.accentSoft,
      labelStyle: TextStyle(
        color: selected ? colors.accentInk : colors.ink,
        fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}

class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  _StickyHeaderDelegate({
    required this.title,
    required this.color,
    required this.textColor,
  });

  final String title;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: color,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
        vertical: HoomiSpacing.sm,
      ),
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  @override
  double get maxExtent => 40.0;
  @override
  double get minExtent => 40.0;
  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return title != oldDelegate.title ||
        color != oldDelegate.color ||
        textColor != oldDelegate.textColor;
  }
}

// ─── Transaction Tile ─────────────────────────────────────────────────────────

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction, required this.onTap});

  final TransactionOut transaction;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final Color iconColor;
    final String amountPrefix;
    final Color amountColor;

    switch (transaction.type) {
      case TransactionType.income:
        iconColor = colors.success;
        amountPrefix = '+';
        amountColor = colors.success;
        break;
      case TransactionType.expense:
        iconColor = colors.danger;
        amountPrefix = '-';
        amountColor = colors.danger;
        break;
      case TransactionType.transfer:
      case TransactionType.modifyBalance:
        iconColor = colors.ink;
        amountPrefix = '';
        amountColor = colors.ink;
        break;
    }

    final String typeLabel;
    switch (transaction.type) {
      case TransactionType.income:
        typeLabel = l10n.expensesTransactionTypeIncome;
        break;
      case TransactionType.expense:
        typeLabel = l10n.expensesTransactionTypeExpense;
        break;
      case TransactionType.transfer:
      case TransactionType.modifyBalance:
        typeLabel = l10n.expensesTransactionTypeTransfer;
        break;
    }

    final title = transaction.merchant.isNotEmpty
        ? transaction.merchant
        : (transaction.categoryId ?? typeLabel);
    final amountStr = NumberFormat('#,##0.00').format(transaction.amount);

    final timeStr = transaction.date != null
        ? DateFormat.jm().format(transaction.date!)
        : '';

    return Semantics(
      button: true,
      label: '$title, $amountPrefix$amountStr, $timeStr',
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.xs,
        ),
        leading: CircleAvatar(
          backgroundColor: iconColor.withValues(alpha: 0.15),
          child: Icon(
            transaction.type == TransactionType.income
                ? Icons.arrow_downward
                : transaction.type == TransactionType.expense
                ? Icons.arrow_upward
                : transaction.type == TransactionType.transfer
                ? Icons.swap_horiz
                : Icons.tune,
            color: iconColor,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w500, color: colors.ink),
        ),
        subtitle: Text(
          [transaction.accountId, timeStr].where((s) => s.isNotEmpty).join(' • '),
          style: TextStyle(fontSize: 12, color: colors.inkMuted),
        ),
        trailing: Text(
          '$amountPrefix$amountStr',
          style: TextStyle(fontWeight: FontWeight.w600, color: amountColor, fontSize: 16),
        ),
        onTap: onTap,
      ),
    );
  }
}
