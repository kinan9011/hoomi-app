import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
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
    this.showAppBar = true,
  });

  final String transactionId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final asyncTx = ref.watch(
      transactionDetailControllerProvider(transactionId),
    );

    return asyncTx.when(
      loading: () => Scaffold(
        appBar: showAppBar
            ? AppBar(title: Text(l10n.expensesTransactionDetailTitle))
            : null,
        body: const SafeArea(
          child: LoadingView(),
        ),
      ),
      error: (e, st) => Scaffold(
        appBar: showAppBar
            ? AppBar(title: Text(l10n.expensesTransactionDetailTitle))
            : null,
        body: SafeArea(
          child: ErrorView(
            message: l10n.expensesTransactionLoadError,
            onRetry: () => ref
                .read(transactionDetailControllerProvider(transactionId).notifier)
                .reload(),
          ),
        ),
      ),
      data: (tx) => Scaffold(
        appBar: showAppBar
            ? AppBar(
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
                    onPressed: () => _showDeleteSheet(context, ref, l10n, tx),
                  ),
                ],
              )
            : null,
        body: SafeArea(
          top: !showAppBar,
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.detailMaxContentWidth,
            child: SingleChildScrollView(
              child: _TransactionDetailBody(transaction: tx),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    TransactionOut tx,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.expensesTransactionDeleteTitle,
                style: HoomiOneUi.title(ctx),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesTransactionDeleteBody,
                style: HoomiOneUi.body(ctx),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.expensesTransactionDeleteConfirm),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              FilledButton.tonal(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.expensesTransactionDeleteCancel),
              ),
            ],
          ),
        ),
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    try {
      await ref
          .read(transactionListControllerProvider(tx.accountId).notifier)
          .deleteOne(transactionId);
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
        amountColor = colors.success;
      case TransactionType.expense:
        amountColor = colors.danger;
      case TransactionType.transfer:
      case TransactionType.modifyBalance:
        amountColor = colors.ink;
    }

    final String typeLabel;
    switch (transaction.type) {
      case TransactionType.income:
        typeLabel = l10n.expensesTransactionTypeIncome;
      case TransactionType.expense:
        typeLabel = l10n.expensesTransactionTypeExpense;
      case TransactionType.transfer:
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
          // Header with Badge
          Row(
            children: [
              FilterChip(
                label: Text(typeLabel),
                selected: true,
                onSelected: (_) {},
                showCheckmark: false,
                backgroundColor: amountColor.withValues(alpha: 0.1),
                selectedColor: amountColor.withValues(alpha: 0.1),
                labelStyle: TextStyle(
                  color: amountColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          // Amount Focus Block
          HoomiOneUiFocusBlock(
            padding: const EdgeInsets.all(HoomiOneUi.sectionSpacing),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.expensesTransactionAmountLabel,
                  style: TextStyle(fontSize: 14, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  NumberFormat('#,##0.00').format(
                    double.tryParse(transaction.amount) ?? 0,
                  ),
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: amountColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          // Account
          _DetailRow(
            icon: Icons.account_balance_wallet_outlined,
            label: l10n.expensesTransactionWalletLabel,
            value: transaction.accountId,
          ),
          Divider(color: colors.hairlineSoft),
          // Date & Time
          if (transaction.date != null) ...[
            _DetailRow(
              icon: Icons.calendar_today_outlined,
              label: l10n.expensesTransactionDateLabel,
              value: DateFormat.yMMMd().add_jm().format(transaction.date!),
            ),
            Divider(color: colors.hairlineSoft),
          ],
          // Category
          if (transaction.categoryId != null) ...[
            _DetailRow(
              icon: Icons.label_outline,
              label: l10n.expensesTransactionCategoryLabel,
              value: transaction.categoryId!,
            ),
            Divider(color: colors.hairlineSoft),
          ],
          // Payee
          if (transaction.merchant.isNotEmpty) ...[
            _DetailRow(
              icon: Icons.person_outline,
              label: l10n.expensesTransactionPayeeLabel,
              value: transaction.merchant,
            ),
            Divider(color: colors.hairlineSoft),
          ],
          // Notes
          if (transaction.comment.isNotEmpty) ...[
            _DetailRow(
              icon: Icons.notes_outlined,
              label: l10n.expensesTransactionNotesLabel,
              value: transaction.comment,
            ),
            Divider(color: colors.hairlineSoft),
          ],
          // Pictures gallery (Phase 107 — UI-10).
          const SizedBox(height: HoomiSpacing.md),
          TransactionPicturesGallery(transactionId: transaction.id),
        ],
      ),
    );
  }
}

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
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.inkSoft, size: 24),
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
