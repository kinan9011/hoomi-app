import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_account_list_screen.dart'
    show
        WalletThumb,
        formatWalletMoney,
        walletCategoryIcon,
        walletCategoryLabel,
        walletStatusLabel;

/// Wallet detail (Detail pattern): balance hero with Add Transaction, the
/// wallet's facts and its actions.
///
/// The shell draws the top bar + Back for this route
/// (`show_back_button: true`), so the body carries no navigation of its own.
class ExpensesAccountDetailScreen extends ConsumerWidget {
  const ExpensesAccountDetailScreen({super.key, required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final listState = ref.watch(accountListControllerProvider);
    final account = listState.accounts
        .where((a) => a.id == accountId)
        .firstOrNull;
    Future<void> reload() =>
        ref.read(accountListControllerProvider.notifier).load();

    if (account == null &&
        (listState.status == AccountListStatus.loading ||
            listState.status == AccountListStatus.initial)) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: LoadingView(),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: account == null
          ? ErrorView(message: l10n.expensesWalletLoadError, onRetry: reload)
          : GlassScreen(
              onRefresh: reload,
              children: [
                _AccountDetailBody(
                  account: account,
                  balance: listState.balanceOf(account),
                  onAddTransaction: () async {
                    await context.push(
                      '${Routes.expensesTransactionCreate_}'
                      '?accountId=${Uri.encodeQueryComponent(accountId)}',
                    );
                    // Balance changed server-side; re-pull it.
                    await reload();
                  },
                  onEdit: () =>
                      context.push(Routes.expensesWalletEdit_(id: accountId)),
                  onArchive: () => _confirmArchive(context, ref, l10n),
                  onUnarchive: () => _unarchive(context, ref, l10n),
                  onDelete: () => _confirmDelete(context, ref, l10n),
                ),
              ],
            ),
    );
  }

  Future<void> _unarchive(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(accountListControllerProvider.notifier)
          .unarchive(accountId);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesWalletUnarchivedSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesArchiveWalletError)),
      );
    }
  }

  Future<void> _confirmArchive(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showGlassSheet<bool>(
      context,
      title: l10n.expensesArchiveWalletTitle,
      builder: (sheet) => _ConfirmBody(
        icon: Icons.archive_rounded,
        tone: HTone.warn,
        body: l10n.expensesArchiveWalletBody,
        confirm: HButton(
          full: true,
          icon: Icons.archive_rounded,
          label: l10n.expensesArchiveWalletConfirm,
          onPressed: () => Navigator.of(sheet).pop(true),
        ),
        cancelLabel: l10n.expensesArchiveWalletCancel,
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(accountListControllerProvider.notifier).archive(accountId);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesWalletArchivedSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesArchiveWalletError)),
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showGlassSheet<bool>(
      context,
      title: l10n.expensesDeleteWalletTitle,
      builder: (sheet) => _ConfirmBody(
        icon: Icons.delete_outline_rounded,
        tone: HTone.danger,
        body: l10n.expensesDeleteWalletBody,
        confirm: HButton.danger(
          full: true,
          icon: Icons.delete_outline_rounded,
          label: l10n.expensesDeleteWalletConfirm,
          onPressed: () => Navigator.of(sheet).pop(true),
        ),
        cancelLabel: l10n.expensesDeleteWalletCancel,
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(accountListControllerProvider.notifier).delete(accountId);
      if (context.mounted) context.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesWalletDeletedSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesWalletDeleteError)),
      );
    }
  }
}

/// Body of the archive / delete glass confirmation: toned icon, text,
/// confirm and cancel.
class _ConfirmBody extends StatelessWidget {
  const _ConfirmBody({
    required this.icon,
    required this.tone,
    required this.body,
    required this.confirm,
    required this.cancelLabel,
  });

  final IconData icon;
  final HTone tone;
  final String body;
  final Widget confirm;
  final String cancelLabel;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = g.tone(tone);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: t.bg, shape: BoxShape.circle),
              child: Icon(icon, color: t.fg),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(body, style: hText(context, 15, color: g.inkSoft)),
            ),
          ],
        ),
        const SizedBox(height: 20),
        confirm,
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: cancelLabel,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}

// ─── Detail Body ─────────────────────────────────────────────────────────────

class _AccountDetailBody extends StatelessWidget {
  const _AccountDetailBody({
    required this.account,
    required this.balance,
    required this.onAddTransaction,
    required this.onEdit,
    required this.onArchive,
    required this.onUnarchive,
    required this.onDelete,
  });

  final AccountOut account;
  final double balance;
  final VoidCallback onAddTransaction;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final VoidCallback onUnarchive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final isActive = account.status == AccountStatus.active;

    final hero = GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              WalletThumb(account: account, size: 56),
              const SizedBox(width: 14),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    account.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 22, weight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.edit_rounded,
                label: l10n.expensesEditWalletTooltip,
                onPressed: onEdit,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.expensesWalletBalanceLabel,
            style: hText(
              context,
              14.5,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              formatWalletMoney(context, balance, currency: account.currency),
              style: hText(
                context,
                40,
                weight: FontWeight.w800,
                letterSpacing: -1,
                color: balance < 0 ? g.danger.fg : g.ink,
              ),
            ),
          ),
          const SizedBox(height: 8),
          HPill(
            label: walletStatusLabel(l10n, account.status),
            tone: isActive ? HTone.ok : HTone.warn,
            icon: isActive ? Icons.check_circle_rounded : Icons.archive_rounded,
          ),
          const SizedBox(height: 18),
          HButton(
            full: true,
            icon: Icons.add_rounded,
            label: l10n.expensesTransactionAddTitle,
            onPressed: onAddTransaction,
          ),
        ],
      ),
    );

    return DetailLayout(
      hero: hero,
      body: [
        SecTitle(title: l10n.expensesWalletDetailsSection),
        HFacts(
          facts: [
            if (account.category.isNotEmpty)
              HFact(
                icon: walletCategoryIcon(account.category),
                label: l10n.expensesWalletTypeLabel,
                value: walletCategoryLabel(l10n, account.category),
              ),
            HFact(
              icon: Icons.currency_exchange_rounded,
              label: l10n.expensesWalletCurrencyLabel,
              value: account.currency.toUpperCase(),
            ),
          ],
        ),
        if (account.comment.isNotEmpty) ...[
          const SizedBox(height: 10),
          GlassCard(
            flat: true,
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.notes_rounded, size: 18, color: g.inkSoft),
                    const SizedBox(width: 6),
                    Text(
                      l10n.expensesWalletNotesLabel,
                      style: hText(
                        context,
                        13,
                        weight: FontWeight.w700,
                        color: g.inkSoft,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(account.comment, style: hText(context, 15.5)),
              ],
            ),
          ),
        ],
        SecTitle(title: l10n.expensesWalletQuickActions),
        GlassList(
          children: [
            _ActionRow(
              icon: Icons.receipt_long_rounded,
              tone: HTone.info,
              label: l10n.expensesTransactionViewTransactions,
              chevron: true,
              onTap: () => context.push(
                Routes.expensesWalletTransactions_(id: account.id),
              ),
            ),
            _ActionRow(
              icon: Icons.edit_rounded,
              label: l10n.expensesEditWalletTooltip,
              chevron: true,
              onTap: onEdit,
            ),
            if (isActive)
              _ActionRow(
                icon: Icons.archive_rounded,
                tone: HTone.warn,
                label: l10n.expensesArchiveWalletTooltip,
                onTap: onArchive,
              )
            else
              _ActionRow(
                icon: Icons.unarchive_rounded,
                label: l10n.expensesUnarchiveWalletTooltip,
                onTap: onUnarchive,
              ),
            _ActionRow(
              icon: Icons.delete_outline_rounded,
              tone: HTone.danger,
              label: l10n.expensesDeleteWalletTooltip,
              danger: true,
              onTap: onDelete,
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tone,
    this.chevron = false,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// Null = accent.
  final HTone? tone;
  final bool chevron;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = tone == null
        ? HoomiTone(g.accentText, g.accentSoft)
        : g.tone(tone!);
    return HRow(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: t.bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 22, color: t.fg),
      ),
      title: Text(label, style: danger ? TextStyle(color: g.danger.fg) : null),
      trailing: chevron
          ? Icon(Icons.chevron_right_rounded, color: g.inkMuted)
          : null,
    );
  }
}
