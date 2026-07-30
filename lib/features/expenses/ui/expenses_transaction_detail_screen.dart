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
    // this.showAppBar = true,
  });

  final String transactionId;
  // Optional app bar integration placeholder:
  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final asyncTx = ref.watch(
      transactionDetailControllerProvider(transactionId),
    );

    return asyncTx.when(
      loading: () => Scaffold(
        // Optional app bar placeholder:
        // appBar: showAppBar ? _buildAppBar(context) : null,
        body: const SafeArea(child: LoadingView()),
      ),
      error: (e, st) => Scaffold(
        // Optional app bar placeholder:
        // appBar: showAppBar ? _buildAppBar(context) : null,
        body: SafeArea(
          child: ErrorView(
            message: l10n.expensesTransactionLoadError,
            onRetry: () => ref
                .read(
                  transactionDetailControllerProvider(transactionId).notifier,
                )
                .reload(),
          ),
        ),
      ),
      data: (tx) => Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        // Optional app bar placeholder:
        // appBar: showAppBar ? _buildAppBar(context) : null,
        bottomNavigationBar: HoomiOneUiBottomActionBar(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.danger,
                      side: BorderSide(color: colors.danger),
                    ),
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: Text(l10n.expensesTransactionDeleteConfirm),
                    onPressed: () => _showDeleteSheet(context, ref, l10n, tx),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(l10n.expensesTransactionsTitle),
                    onPressed: () => context.push(
                      Routes.expensesTransactionEdit_(txId: transactionId),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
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

  /// Optional app bar builder placeholder.
  /// Un-comment when optional app bar support is enabled across the shell.
  /*
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(l10n.expensesTransactionDetailTitle),
      actions: [
        IconButton(
          icon: const Icon(Icons.edit_outlined),
          tooltip: l10n.expensesTransactionsTitle,
          onPressed: () => context.push(
            Routes.expensesTransactionEdit_(txId: transactionId),
          ),
        ),
      ],
    );
  }
  */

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
          padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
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
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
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

    final formattedAmount = double.tryParse(transaction.amount) != null
        ? NumberFormat('#,##0.00').format(double.parse(transaction.amount))
        : transaction.amount;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiOneUi.minimumSideMargin,
        HoomiSpacing.md,
        HoomiOneUi.minimumSideMargin,
        HoomiSpacing.xl2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // When optional app bar support is enabled, hide this page header so the
          // title and navigation action remain single-source.
          HoomiOneUiViewingHeader(
            title: l10n.expensesTransactionDetailTitle,
            subtitle: typeLabel,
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
                  style: HoomiOneUi.subList(
                    context,
                  )?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  formattedAmount,
                  style: HoomiOneUi.expandedTitle(
                    context,
                  )?.copyWith(color: amountColor, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),

          // Transaction details interaction block
          HoomiOneUiInteractionBlock(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              children: [
                // Account
                _DetailRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: l10n.expensesTransactionWalletLabel,
                  value: transaction.accountId,
                ),
                // Date & Time
                if (transaction.date != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.calendar_today_outlined,
                    label: l10n.expensesTransactionDateLabel,
                    value: DateFormat.yMMMd().add_jm().format(
                      transaction.date!,
                    ),
                  ),
                ],
                // Category
                if (transaction.categoryId != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.label_outline,
                    label: l10n.expensesTransactionCategoryLabel,
                    value: transaction.categoryId!,
                  ),
                ],
                // Payee
                if (transaction.merchant.isNotEmpty) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.person_outline,
                    label: l10n.expensesTransactionPayeeLabel,
                    value: transaction.merchant,
                  ),
                ],
                // Notes
                if (transaction.comment.isNotEmpty) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.notes_outlined,
                    label: l10n.expensesTransactionNotesLabel,
                    value: transaction.comment,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),

          // Pictures gallery (Phase 107 — UI-10).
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
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: colors.surfaceAlt,
            foregroundColor: colors.inkSoft,
            radius: 18,
            child: Icon(icon, size: 18),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: HoomiOneUi.subList(
                    context,
                  )?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: HoomiOneUi.mainList(
                    context,
                  )?.copyWith(color: colors.ink, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
