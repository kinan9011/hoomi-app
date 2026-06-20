import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/wallet_list_controller.dart';
import '../models/expenses_models.dart';

/// S1 — Wallet list with Active and Archived tabs.
class ExpensesWalletListScreen extends ConsumerWidget {
  const ExpensesWalletListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.expensesWalletsTitle),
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
          onPressed: () => context.push(AppRoutes.expensesWalletCreate),
          child: const Icon(Icons.add),
        ),
        body: const TabBarView(
          children: [
            _ActiveWalletList(),
            _ArchivedWalletList(),
          ],
        ),
      ),
    );
  }
}

// ─── Active Wallet List ───────────────────────────────────────────────────────

class _ActiveWalletList extends ConsumerWidget {
  const _ActiveWalletList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(walletListControllerProvider);

    switch (state.status) {
      case WalletListStatus.initial:
      case WalletListStatus.loading:
        return const LoadingView();
      case WalletListStatus.error:
        return ErrorView(
          message: l10n.expensesWalletsLoadError,
          onRetry: () => ref.read(walletListControllerProvider.notifier).load(),
        );
      case WalletListStatus.loaded:
        final wallets = state.activeWallets;
        if (wallets.isEmpty) {
          return _WalletEmptyState(showCta: true);
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: wallets.length,
          separatorBuilder: (ctx, idx) =>
              Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _WalletCard(wallet: wallets[i]),
        );
    }
  }
}

// ─── Archived Wallet List ─────────────────────────────────────────────────────

class _ArchivedWalletList extends ConsumerWidget {
  const _ArchivedWalletList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(walletListControllerProvider);

    switch (state.status) {
      case WalletListStatus.initial:
      case WalletListStatus.loading:
        return const LoadingView();
      case WalletListStatus.error:
        return ErrorView(
          message: l10n.expensesWalletsLoadError,
          onRetry: () => ref.read(walletListControllerProvider.notifier).load(),
        );
      case WalletListStatus.loaded:
        final wallets = state.archivedWallets;
        if (wallets.isEmpty) {
          return _WalletEmptyState(showCta: false);
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: wallets.length,
          separatorBuilder: (ctx, idx) =>
              Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _WalletCard(wallet: wallets[i]),
        );
    }
  }
}

// ─── Wallet Card ──────────────────────────────────────────────────────────────

class _WalletCard extends StatelessWidget {
  const _WalletCard({required this.wallet});

  final WalletOut wallet;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      label:
          '${wallet.name}, ${wallet.currency}, ${wallet.balance.toStringAsFixed(2)}'
          '${wallet.isArchived ? ', archived' : ''}',
      button: true,
      child: InkWell(
        onTap: () => context.push(AppRoutes.expensesWalletDetail(wallet.id)),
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
                          wallet.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: colors.ink,
                          ),
                        ),
                        if (wallet.isArchived) ...[
                          const SizedBox(width: HoomiSpacing.xs),
                          const _ArchivedBadge(),
                        ],
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      wallet.currency,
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
                    wallet.balance.toStringAsFixed(2),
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

class _WalletEmptyState extends StatelessWidget {
  const _WalletEmptyState({required this.showCta});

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
                onPressed: () =>
                    context.push(AppRoutes.expensesWalletCreate),
                child: Text(l10n.expensesAddWalletCta),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
