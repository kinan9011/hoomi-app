import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hidden_amount_text.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/account_list_controller.dart';
import '../data/budget_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import 'expenses_transaction_pictures.dart';
import 'expenses_transactions_map_view.dart' show TransactionLocationPreview;
import 'widgets/category_tile.dart' show categoryIconFromName;

/// Formats one transaction's amount like the design's `eur(n, sign)`
/// (`hoomi-core.jsx:119`): `+` for income, `−` (U+2212) for expenses, no
/// sign for transfers and balance changes.
String signedTransactionMoney(
  BuildContext context,
  TransactionOut tx, {
  String? currency,
}) {
  final amount = tx.displayAmount;
  return switch (tx.type) {
    TransactionType.income =>
      '+${formatExpensesMoney(context, amount.abs(), currency: currency)}',
    TransactionType.expense =>
      '−${formatExpensesMoney(context, amount.abs(), currency: currency)}',
    _ => formatExpensesMoney(context, amount, currency: currency),
  };
}

/// Glyph for a transaction: its category icon, else one per type.
IconData transactionIcon(TransactionOut tx, CategoryOut? category) {
  if (category != null) return categoryIconFromName(category.icon);
  return switch (tx.type) {
    TransactionType.income => Icons.south_west_rounded,
    TransactionType.expense => Icons.north_east_rounded,
    TransactionType.transfer => Icons.swap_horiz_rounded,
    TransactionType.modifyBalance => Icons.tune_rounded,
  };
}

/// Transaction detail (`TxDetail`, `hoomi-details2.jsx:188`). The shell
/// draws the back bar (manifest `show_back_button`), so Edit sits beside
/// Delete at the bottom.
class ExpensesTransactionDetailScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionDetailScreen({
    super.key,
    required this.transactionId,
  });

  final String transactionId;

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
    final provider = transactionDetailControllerProvider(transactionId);
    final asyncTx = ref.watch(provider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: asyncTx.when(
        loading: () => const SafeArea(child: LoadingView()),
        error: (e, st) => SafeArea(
          child: ErrorView(
            message: l10n.expensesTransactionLoadError,
            onRetry: () => ref.read(provider.notifier).reload(),
            retryLabel: l10n.commonRetry,
          ),
        ),
        data: (tx) => GlassScreen(
          bottomBar: false,
          onRefresh: () => ref.read(provider.notifier).load(),
          children: [
            _TransactionDetailBody(
              transaction: tx,
              deleting: _deleting,
              onEdit: () => context.push(
                Routes.expensesTransactionEdit_(txId: transactionId),
              ),
              onDelete: () => _delete(context, l10n, tx),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    AppLocalizations l10n,
    TransactionOut tx,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_outline_rounded,
      title: l10n.expensesTransactionDeleteTitle,
      description: l10n.expensesTransactionDeleteBody,
      destructiveLabel: l10n.expensesTransactionDeleteConfirm,
      keepLabel: l10n.expensesTransactionDeleteCancel,
    );
    if (!confirmed || !context.mounted || _deleting) return;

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
  const _TransactionDetailBody({
    required this.transaction,
    required this.deleting,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionOut transaction;
  final bool deleting;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tx = transaction;
    final locale = Localizations.localeOf(context).toString();
    final accounts = ref.watch(accountListControllerProvider).accounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final budgets = ref.watch(budgetListControllerProvider).budgets;
    AccountOut? accountById(String? id) =>
        id == null ? null : accounts.where((a) => a.id == id).firstOrNull;
    final account = accountById(tx.accountId);
    final destAccount = accountById(tx.destAccountId);
    final category = tx.categoryId == null
        ? null
        : categories.where((c) => c.id == tx.categoryId).firstOrNull;
    // Budgets count expenses of their category, in their wallet when they
    // have one (GetBudgetProgress).
    final budget = tx.type == TransactionType.expense && tx.categoryId != null
        ? budgets
              .where(
                (b) =>
                    b.categoryId == tx.categoryId &&
                    (b.walletId == null || b.walletId == tx.accountId),
              )
              .firstOrNull
        : null;

    final typeLabel = switch (tx.type) {
      TransactionType.income => l10n.expensesTransactionTypeIncome,
      TransactionType.expense => l10n.expensesTransactionTypeExpense,
      TransactionType.transfer => l10n.expensesTransactionTypeTransfer,
      TransactionType.modifyBalance =>
        l10n.expensesTransactionTypeModifyBalance,
    };
    final walletLabel = switch (tx.type) {
      TransactionType.income => l10n.txDetailPaidInto,
      TransactionType.modifyBalance => l10n.expensesTransactionWalletLabel,
      _ => l10n.txDetailPaidFrom,
    };
    final title = tx.merchant.isNotEmpty ? tx.merchant : typeLabel;
    final subtitle = [
      if (tx.merchant.isNotEmpty) typeLabel,
      if (tx.date != null) DateFormat.yMMMd(locale).add_jm().format(tx.date!),
    ].join(' · ');
    final showDestAmount =
        tx.type == TransactionType.transfer &&
        tx.destAmount != '0' &&
        destAccount != null &&
        destAccount.currency.toLowerCase() !=
            (account?.currency ?? '').toLowerCase();
    final hasLocation =
        (tx.locationName ?? '').isNotEmpty || tx.geoLatitude != null;

    final amountStyle = hText(
      context,
      40,
      weight: FontWeight.w800,
      letterSpacing: -1,
      color: tx.type == TransactionType.income ? g.ok.fg : g.ink,
    );

    final hero = GlassCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          HThumb(
            icon: transactionIcon(tx, category),
            hue: HoomiModule.expenses.hue,
            size: 64,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: hText(context, 19, weight: FontWeight.w800),
          ),
          HiddenAmountText(
            key: const ValueKey('txDetailAmount'),
            text: signedTransactionMoney(
              context,
              tx,
              currency: account?.currency,
            ),
            hidden: tx.hideAmount,
            revealKey: tx.id,
            alignment: AlignmentDirectional.center,
            style: amountStyle,
            builder: (context, text) => FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(text, maxLines: 1, style: amountStyle),
            ),
          ),
          if (showDestAmount)
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              children: [
                Text(
                  l10n.expensesFormDestAmountLabel,
                  style: hText(context, 14.5, color: g.inkSoft),
                ),
                HiddenAmountText(
                  text: formatExpensesMoney(
                    context,
                    tx.displayDestAmount,
                    currency: destAccount.currency,
                  ),
                  hidden: tx.hideAmount,
                  revealKey: tx.id,
                  alignment: AlignmentDirectional.center,
                  style: hText(context, 14.5, weight: FontWeight.w700),
                ),
              ],
            ),
          if (subtitle.isNotEmpty)
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: hText(context, 14.5, color: g.inkSoft),
            ),
        ],
      ),
    );

    return DetailLayout(
      hero: hero,
      body: [
        SecTitle(title: l10n.txDetailDetails),
        HFacts(
          facts: [
            if (tx.categoryId != null)
              HFact(
                label: l10n.expensesTransactionCategoryLabel,
                value: category?.name,
                icon: Icons.category_outlined,
              ),
            HFact(
              label: walletLabel,
              value: account?.name,
              icon: Icons.account_balance_outlined,
            ),
            if (tx.type == TransactionType.transfer && tx.destAccountId != null)
              HFact(
                label: l10n.expensesTransactionDestWalletLabel,
                value: destAccount?.name,
                icon: Icons.swap_horiz_rounded,
              ),
            if (budget != null)
              HFact(
                label: l10n.txDetailBudget,
                value: budget.name,
                icon: Icons.savings_outlined,
              ),
            if (tx.tags.isNotEmpty)
              HFact(
                label: l10n.expensesFormTagsLabel,
                value: tx.tags.map((t) => t.name).join(', '),
                icon: Icons.sell_outlined,
              ),
            if (hasLocation)
              HFact(
                label: l10n.expensesFormLocationTitle,
                value: (tx.locationName ?? '').isNotEmpty
                    ? tx.locationName!
                    : '${tx.geoLatitude!.toStringAsFixed(5)}, '
                          '${tx.geoLongitude?.toStringAsFixed(5) ?? ''}',
                icon: Icons.place_outlined,
              ),
          ],
        ),
        if (tx.geoLatitude != null && tx.geoLongitude != null) ...[
          const SizedBox(height: 12),
          TransactionLocationPreview(
            lat: tx.geoLatitude!,
            lng: tx.geoLongitude!,
          ),
        ],
        // Pictures gallery (Phase 107 — UI-10): receipts.
        const SizedBox(height: 26),
        TransactionPicturesGallery(
          transactionId: tx.id,
          title: l10n.txDetailReceipt,
          emptyLabel: l10n.txDetailReceiptEmpty,
        ),
        SecTitle(title: l10n.txDetailNote),
        _NoteField(transaction: tx),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: HButton.glass(
                full: true,
                icon: Icons.edit_outlined,
                label: l10n.edit,
                onPressed: deleting ? null : onEdit,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HButton.danger(
                full: true,
                icon: Icons.delete_outline_rounded,
                label: l10n.expensesTransactionDeleteConfirm,
                loading: deleting,
                onPressed: deleting ? null : onDelete,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Note ─────────────────────────────────────────────────────────────────────

/// The transaction's note (`comment`), saved with a partial update (the
/// backend keeps every field the body leaves null).
class _NoteField extends ConsumerStatefulWidget {
  const _NoteField({required this.transaction});

  final TransactionOut transaction;

  @override
  ConsumerState<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends ConsumerState<_NoteField> {
  late final _controller = TextEditingController(
    text: widget.transaction.comment,
  );
  bool _saving = false;

  @override
  void didUpdateWidget(_NoteField old) {
    super.didUpdateWidget(old);
    // A reload with a new note replaces the text unless the user is editing.
    if (old.transaction.comment != widget.transaction.comment &&
        _controller.text == old.transaction.comment) {
      _controller.text = widget.transaction.comment;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _dirty => _controller.text.trim() != widget.transaction.comment;

  Future<void> _save() async {
    if (_saving || !_dirty) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final text = _controller.text.trim();
    if (text.length > 255) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.txDetailNoteTooLong)));
      return;
    }
    setState(() => _saving = true);
    final tx = widget.transaction;
    try {
      await ref
          .read(expensesRepositoryProvider)
          .updateTransaction(tx.id, TransactionUpdate(comment: text));
      if (!mounted) return;
      refreshTransactionViews(
        ref,
        accountIds: {tx.accountId, tx.destAccountId},
        transactionId: tx.id,
      );
      messenger.showSnackBar(SnackBar(content: Text(l10n.txDetailNoteSaved)));
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionSaveError)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: _controller,
      builder: (context, _, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HField(
            controller: _controller,
            hint: l10n.expensesTransactionNotesHint,
            icon: Icons.edit_note_rounded,
            onSubmitted: (_) => _save(),
          ),
          if (_dirty) ...[
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: HButton(
                  small: true,
                  icon: Icons.check_rounded,
                  label: l10n.txDetailNoteSave,
                  loading: _saving,
                  onPressed: _save,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
