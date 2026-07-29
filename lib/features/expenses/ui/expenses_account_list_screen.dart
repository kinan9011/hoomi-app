import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';

/// S1 — Account list with Active and Archived accounts in sections.
class ExpensesAccountListScreen extends ConsumerWidget {
  const ExpensesAccountListScreen({
    super.key,
    this.showAppBar = false,
  });

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(accountListControllerProvider);

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(l10n.expensesWalletsTitle),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.go(Routes.dashboard_),
              ),
            )
          : null,
      floatingActionButton: FloatingActionButton.extended(
        tooltip: l10n.expensesAddWalletTooltip,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesWalletCreate_),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesAddWalletCta),
      ),
      body: SafeArea(
        child: _buildBody(context, ref, state, l10n, colors),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    AccountListState state,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    switch (state.status) {
      case AccountListStatus.initial:
      case AccountListStatus.loading:
        return const LoadingView();
      case AccountListStatus.error:
        return ErrorView(
          message: l10n.expensesWalletsLoadError,
          onRetry: () =>
              ref.read(accountListControllerProvider.notifier).load(),
        );
      case AccountListStatus.loaded:
        final activeAccounts = state.activeAccounts;
        final archivedAccounts = state.archivedAccounts;
        
        double totalBalance = 0.0;
        for (final account in activeAccounts) {
          totalBalance += (double.tryParse(account.balance) ?? 0.0);
        }

        if (activeAccounts.isEmpty && archivedAccounts.isEmpty) {
          return RefreshIndicator(
            onRefresh: () =>
                ref.read(accountListControllerProvider.notifier).load(),
            child: HoomiOneUiResponsiveContent(
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: HoomiOneUiViewingHeader(
                      title: l10n.expensesWalletsTitle,
                      subtitle: '0.00',
                    ),
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _AccountEmptyState(showCta: true),
                  ),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () =>
              ref.read(accountListControllerProvider.notifier).load(),
          child: HoomiOneUiResponsiveContent(
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesWalletsTitle,
                    subtitle: totalBalance.toStringAsFixed(2),
                  ),
                ),
                if (activeAccounts.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: Text(
                        l10n.expensesWalletsTabActive,
                        style: HoomiOneUi.subheader(context)?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _AccountCard(account: activeAccounts[i]),
                      childCount: activeAccounts.length,
                    ),
                  ),
                ],
                if (archivedAccounts.isNotEmpty) ...[
                  const SliverToBoxAdapter(
                    child: SizedBox(height: HoomiSpacing.lg),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: Text(
                        l10n.expensesWalletsTabArchived,
                        style: HoomiOneUi.subheader(context)?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _AccountCard(account: archivedAccounts[i]),
                      childCount: archivedAccounts.length,
                    ),
                  ),
                ],
                const SliverToBoxAdapter(
                  child: SizedBox(height: HoomiSpacing.xl2 * 2), // FAB spacing
                ),
              ],
            ),
          ),
        );
    }
  }
}

// ─── Account Card ──────────────────────────────────────────────────────────────

class _AccountCard extends StatelessWidget {
  const _AccountCard({required this.account});

  final AccountOut account;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    
    final isArchived = account.status == AccountStatus.archived;
    final iconColor = isArchived ? colors.warning : colors.success;
    final iconBg = iconColor.withValues(alpha: 0.12);

    return Semantics(
      label:
          '${account.name}, ${account.currency}, ${(double.tryParse(account.balance) ?? 0).toStringAsFixed(2)}'
          '${isArchived ? ', archived' : ''}',
      button: true,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        onTap: () => context.push(Routes.expensesWalletDetail_(id: account.id)),
        leading: CircleAvatar(
          backgroundColor: iconBg,
          foregroundColor: iconColor,
          child: const Icon(Icons.account_balance_wallet_outlined),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                account.name,
                style: HoomiOneUi.mainList(context)?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isArchived) ...[
              const SizedBox(width: HoomiSpacing.xs),
              const _ArchivedBadge(),
            ],
          ],
        ),
        subtitle: Text(
          account.currency,
          style: HoomiOneUi.subList(context)?.copyWith(
            color: colors.inkMuted,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              (double.tryParse(account.balance) ?? 0).toStringAsFixed(2),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
          ],
        ),
      ),
    );
  }
}

// ─── Archived Badge ───────────────────────────────────────────────────────────

class _ArchivedBadge extends StatelessWidget {
  const _ArchivedBadge();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Text(
        l10n.expensesArchivedBadge,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: colors.warning,
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _AccountEmptyState extends StatelessWidget {
  const _AccountEmptyState({required this.showCta});

  final bool showCta;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final title = showCta
        ? l10n.expensesWalletsEmpty
        : l10n.expensesWalletsArchivedEmpty;
    final body = showCta
        ? l10n.expensesWalletsEmptyBody
        : l10n.expensesWalletsArchivedEmptyBody;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.account_balance_wallet_outlined,
              size: 64,
              color: colors.inkMuted,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              body,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            if (showCta) ...[
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                onPressed: () => context.push(Routes.expensesWalletCreate_),
                child: Text(l10n.expensesAddWalletCta),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
