import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';

enum _AccountFilter { all, active, archived }

/// S1 — Account list with Active and Archived accounts in responsive One UI sections.
class ExpensesAccountListScreen extends ConsumerStatefulWidget {
  const ExpensesAccountListScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<ExpensesAccountListScreen> createState() =>
      _ExpensesAccountListScreenState();
}

class _ExpensesAccountListScreenState
    extends ConsumerState<ExpensesAccountListScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _headerActionBreakpoint = 700;
  static const double _maxContentWidth = 1320;

  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;
  _AccountFilter _filter = _AccountFilter.all;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode()..addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _searchFocusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {});
    }
  }

  void _focusSearch() {
    _searchFocusNode.requestFocus();
  }

  void _clearOrDismissSearch() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      setState(() {});
    } else if (_searchFocusNode.hasFocus) {
      _searchFocusNode.unfocus();
    }
  }

  /*
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(l10n.expensesWalletsTitle),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        tooltip: l10n.commonClose,
        onPressed: () => context.go(Routes.dashboard_),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: l10n.expensesAddWalletTooltip,
          onPressed: () => context.push(Routes.expensesWalletCreate_),
        ),
      ],
    );
  }
  */

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(accountListControllerProvider);
    final viewport = MediaQuery.sizeOf(context);
    final isDesktop = viewport.width >= _desktopBreakpoint;
    final showHeaderAction = viewport.width >= _headerActionBreakpoint;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyF, control: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true):
            _focusSearch,
        const SingleActivator(LogicalKeyboardKey.escape): _clearOrDismissSearch,
      },
      child: FocusTraversalGroup(
        child: Scaffold(
          // appBar: widget.showAppBar ? _buildAppBar(context) : null,
          floatingActionButton: showHeaderAction
              ? null
              : FloatingActionButton.extended(
                  tooltip: l10n.expensesAddWalletTooltip,
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                  onPressed: () => context.push(Routes.expensesWalletCreate_),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.expensesAddWalletCta),
                ),
          body: SafeArea(
            child: RefreshIndicator.adaptive(
              onRefresh: () =>
                  ref.read(accountListControllerProvider.notifier).load(),
              child: _buildContent(
                context: context,
                state: state,
                l10n: l10n,
                colors: colors,
                showHeaderAction: showHeaderAction,
                isDesktop: isDesktop,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent({
    required BuildContext context,
    required AccountListState state,
    required AppLocalizations l10n,
    required HoomiColors colors,
    required bool showHeaderAction,
    required bool isDesktop,
  }) {
    switch (state.status) {
      case AccountListStatus.initial:
      case AccountListStatus.loading:
        if (state.accounts.isEmpty) {
          return const LoadingView();
        }
        return _buildLoadedSlivers(
          context: context,
          state: state,
          l10n: l10n,
          colors: colors,
          showHeaderAction: showHeaderAction,
          isDesktop: isDesktop,
          isRefreshing: true,
        );

      case AccountListStatus.error:
        if (state.accounts.isEmpty) {
          return ErrorView(
            message: l10n.expensesWalletsLoadError,
            onRetry: () =>
                ref.read(accountListControllerProvider.notifier).load(),
          );
        }
        return _buildLoadedSlivers(
          context: context,
          state: state,
          l10n: l10n,
          colors: colors,
          showHeaderAction: showHeaderAction,
          isDesktop: isDesktop,
          hasErrorBanner: true,
        );

      case AccountListStatus.loaded:
        return _buildLoadedSlivers(
          context: context,
          state: state,
          l10n: l10n,
          colors: colors,
          showHeaderAction: showHeaderAction,
          isDesktop: isDesktop,
        );
    }
  }

  Widget _buildLoadedSlivers({
    required BuildContext context,
    required AccountListState state,
    required AppLocalizations l10n,
    required HoomiColors colors,
    required bool showHeaderAction,
    required bool isDesktop,
    bool isRefreshing = false,
    bool hasErrorBanner = false,
  }) {
    final query = _searchController.text.trim().toLowerCase();
    final active = state.activeAccounts;
    final archived = state.archivedAccounts;

    // Filter accounts by tab and search query
    final filteredActive = active
        .where((a) {
          if (query.isEmpty) return true;
          return a.name.toLowerCase().contains(query) ||
              a.currency.toLowerCase().contains(query) ||
              a.category.toLowerCase().contains(query);
        })
        .toList(growable: false);

    final filteredArchived = archived
        .where((a) {
          if (query.isEmpty) return true;
          return a.name.toLowerCase().contains(query) ||
              a.currency.toLowerCase().contains(query) ||
              a.category.toLowerCase().contains(query);
        })
        .toList(growable: false);

    double totalBalance = 0.0;
    for (final account in active) {
      totalBalance += state.balanceOf(account);
    }

    final hasNoAccounts = active.isEmpty && archived.isEmpty;
    final hasNoSearchResults =
        query.isNotEmpty && filteredActive.isEmpty && filteredArchived.isEmpty;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        // Page header in viewing area
        SliverToBoxAdapter(
          child: HoomiOneUiSliverContent(
            maxWidth: _maxContentWidth,
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.lg,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // When optional app bar support is enabled, hide this page header so the
                // title and navigation action remain single-source.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.expensesWalletsTitle,
                            style: HoomiOneUi.expandedTitle(context),
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            l10n.expensesWalletsSummaryActiveCount(
                              active.length,
                            ),
                            style: HoomiOneUi.body(
                              context,
                            )?.copyWith(color: colors.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    if (showHeaderAction)
                      FilledButton.icon(
                        onPressed: () =>
                            context.push(Routes.expensesWalletCreate_),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.expensesAddWalletCta),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Summary focus block card
        if (!hasNoAccounts)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: _SummaryCard(
                totalBalance: totalBalance,
                activeCount: active.length,
                archivedCount: archived.length,
              ),
            ),
          ),

        // Toolbar: Search and Filter Chips
        if (!hasNoAccounts)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: _AccountToolbar(
                searchController: _searchController,
                searchFocusNode: _searchFocusNode,
                filter: _filter,
                onSearchChanged: (_) => setState(() {}),
                onClearSearch: _clearOrDismissSearch,
                onFilterChanged: (f) => setState(() => _filter = f),
              ),
            ),
          ),

        // Inline loading indicator during background refresh
        if (isRefreshing)
          const SliverToBoxAdapter(
            child: LinearProgressIndicator(minHeight: 2),
          ),

        // Inline error banner when background refresh failed
        if (hasErrorBanner)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: HoomiInlineErrorBanner(
                message: l10n.expensesWalletsLoadError,
                retryLabel: l10n.commonRetry,
                onRetry: () =>
                    ref.read(accountListControllerProvider.notifier).load(),
              ),
            ),
          ),

        // Empty state when user has zero wallets
        if (hasNoAccounts)
          SliverFillRemaining(
            hasScrollBody: false,
            child: HoomiOneUiResponsiveContent(
              maxWidth: _maxContentWidth,
              child: _AccountEmptyState(showCta: true),
            ),
          ),

        // Empty state when search query matches nothing
        if (!hasNoAccounts && hasNoSearchResults)
          SliverFillRemaining(
            hasScrollBody: false,
            child: HoomiOneUiResponsiveContent(
              maxWidth: _maxContentWidth,
              child: EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.expensesWalletNoSearchResults,
                subtitle: l10n.expensesWalletsSearchHint,
              ),
            ),
          ),

        // Active accounts list
        if ((_filter == _AccountFilter.all ||
                _filter == _AccountFilter.active) &&
            filteredActive.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.xs,
              ),
              child: Text(
                l10n.expensesWalletsTabActive,
                style: HoomiOneUi.subheader(
                  context,
                )?.copyWith(color: colors.inkMuted),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => HoomiOneUiResponsiveContent(
                maxWidth: _maxContentWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: _AccountCard(
                    key: ValueKey(filteredActive[i].id),
                    account: filteredActive[i],
                    balance: state.balanceOf(filteredActive[i]),
                  ),
                ),
              ),
              childCount: filteredActive.length,
            ),
          ),
        ],

        // Archived accounts list
        if ((_filter == _AccountFilter.all ||
                _filter == _AccountFilter.archived) &&
            filteredArchived.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.lg,
                HoomiSpacing.md,
                HoomiSpacing.xs,
              ),
              child: Text(
                l10n.expensesWalletsTabArchived,
                style: HoomiOneUi.subheader(
                  context,
                )?.copyWith(color: colors.inkMuted),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => HoomiOneUiResponsiveContent(
                maxWidth: _maxContentWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: _AccountCard(
                    key: ValueKey(filteredArchived[i].id),
                    account: filteredArchived[i],
                    balance: state.balanceOf(filteredArchived[i]),
                  ),
                ),
              ),
              childCount: filteredArchived.length,
            ),
          ),
        ],

        // Spacing for FAB at the bottom
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2 * 2)),
      ],
    );
  }
}

// ─── Summary Focus Block ──────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.totalBalance,
    required this.activeCount,
    required this.archivedCount,
  });

  final double totalBalance;
  final int activeCount;
  final int archivedCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiOneUiFocusBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.expensesWalletsSummaryTotal,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: colors.inkMuted,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            totalBalance.toStringAsFixed(2),
            style: HoomiOneUi.expandedTitle(
              context,
            )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              HoomiMetaChip(
                label: l10n.expensesWalletsSummaryActiveCount(activeCount),
                icon: Icons.account_balance_wallet_outlined,
              ),
              if (archivedCount > 0) ...[
                const SizedBox(width: HoomiSpacing.sm),
                HoomiMetaChip(
                  label: '${l10n.expensesWalletsTabArchived}: $archivedCount',
                  icon: Icons.archive_outlined,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Account Toolbar ─────────────────────────────────────────────────────────

class _AccountToolbar extends StatelessWidget {
  const _AccountToolbar({
    required this.searchController,
    required this.searchFocusNode,
    required this.filter,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onFilterChanged,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final _AccountFilter filter;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<_AccountFilter> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Input Field
        TextField(
          controller: searchController,
          focusNode: searchFocusNode,
          onChanged: onSearchChanged,
          decoration: InputDecoration(
            hintText: l10n.expensesWalletsSearchHint,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    tooltip: l10n.commonClose,
                    onPressed: onClearSearch,
                  )
                : null,
            filled: true,
            fillColor: colors.surfaceAlt,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),

        // Quick Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                selected: filter == _AccountFilter.all,
                label: Text(l10n.expensesWalletsFilterAll),
                onSelected: (_) => onFilterChanged(_AccountFilter.all),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              FilterChip(
                selected: filter == _AccountFilter.active,
                label: Text(l10n.expensesWalletsTabActive),
                onSelected: (_) => onFilterChanged(_AccountFilter.active),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              FilterChip(
                selected: filter == _AccountFilter.archived,
                label: Text(l10n.expensesWalletsTabArchived),
                onSelected: (_) => onFilterChanged(_AccountFilter.archived),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Account Card ─────────────────────────────────────────────────────────────

class _AccountCard extends StatelessWidget {
  const _AccountCard({super.key, required this.account, required this.balance});

  final AccountOut account;
  final double balance;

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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isArchived = account.status == AccountStatus.archived;
    final parsedColor = _parseAccountColor(account.color, colors.accent);
    final iconColor = isArchived ? colors.warning : parsedColor;
    final iconBg = iconColor.withValues(alpha: 0.12);

    return Semantics(
      label:
          '${account.name}, ${account.currency}, ${balance.toStringAsFixed(2)}'
          '${isArchived ? ', archived' : ''}',
      button: true,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          minVerticalPadding: HoomiSpacing.sm,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          onTap: () =>
              context.push(Routes.expensesWalletDetail_(id: account.id)),
          leading: CircleAvatar(
            backgroundColor: iconBg,
            foregroundColor: iconColor,
            child: Icon(_categoryIcon(account.category)),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  account.name,
                  style: HoomiOneUi.mainList(
                    context,
                  )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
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
            account.currency.toUpperCase(),
            style: HoomiOneUi.subList(
              context,
            )?.copyWith(color: colors.inkMuted),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                balance.toStringAsFixed(2),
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
              FilledButton.icon(
                onPressed: () => context.push(Routes.expensesWalletCreate_),
                icon: const Icon(Icons.add),
                label: Text(l10n.expensesAddWalletCta),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
