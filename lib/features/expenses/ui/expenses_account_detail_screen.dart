import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import 'expenses_account_list_screen.dart'
    show
        parseWalletColor,
        walletCategoryIcon,
        walletCategoryLabel,
        walletStatusLabel;

/// S2 — Account detail screen with balance focus block, details and actions.
///
/// The shell draws the AppBar + Back button for this route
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

    if (account == null &&
        (listState.status == AccountListStatus.loading ||
            listState.status == AccountListStatus.initial)) {
      return const Scaffold(body: SafeArea(child: LoadingView()));
    }

    return Scaffold(
      body: SafeArea(
        child: account == null
            ? ErrorView(
                message: l10n.expensesWalletLoadError,
                onRetry: () =>
                    ref.read(accountListControllerProvider.notifier).load(),
              )
            : RefreshIndicator.adaptive(
                onRefresh: () =>
                    ref.read(accountListControllerProvider.notifier).load(),
                child: _AccountDetailBody(
                  account: account,
                  balance: listState.balanceOf(account),
                  onAddTransaction: () async {
                    await context.push(
                      '${Routes.expensesTransactionCreate_}'
                      '?accountId=${Uri.encodeQueryComponent(accountId)}',
                    );
                    // Balance changed server-side; re-pull it.
                    await ref
                        .read(accountListControllerProvider.notifier)
                        .load();
                  },
                  onEdit: () =>
                      context.push(Routes.expensesWalletEdit_(id: accountId)),
                  onArchive: () => _showArchiveSheet(context, ref, l10n),
                  onUnarchive: () => _unarchive(context, ref, l10n),
                  onDelete: () => _showDeleteSheet(context, ref, l10n),
                ),
              ),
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

  void _showArchiveSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final messenger = ScaffoldMessenger.of(context);
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (sheetContext) => SafeArea(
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
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.warning,
                  ),
                  onPressed: () async {
                    Navigator.pop(sheetContext);
                    try {
                      await ref
                          .read(accountListControllerProvider.notifier)
                          .archive(accountId);
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(l10n.expensesWalletArchivedSuccess),
                        ),
                      );
                    } catch (_) {
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(l10n.expensesArchiveWalletError),
                        ),
                      );
                    }
                  },
                  child: Text(l10n.expensesArchiveWalletConfirm),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(l10n.expensesArchiveWalletCancel),
              ),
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
  ) {
    final messenger = ScaffoldMessenger.of(context);
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.expensesDeleteWalletTitle,
        description: l10n.expensesDeleteWalletBody,
        destructiveLabel: l10n.expensesDeleteWalletConfirm,
        keepLabel: l10n.expensesDeleteWalletCancel,
        onConfirm: () async {
          try {
            await ref
                .read(accountListControllerProvider.notifier)
                .delete(accountId);
            if (context.mounted) context.pop();
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.expensesWalletDeletedSuccess)),
            );
          } catch (_) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.expensesWalletDeleteError)),
            );
          }
        },
      ),
    );
  }
}

// ─── Detail Body ──────────────────────────────────────────────────────────────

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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isActive = account.status == AccountStatus.active;
    final parsedColor = parseWalletColor(account.color, colors.accent);
    final iconColor = isActive ? parsedColor : colors.warning;
    final iconBg = iconColor.withValues(alpha: 0.12);

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: HoomiOneUiResponsiveContent(
        maxWidth: HoomiOneUi.detailMaxContentWidth,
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
              Row(
                children: [
                  Expanded(
                    child: Text(
                      account.name,
                      style: HoomiOneUi.title(
                        context,
                      )?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: l10n.expensesEditWalletTooltip,
                    onPressed: onEdit,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              HoomiOneUiFocusBlock(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: iconBg,
                      foregroundColor: iconColor,
                      child: Icon(
                        walletCategoryIcon(account.category),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.expensesWalletBalanceLabel,
                            style: TextStyle(
                              fontSize: 14,
                              color: colors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              formatExpensesMoney(
                                context,
                                balance,
                                currency: account.currency,
                              ),
                              style: HoomiOneUi.expandedTitle(context)
                                  ?.copyWith(
                                    color: balance < 0
                                        ? colors.danger
                                        : colors.ink,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          HoomiMetaChip(
                            label: walletStatusLabel(l10n, account.status),
                            icon: isActive
                                ? Icons.check_circle_outline
                                : Icons.archive_outlined,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onAddTransaction,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.expensesTransactionAddTitle),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),

              Text(
                l10n.expensesWalletDetailsSection,
                style: HoomiOneUi.subheader(
                  context,
                )?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              HoomiOneUiInteractionBlock(
                child: Column(
                  children: [
                    if (account.category.isNotEmpty) ...[
                      _DetailRow(
                        icon: walletCategoryIcon(account.category),
                        label: l10n.expensesWalletTypeLabel,
                        value: walletCategoryLabel(l10n, account.category),
                      ),
                      Divider(color: colors.hairlineSoft),
                    ],
                    _DetailRow(
                      icon: Icons.currency_exchange_outlined,
                      label: l10n.expensesWalletCurrencyLabel,
                      value: account.currency.toUpperCase(),
                    ),
                    if (account.comment.isNotEmpty) ...[
                      Divider(color: colors.hairlineSoft),
                      _DetailRow(
                        icon: Icons.notes_outlined,
                        label: l10n.expensesWalletNotesLabel,
                        value: account.comment,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),

              Text(
                l10n.expensesWalletQuickActions,
                style: HoomiOneUi.subheader(
                  context,
                )?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              HoomiOneUiInteractionBlock(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _ActionTile(
                      icon: Icons.receipt_long_outlined,
                      color: colors.info,
                      label: l10n.expensesTransactionViewTransactions,
                      showChevron: true,
                      onTap: () => context.push(
                        Routes.expensesWalletTransactions_(id: account.id),
                      ),
                    ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    _ActionTile(
                      icon: Icons.edit_outlined,
                      color: colors.accent,
                      label: l10n.expensesEditWalletTooltip,
                      showChevron: true,
                      onTap: onEdit,
                    ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    if (isActive)
                      _ActionTile(
                        icon: Icons.archive_outlined,
                        color: colors.warning,
                        label: l10n.expensesArchiveWalletTooltip,
                        onTap: onArchive,
                      )
                    else
                      _ActionTile(
                        icon: Icons.unarchive_outlined,
                        color: colors.accent,
                        label: l10n.expensesUnarchiveWalletTooltip,
                        onTap: onUnarchive,
                      ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    _ActionTile(
                      icon: Icons.delete_outline,
                      color: colors.danger,
                      label: l10n.expensesDeleteWalletTooltip,
                      labelColor: colors.danger,
                      onTap: onDelete,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
    this.labelColor,
    this.showChevron = false,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;
  final Color? labelColor;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        child: Icon(icon),
      ),
      title: Text(
        label,
        style: labelColor == null ? null : TextStyle(color: labelColor),
      ),
      trailing: showChevron ? const Icon(Icons.chevron_right) : null,
      onTap: onTap,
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
                    fontWeight: FontWeight.w600,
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
