import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';

/// S2 — Account detail screen with balance card, detail rows, archive/delete.
class ExpensesAccountDetailScreen extends ConsumerWidget {
  const ExpensesAccountDetailScreen({
    super.key,
    required this.accountId,
    this.showAppBar = true,
  });

  final String accountId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    // ponytail: detail data already lives in the list cache (same AccountOut
    // model). Skipping the redundant fetchAccount — it can fail independently
    // of the list (network/404/parse) and leave the screen stuck on an error.
    final listState = ref.watch(accountListControllerProvider);
    final account = listState.accounts
        .where((a) => a.id == accountId)
        .firstOrNull;

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(account?.name ?? ''),
              actions: account == null
                  ? null
                  : [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: l10n.expensesEditWalletTooltip,
                        onPressed: () => context.push(
                          Routes.expensesWalletEdit_(id: accountId),
                        ),
                      ),
                      if (account.status == AccountStatus.archived)
                        IconButton(
                          icon: const Icon(Icons.unarchive_outlined),
                          tooltip: l10n.expensesUnarchiveWalletTooltip,
                          onPressed: () =>
                              _showUnarchiveSheet(context, ref, l10n, colors),
                        )
                      else
                        IconButton(
                          icon: Icon(
                            Icons.archive_outlined,
                            color: colors.warning,
                          ),
                          tooltip: l10n.expensesArchiveWalletTooltip,
                          onPressed: () =>
                              _showArchiveSheet(context, ref, l10n, colors),
                        ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: colors.danger),
                        tooltip: l10n.expensesDeleteWalletTooltip,
                        onPressed: () =>
                            _showDeleteSheet(context, ref, l10n, colors),
                      ),
                    ],
            )
          : null,
      body: SafeArea(
        child: account == null
            ? ErrorView(
                message: l10n.expensesWalletLoadError,
                onRetry: () => ref
                    .read(accountListControllerProvider.notifier)
                    .load(),
              )
            : _AccountDetailBody(account: account),
      ),
    );
  }

  void _showArchiveSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.archive_outlined, size: 48, color: colors.warning),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesArchiveWalletTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.expensesArchiveWalletBody,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.warning),
                  onPressed: () async {
                    Navigator.pop(context);
                    try {
                      await ref
                          .read(accountListControllerProvider.notifier)
                          .archive(accountId);
                      if (!context.mounted) return;
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.expensesWalletArchivedSuccess),
                        ),
                      );
                    } catch (_) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.expensesArchiveWalletError)),
                      );
                    }
                  },
                  child: Text(l10n.expensesArchiveWalletConfirm),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.expensesArchiveWalletCancel),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  void _showUnarchiveSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.unarchive_outlined, size: 48, color: colors.accent),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesUnarchiveWalletTooltip,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    Navigator.pop(context);
                    try {
                      await ref
                          .read(accountListControllerProvider.notifier)
                          .unarchive(accountId);
                      if (!context.mounted) return;
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.expensesWalletUnarchivedSuccess),
                        ),
                      );
                    } catch (_) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.expensesArchiveWalletError)),
                      );
                    }
                  },
                  child: Text(l10n.expensesUnarchiveWalletTooltip),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.expensesArchiveWalletCancel),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.delete_outline, size: 48, color: colors.danger),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesDeleteWalletTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.expensesDeleteWalletBody,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
                  onPressed: () async {
                    Navigator.pop(context);
                    try {
                      await ref
                          .read(accountListControllerProvider.notifier)
                          .delete(accountId);
                      if (!context.mounted) return;
                      context.pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.expensesWalletDeletedSuccess),
                        ),
                      );
                    } catch (_) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.expensesWalletDeleteError)),
                      );
                    }
                  },
                  child: Text(l10n.expensesDeleteWalletConfirm),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.expensesDeleteWalletCancel),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Detail Body ──────────────────────────────────────────────────────────────

class _AccountDetailBody extends StatelessWidget {
  const _AccountDetailBody({required this.account});

  final AccountOut account;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SingleChildScrollView(
      child: HoomiOneUiResponsiveContent(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.lg,
            HoomiSpacing.md,
            HoomiSpacing.xl2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Balance card
              HoomiOneUiFocusBlock(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.expensesWalletBalanceLabel,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      '${(double.tryParse(account.balance) ?? 0).toStringAsFixed(2)} ${account.currency}',
                      style: HoomiOneUi.expandedTitle(context)?.copyWith(
                        color: colors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              // Detail rows
              _DetailRow(
                icon: Icons.label_outline,
                label: l10n.expensesWalletNameLabel,
                value: account.name,
              ),
              Divider(color: colors.hairlineSoft),
              _DetailRow(
                icon: Icons.currency_exchange_outlined,
                label: l10n.expensesWalletCurrencyLabel,
                value: account.currency,
              ),
              if (account.comment.isNotEmpty) ...[
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.notes_outlined,
                  label: l10n.expensesWalletNotesLabel,
                  value: account.comment,
                ),
              ],
              if (account.status == AccountStatus.archived) ...[
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  icon: Icons.archive_outlined,
                  iconColor: colors.warning,
                  label: l10n.expensesWalletStatusLabel,
                  value: l10n.expensesArchivedBadge,
                  valueColor: colors.warning,
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              // View Transactions
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: colors.info.withValues(alpha: 0.12),
                  foregroundColor: colors.info,
                  child: const Icon(Icons.receipt_long_outlined),
                ),
                title: Text(l10n.expensesTransactionViewTransactions),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(
                  Routes.expensesWalletTransactions_(id: account.id),
                ),
              ),
              Divider(color: colors.hairlineSoft),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Detail Row ───────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    this.iconColor,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final Color? iconColor;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor ?? colors.inkSoft, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? colors.ink,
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
