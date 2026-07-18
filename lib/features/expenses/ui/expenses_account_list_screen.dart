import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';

/// S1 — Account list with Active and Archived tabs.
class ExpensesAccountListScreen extends ConsumerWidget {
  const ExpensesAccountListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.expensesWalletsTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.expensesWalletsTabActive),
              Tab(text: l10n.expensesWalletsTabArchived),
            ],
            labelColor: colors.accent,
            unselectedLabelColor: colors.inkMuted,
            indicatorColor: colors.accent,
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.expensesAddWalletTooltip,
          backgroundColor: colors.accent,
          foregroundColor: colors.accentInk,
          onPressed: () => context.push(Routes.expensesWalletCreate_),
          child: const Icon(Icons.add),
        ),
        body: const SafeArea(
          child: TabBarView(
            children: [_ActiveAccountList(), _ArchivedAccountList()],
          ),
        ),
      ),
    );
  }
}

// ─── Active Account List ───────────────────────────────────────────────────────

class _ActiveAccountList extends ConsumerWidget {
  const _ActiveAccountList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(accountListControllerProvider);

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
        final accounts = state.activeAccounts;
        if (accounts.isEmpty) {
          return _AccountEmptyState(showCta: true);
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: accounts.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _AccountCard(account: accounts[i]),
        );
    }
  }
}

// ─── Archived Account List ─────────────────────────────────────────────────────

class _ArchivedAccountList extends ConsumerWidget {
  const _ArchivedAccountList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(accountListControllerProvider);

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
        final accounts = state.archivedAccounts;
        if (accounts.isEmpty) {
          return _AccountEmptyState(showCta: false);
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: accounts.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _AccountCard(account: accounts[i]),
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

    return Semantics(
      label:
          '${account.name}, ${account.currency}, ${(double.tryParse(account.balance) ?? 0).toStringAsFixed(2)}'
          '${account.status == AccountStatus.archived ? ', archived' : ''}',
      button: true,
      child: InkWell(
        onTap: () => context.push(Routes.expensesWalletDetail_(id: account.id)),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                color: colors.inkSoft,
                size: 24,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          account.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: colors.ink,
                          ),
                        ),
                        if (account.status == AccountStatus.archived) ...[
                          const SizedBox(width: HoomiSpacing.xs),
                          const _ArchivedBadge(),
                        ],
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      account.currency,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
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
            ],
          ),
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
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Text(
        l10n.expensesArchivedBadge,
        style: TextStyle(
          fontSize: 14,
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
