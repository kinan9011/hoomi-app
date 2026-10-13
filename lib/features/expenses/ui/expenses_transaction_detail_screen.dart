import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hidden_amount_text.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_transaction_pictures.dart';
import '../models/expenses_money.dart';

/// S2 — Transaction detail screen with attachment support.
class ExpensesTransactionDetailScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionDetailScreen({
    super.key,
    required this.transactionId,
    // this.showAppBar = true,
  });

  final String transactionId;
  // Optional app bar integration placeholder:
  // final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionDetailScreen> createState() =>
      _ExpensesTransactionDetailScreenState();
}

class _ExpensesTransactionDetailScreenState
    extends ConsumerState<ExpensesTransactionDetailScreen> {
  bool _deleting = false;

  String get transactionId => widget.transactionId;

  @override
  Widget build(BuildContext context) {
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
            retryLabel: l10n.commonRetry,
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
                    onPressed: _deleting
                        ? null
                        : () => _showDeleteSheet(context, l10n, tx),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: Text(l10n.edit),
                    onPressed: _deleting
                        ? null
                        : () => context.push(
                            Routes.expensesTransactionEdit_(
                              txId: transactionId,
                            ),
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
            child: RefreshIndicator.adaptive(
              onRefresh: () => ref
                  .read(
                    transactionDetailControllerProvider(transactionId).notifier,
                  )
                  .load(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: _TransactionDetailBody(transaction: tx),
              ),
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

    if (confirmed != true || !context.mounted || _deleting) return;

    setState(() => _deleting = true);
    try {
      await ref.read(expensesRepositoryProvider).deleteTransaction(tx.id);
    } catch (_) {
      if (!context.mounted) return;
      setState(() => _deleting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeleteError)),
      );
      return;
    }
    if (!context.mounted) return;
    // Refresh the lists the user returns to (all + both wallets).
    refreshTransactionViews(ref, accountIds: {tx.accountId, tx.destAccountId});
    final messenger = ScaffoldMessenger.of(context);
    context.pop(true);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesTransactionDeletedSuccess)),
    );
  }
}

// ─── Detail Body ──────────────────────────────────────────────────────────────

class _TransactionDetailBody extends ConsumerWidget {
  const _TransactionDetailBody({required this.transaction});

  final TransactionOut transaction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final accounts = ref.watch(accountListControllerProvider).accounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    AccountOut? accountById(String? id) =>
        id == null ? null : accounts.where((a) => a.id == id).firstOrNull;
    final account = accountById(transaction.accountId);
    final destAccount = accountById(transaction.destAccountId);
    final category = transaction.categoryId == null
        ? null
        : categories.where((c) => c.id == transaction.categoryId).firstOrNull;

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
        typeLabel = l10n.expensesTransactionTypeTransfer;
      case TransactionType.modifyBalance:
        typeLabel = l10n.expensesTransactionTypeModifyBalance;
    }

    final formattedAmount = formatExpensesMoney(
      context,
      transaction.displayAmount,
      currency: account?.currency,
    );
    final showDestAmount =
        transaction.type == TransactionType.transfer &&
        transaction.destAmount != '0' &&
        destAccount != null &&
        destAccount.currency.toLowerCase() !=
            (account?.currency ?? '').toLowerCase();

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
                HiddenAmountText(
                  text: formattedAmount,
                  hidden: transaction.hideAmount,
                  revealKey: transaction.id,
                  alignment: AlignmentDirectional.centerStart,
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
                  value: account?.name ?? '—',
                ),
                if (transaction.type == TransactionType.transfer &&
                    transaction.destAccountId != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.swap_horiz,
                    label: l10n.expensesTransactionDestWalletLabel,
                    value: destAccount?.name ?? '—',
                  ),
                ],
                if (showDestAmount) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.currency_exchange,
                    label: l10n.expensesFormDestAmountLabel,
                    value: formatExpensesMoney(
                      context,
                      transaction.displayDestAmount,
                      currency: destAccount.currency,
                    ),
                    hideValue: transaction.hideAmount,
                    revealKey: transaction.id,
                  ),
                ],
                // Date & Time
                if (transaction.date != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.calendar_today_outlined,
                    label: l10n.expensesTransactionDateLabel,
                    value: DateFormat.yMMMd(
                      locale,
                    ).add_jm().format(transaction.date!),
                  ),
                ],
                // Category
                if (transaction.categoryId != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.label_outline,
                    label: l10n.expensesTransactionCategoryLabel,
                    value: category?.name ?? '—',
                  ),
                ],
                if (transaction.tags.isNotEmpty) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.sell_outlined,
                    label: l10n.expensesFormTagsLabel,
                    value: transaction.tags.map((t) => t.name).join(', '),
                  ),
                ],
                if ((transaction.locationName ?? '').isNotEmpty ||
                    transaction.geoLatitude != null) ...[
                  const Divider(height: HoomiSpacing.md),
                  _DetailRow(
                    icon: Icons.place_outlined,
                    label: l10n.expensesFormLocationTitle,
                    value: (transaction.locationName ?? '').isNotEmpty
                        ? transaction.locationName!
                        : '${transaction.geoLatitude!.toStringAsFixed(5)}, '
                              '${transaction.geoLongitude?.toStringAsFixed(5) ?? ''}',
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
    this.hideValue = false,
    this.revealKey,
  });

  final IconData icon;
  final String label;
  final String value;

  /// Masks [value] as a hidden amount (transaction `hideAmount`).
  final bool hideValue;
  final String? revealKey;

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
                if (hideValue)
                  HiddenAmountText(
                    text: value,
                    hidden: true,
                    revealKey: revealKey,
                    alignment: AlignmentDirectional.centerStart,
                    style: HoomiOneUi.mainList(
                      context,
                    )?.copyWith(color: colors.ink, fontWeight: FontWeight.w500),
                  )
                else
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
