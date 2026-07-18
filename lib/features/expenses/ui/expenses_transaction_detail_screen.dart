import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_transaction_pictures.dart';

/// S2 — Transaction detail screen with attachment support.
class ExpensesTransactionDetailScreen extends ConsumerWidget {
  const ExpensesTransactionDetailScreen({
    super.key,
    required this.transactionId,
  });

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final asyncTx = ref.watch(
      transactionDetailControllerProvider(transactionId),
    );

    return asyncTx.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTransactionDetailTitle)),
        body: const SafeArea(
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (e, st) => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTransactionDetailTitle)),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: HoomiSpacing.md),
                Text(l10n.expensesTransactionLoadError),
                const SizedBox(height: HoomiSpacing.md),
                TextButton(
                  onPressed: () => ref
                      .read(
                        transactionDetailControllerProvider(
                          transactionId,
                        ).notifier,
                      )
                      .reload(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (tx) => Scaffold(
        appBar: AppBar(
          title: Text(l10n.expensesTransactionDetailTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(
                Routes.expensesTransactionEdit_(txId: transactionId),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: Theme.of(context).extension<HoomiColors>()!.danger,
              ),
              onPressed: () => _showDeleteDialog(context, ref, l10n, tx),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: _TransactionDetailBody(transaction: tx),
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    TransactionOut tx,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.expensesTransactionDeleteTitle),
        content: Text(l10n.expensesTransactionDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.expensesTransactionDeleteCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(
                context,
              ).extension<HoomiColors>()!.danger,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.expensesTransactionDeleteConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    try {
      await ref
          .read(transactionListControllerProvider(tx.accountId).notifier)
          .delete(transactionId);
      if (!context.mounted) return;
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeletedSuccess)),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeleteError)),
      );
    }
  }
}

// ─── Detail Body ──────────────────────────────────────────────────────────────

class _TransactionDetailBody extends StatelessWidget {
  const _TransactionDetailBody({required this.transaction});

  final TransactionOut transaction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final Color amountColor;
    switch (transaction.type) {
      case TransactionType.income:
        amountColor = Colors.green;
      case TransactionType.expense:
        amountColor = Colors.red;
      case TransactionType.transfer:
        amountColor = Colors.blue;
      case TransactionType.modifyBalance:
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

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.xl2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Amount card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.expensesTransactionAmountLabel,
                  style: TextStyle(fontSize: 14, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  NumberFormat('#,##0.00').format(transaction.amount),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: amountColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          // Type
          _DetailRow(
            icon: Icons.swap_vert_outlined,
            label: l10n.expensesTransactionTypeLabel,
            value: typeLabel,
          ),
          Divider(color: colors.hairlineSoft),
          // Account
          _DetailRow(
            icon: Icons.account_balance_wallet_outlined,
            label: l10n.expensesTransactionWalletLabel,
            value: transaction.accountId,
          ),
          // Date
          if (transaction.date != null) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.calendar_today_outlined,
              label: l10n.expensesTransactionDateLabel,
              value: DateFormat.yMMMd().format(transaction.date!),
            ),
          ],
          // Category
          if (transaction.categoryId != null) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.label_outline,
              label: l10n.expensesTransactionCategoryLabel,
              value: transaction.categoryId!,
            ),
          ],
          // Payee
          if (transaction.merchant.isNotEmpty) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.person_outline,
              label: l10n.expensesTransactionPayeeLabel,
              value: transaction.merchant,
            ),
          ],
          // Notes
          if (transaction.comment.isNotEmpty) ...[
            Divider(color: colors.hairlineSoft),
            _DetailRow(
              icon: Icons.notes_outlined,
              label: l10n.expensesTransactionNotesLabel,
              value: transaction.comment,
            ),
          ],
          // Pictures gallery (Phase 107 — UI-10).
          const SizedBox(height: HoomiSpacing.lg),
          Divider(color: colors.hairlineSoft),
          const SizedBox(height: HoomiSpacing.md),
          TransactionPicturesGallery(transactionId: transaction.id),
        ],
      ),
    );
  }
}

// _AttachmentWidget + _pushExpenseEdit removed in Phase 101 (attachment field deleted; replaced by pictures in Phase 107).

// ─── Detail Row ───────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.inkSoft, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: colors.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
