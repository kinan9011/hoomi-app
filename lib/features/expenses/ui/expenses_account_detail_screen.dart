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

/// S2 — Account detail screen with balance focus block, details, and bottom action sheets.
class ExpensesAccountDetailScreen extends ConsumerWidget {
  const ExpensesAccountDetailScreen({
    super.key,
    required this.accountId,
    // this.showAppBar = true,
  });

  final String accountId;
  // final bool showAppBar;

  /*
  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
    AccountOut? account,
  ) {
    return AppBar(
      title: Text(account?.name ?? ''),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: l10n.commonClose,
        onPressed: () => context.pop(),
      ),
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
    );
  }
  */

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final listState = ref.watch(accountListControllerProvider);
    final account = listState.accounts
        .where((a) => a.id == accountId)
        .firstOrNull;

    if (account == null && listState.status == AccountListStatus.loading) {
      return const Scaffold(body: SafeArea(child: LoadingView()));
    }

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context, ref, l10n, colors, account) : null,
      body: SafeArea(
        child: account == null
            ? ErrorView(
                message: l10n.expensesWalletLoadError,
                onRetry: () =>
                    ref.read(accountListControllerProvider.notifier).load(),
              )
            : _AccountDetailBody(
                account: account,
                balance: listState.balanceOf(account),
                accountId: accountId,
                onEdit: () =>
                    context.push(Routes.expensesWalletEdit_(id: accountId)),
                onArchive: () => _showArchiveSheet(context, ref, l10n, colors),
                onUnarchive: () =>
                    _showUnarchiveSheet(context, ref, l10n, colors),
                onDelete: () => _showDeleteSheet(context, ref, l10n, colors),
              ),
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
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.warning,
                  ),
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
                        SnackBar(
                          content: Text(l10n.expensesArchiveWalletError),
                        ),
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
            if (!context.mounted) return;
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.expensesWalletDeletedSuccess)),
            );
          } catch (_) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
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
    required this.accountId,
    required this.onEdit,
    required this.onArchive,
    required this.onUnarchive,
    required this.onDelete,
  });

  final AccountOut account;
  final double balance;
  final String accountId;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final VoidCallback onUnarchive;
  final VoidCallback onDelete;

  Color _parseAccountColor(String hexColor, Color fallback) {
    try {
      var hex = hexColor.replaceAll('#', '').trim();
      if (hex.length == 6) hex = 'FF$hex';
      if (hex.length == 8) return Color(int.parse('0x$hex'));
    } catch (_) {}
    return fallback;
  }

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'cash':
        return Icons.payments_outlined;
      case 'checking_account':
        return Icons.account_balance_outlined;
      case 'credit_card':
        return Icons.credit_card_outlined;
      case 'virtual':
        return Icons.phonelink_ring_outlined;
      case 'debt':
        return Icons.output_outlined;
      case 'receivables':
        return Icons.move_to_inbox_outlined;
      case 'investment':
        return Icons.trending_up_outlined;
      case 'savings_account':
        return Icons.savings_outlined;
      case 'certificate_of_deposit':
        return Icons.workspace_premium_outlined;
      default:
        return Icons.account_balance_wallet_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isArchived = account.status == AccountStatus.archived;
    final parsedColor = _parseAccountColor(account.color, colors.accent);
    final iconColor = isArchived ? colors.warning : parsedColor;
    final iconBg = iconColor.withValues(alpha: 0.12);

    return SingleChildScrollView(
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
              // When optional app bar support is enabled, hide this page header so the
              // title and navigation action remain single-source.
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    tooltip: l10n.commonClose,
                    onPressed: () => context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      account.name,
                      style: HoomiOneUi.title(
                        context,
                      )?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: l10n.expensesEditWalletTooltip,
                    onPressed: onEdit,
                  ),
                  if (isArchived)
                    IconButton(
                      icon: const Icon(Icons.unarchive_outlined),
                      tooltip: l10n.expensesUnarchiveWalletTooltip,
                      onPressed: onUnarchive,
                    )
                  else
                    IconButton(
                      icon: Icon(Icons.archive_outlined, color: colors.warning),
                      tooltip: l10n.expensesArchiveWalletTooltip,
                      onPressed: onArchive,
                    ),
                  IconButton(
                    icon: Icon(Icons.delete_outline, color: colors.danger),
                    tooltip: l10n.expensesDeleteWalletTooltip,
                    onPressed: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Prominent Balance Focus Block
              HoomiOneUiFocusBlock(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: iconBg,
                      foregroundColor: iconColor,
                      child: Icon(_categoryIcon(account.category), size: 28),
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
                              fontWeight: FontWeight.w400,
                              color: colors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            '${balance.toStringAsFixed(2)} ${account.currency.toUpperCase()}',
                            style: HoomiOneUi.expandedTitle(context)?.copyWith(
                              color: colors.ink,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          HoomiMetaChip(
                            label: isArchived
                                ? l10n.expensesWalletStatusArchived
                                : l10n.expensesWalletStatusActive,
                            icon: isArchived
                                ? Icons.archive_outlined
                                : Icons.check_circle_outline,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),

              // Wallet Details Interaction Block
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
                    _DetailRow(
                      icon: Icons.label_outline,
                      label: l10n.expensesWalletNameLabel,
                      value: account.name,
                    ),
                    if (account.category.isNotEmpty) ...[
                      Divider(color: colors.hairlineSoft),
                      _DetailRow(
                        icon: _categoryIcon(account.category),
                        label: l10n.expensesWalletTypeLabel,
                        value: account.category,
                      ),
                    ],
                    Divider(color: colors.hairlineSoft),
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

              // Quick Actions Section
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
                    ListTile(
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
                    Divider(height: 1, color: colors.hairlineSoft),
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colors.accent.withValues(alpha: 0.12),
                        foregroundColor: colors.accent,
                        child: const Icon(Icons.edit_outlined),
                      ),
                      title: Text(l10n.expensesEditWalletTooltip),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: onEdit,
                    ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    if (isArchived)
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colors.accent.withValues(
                            alpha: 0.12,
                          ),
                          foregroundColor: colors.accent,
                          child: const Icon(Icons.unarchive_outlined),
                        ),
                        title: Text(l10n.expensesUnarchiveWalletTooltip),
                        onTap: onUnarchive,
                      )
                    else
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colors.warning.withValues(
                            alpha: 0.12,
                          ),
                          foregroundColor: colors.warning,
                          child: const Icon(Icons.archive_outlined),
                        ),
                        title: Text(l10n.expensesArchiveWalletTooltip),
                        onTap: onArchive,
                      ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colors.danger.withValues(alpha: 0.12),
                        foregroundColor: colors.danger,
                        child: const Icon(Icons.delete_outline),
                      ),
                      title: Text(
                        l10n.expensesDeleteWalletTooltip,
                        style: TextStyle(color: colors.danger),
                      ),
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
