import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';

/// S1 — Account-scoped transaction list screen.
class ExpensesTransactionListScreen extends ConsumerWidget {
  const ExpensesTransactionListScreen({super.key, required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(transactionListControllerProvider(accountId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesTransactionTitle)),
      body: SafeArea(child: _buildBody(context, ref, state, l10n, colors)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(
          '${Routes.expensesTransactionCreate_}?accountId=$accountId',
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    TransactionListState state,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    switch (state.status) {
      case TransactionListStatus.initial:
      case TransactionListStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case TransactionListStatus.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48, color: colors.danger),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.expensesTransactionListLoadError,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextButton(
                  onPressed: () => ref
                      .read(
                        transactionListControllerProvider(accountId).notifier,
                      )
                      .load(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );

      case TransactionListStatus.loaded:
        if (state.transactions.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: colors.inkSoft,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    l10n.expensesTransactionListEmpty,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.expensesTransactionListEmptyBody,
                    style: TextStyle(color: colors.inkMuted),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          itemCount: state.transactions.length,
          separatorBuilder: (context, index) =>
              Divider(color: colors.hairlineSoft, height: 1),
          itemBuilder: (context, index) {
            final tx = state.transactions[index];
            return _TransactionTile(
              transaction: tx,
              onTap: () =>
                  context.push(Routes.expensesTransactionDetail_(txId: tx.id)),
            );
          },
        );
    }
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
        iconColor = Colors.green;
        amountPrefix = '+';
        amountColor = Colors.green;
      case TransactionType.expense:
        iconColor = Colors.red;
        amountPrefix = '-';
        amountColor = Colors.red;
      case TransactionType.transfer:
        iconColor = Colors.blue;
        amountPrefix = '';
        amountColor = Colors.blue;
      case TransactionType.modifyBalance:
        iconColor = Colors.purple;
        amountPrefix = '';
        amountColor = Colors.purple;
    }

    final String typeLabel;
    switch (transaction.type) {
      case TransactionType.income:
        typeLabel = l10n.expensesTransactionTypeIncome;
      case TransactionType.expense:
        typeLabel = l10n.expensesTransactionTypeExpense;
      case TransactionType.transfer:
        typeLabel = l10n.expensesTransactionTypeTransfer;
      case TransactionType.modifyBalance:
        typeLabel = l10n.expensesTransactionTypeTransfer;
    }

    final title = transaction.merchant.isNotEmpty
        ? transaction.merchant
        : typeLabel;
    final amountStr = NumberFormat('#,##0.00').format(transaction.amount);

    return ListTile(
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
        _formatDate(transaction.date, l10n),
        style: TextStyle(fontSize: 12, color: colors.inkMuted),
      ),
      trailing: Text(
        '$amountPrefix$amountStr',
        style: TextStyle(fontWeight: FontWeight.w600, color: amountColor),
      ),
      onTap: onTap,
    );
  }
}

// ─── Date Helper ──────────────────────────────────────────────────────────────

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
