import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/module_drawer.dart';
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
import '../models/expenses_money.dart';

// ─── Shared wallet presentation helpers (list, detail, form) ─────────────────

/// Backend `account.category` enum values, in picker order.
const kWalletCategories = <String>[
  'cash',
  'checking_account',
  'credit_card',
  'virtual',
  'debt',
  'receivables',
  'investment',
  'savings_account',
  'certificate_of_deposit',
];

/// Localized label for a backend wallet category value.
String walletCategoryLabel(AppLocalizations l10n, String category) {
  switch (category.toLowerCase()) {
    case 'cash':
      return l10n.expensesWalletCategoryCash;
    case 'checking_account':
      return l10n.expensesWalletCategoryChecking;
    case 'credit_card':
      return l10n.expensesWalletCategoryCreditCard;
    case 'virtual':
      return l10n.expensesWalletCategoryVirtual;
    case 'debt':
      return l10n.expensesWalletCategoryDebt;
    case 'receivables':
      return l10n.expensesWalletCategoryReceivables;
    case 'investment':
      return l10n.expensesWalletCategoryInvestment;
    case 'savings_account':
      return l10n.expensesWalletCategorySavings;
    case 'certificate_of_deposit':
      return l10n.expensesWalletCategoryDeposit;
    default:
      return category;
  }
}

IconData walletCategoryIcon(String category) {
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

/// Parses the backend colour (`9E9E9E`, `#9E9E9E` or `#FF9E9E9E`).
Color parseWalletColor(String hexColor, Color fallback) {
  var hex = hexColor.replaceAll('#', '').trim();
  if (hex.length == 6) hex = 'FF$hex';
  if (hex.length == 8) {
    final value = int.tryParse(hex, radix: 16);
    if (value != null) return Color(value);
  }
  return fallback;
}

String walletStatusLabel(AppLocalizations l10n, AccountStatus status) {
  switch (status) {
    case AccountStatus.active:
      return l10n.expensesWalletStatusActive;
    case AccountStatus.archived:
      return l10n.expensesWalletStatusArchived;
    case AccountStatus.closed:
      return l10n.expensesWalletStatusClosed;
  }
}

enum _AccountFilter { all, active, archived }

/// Search only earns its space once the list is long enough to scan.
const int _kSearchThreshold = 5;

/// S1 — Expenses module home: wallets, totals per currency, entry points to
/// transactions / categories / budgets / statistics.
class ExpensesAccountListScreen extends ConsumerStatefulWidget {
  const ExpensesAccountListScreen({super.key});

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

  void _reload() => ref.read(accountListControllerProvider.notifier).load();

  /// Opens [location] and refreshes balances when the user comes back —
  /// a new transaction or wallet changes what this screen shows.
  Future<void> _pushAndReload(String location) async {
    await context.push(location);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(accountListControllerProvider);
    final viewport = MediaQuery.sizeOf(context);
    final isDesktop = viewport.width >= _desktopBreakpoint;
    final showHeaderAction = viewport.width >= _headerActionBreakpoint;
    final hasAccounts = state.accounts.isNotEmpty;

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
          // Logging a transaction is the everyday action; it needs a wallet,
          // so the FAB appears only once one exists (the empty state offers
          // "Add wallet" instead).
          floatingActionButton: hasAccounts
              ? FloatingActionButton.extended(
                  heroTag: 'expensesAddTransactionFab',
                  tooltip: l10n.expensesTransactionAddTitle,
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                  onPressed: () =>
                      _pushAndReload(Routes.expensesTransactionCreate_),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.expensesTransactionAddTitle),
                )
              : null,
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
            onRetry: _reload,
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

  bool _matches(AccountOut a, String query) {
    if (query.isEmpty) return true;
    return a.name.toLowerCase().contains(query) ||
        a.currency.toLowerCase().contains(query) ||
        a.category.toLowerCase().contains(query);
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

    final filteredActive = active
        .where((a) => _matches(a, query))
        .toList(growable: false);
    final filteredArchived = archived
        .where((a) => _matches(a, query))
        .toList(growable: false);

    final showActive =
        _filter == _AccountFilter.all || _filter == _AccountFilter.active;
    final showArchived =
        _filter == _AccountFilter.all || _filter == _AccountFilter.archived;

    final hasNoAccounts = active.isEmpty && archived.isEmpty;
    final showSearch =
        state.accounts.length >= _kSearchThreshold || query.isNotEmpty;
    final showFilters = archived.isNotEmpty || _filter != _AccountFilter.all;
    final visibleCount =
        (showActive ? filteredActive.length : 0) +
        (showArchived ? filteredArchived.length : 0);
    final hasNoSearchResults = query.isNotEmpty && visibleCount == 0;
    final filterIsEmpty = !hasNoAccounts && query.isEmpty && visibleCount == 0;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: HoomiOneUiSliverContent(
            maxWidth: _maxContentWidth,
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.lg,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: Row(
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
                      if (!hasNoAccounts) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.expensesWalletsSummaryActiveCount(active.length),
                          style: HoomiOneUi.body(
                            context,
                          )?.copyWith(color: colors.inkMuted),
                        ),
                      ],
                    ],
                  ),
                ),
                if (!hasNoAccounts)
                  showHeaderAction
                      ? FilledButton.tonalIcon(
                          onPressed: () =>
                              _pushAndReload(Routes.expensesWalletCreate_),
                          icon: const Icon(Icons.add),
                          label: Text(l10n.expensesAddWalletCta),
                        )
                      : IconButton.filledTonal(
                          tooltip: l10n.expensesAddWalletTooltip,
                          onPressed: () =>
                              _pushAndReload(Routes.expensesWalletCreate_),
                          icon: const Icon(Icons.add_card_outlined),
                        ),
              ],
            ),
          ),
        ),

        if (!hasNoAccounts)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: _SummaryCard(
                totals: state.activeTotalsByCurrency,
                archivedCount: archived.length,
              ),
            ),
          ),

        if (!hasNoAccounts)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              child: _ModuleShortcuts(onOpen: context.push),
            ),
          ),

        if (!hasNoAccounts && (showSearch || showFilters))
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: _AccountToolbar(
                searchController: _searchController,
                searchFocusNode: _searchFocusNode,
                showSearch: showSearch,
                showFilters: showFilters,
                filter: _filter,
                onSearchChanged: (_) => setState(() {}),
                onClearSearch: _clearOrDismissSearch,
                onFilterChanged: (f) => setState(() => _filter = f),
              ),
            ),
          ),

        if (isRefreshing)
          const SliverToBoxAdapter(
            child: LinearProgressIndicator(minHeight: 2),
          ),

        if (hasErrorBanner)
          SliverToBoxAdapter(
            child: HoomiOneUiSliverContent(
              maxWidth: _maxContentWidth,
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: HoomiInlineErrorBanner(
                message: l10n.expensesWalletsLoadError,
                retryLabel: l10n.commonRetry,
                onRetry: _reload,
              ),
            ),
          ),

        if (hasNoAccounts)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _FillCenter(
              child: _AccountEmptyState(
                onAdd: () => _pushAndReload(Routes.expensesWalletCreate_),
              ),
            ),
          ),

        if (hasNoSearchResults)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _FillCenter(
              child: EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.expensesWalletNoSearchResults,
                subtitle: l10n.expensesWalletsSearchHint,
              ),
            ),
          ),

        if (filterIsEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _FillCenter(
              child: _filter == _AccountFilter.archived
                  ? EmptyStateView(
                      icon: Icons.archive_outlined,
                      title: l10n.expensesWalletsArchivedEmpty,
                      subtitle: l10n.expensesWalletsArchivedEmptyBody,
                    )
                  : EmptyStateView(
                      icon: Icons.account_balance_wallet_outlined,
                      title: l10n.expensesWalletsActiveEmpty,
                      subtitle: l10n.expensesWalletsEmptyBody,
                    ),
            ),
          ),

        if (showActive && filteredActive.isNotEmpty) ...[
          _sectionHeader(context, colors, l10n.expensesWalletsTabActive),
          _accountSliver(filteredActive, state),
        ],

        if (showArchived && filteredArchived.isNotEmpty) ...[
          _sectionHeader(context, colors, l10n.expensesWalletsTabArchived),
          _accountSliver(filteredArchived, state),
        ],

        // Keeps the last card clear of the FAB.
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2 * 2)),
      ],
    );
  }

  Widget _sectionHeader(BuildContext context, HoomiColors colors, String text) {
    return SliverToBoxAdapter(
      child: HoomiOneUiSliverContent(
        maxWidth: _maxContentWidth,
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.xs,
        ),
        child: Text(
          text,
          style: HoomiOneUi.subheader(
            context,
          )?.copyWith(color: colors.inkMuted),
        ),
      ),
    );
  }

  Widget _accountSliver(List<AccountOut> accounts, AccountListState state) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (ctx, i) => HoomiOneUiResponsiveContent(
          maxWidth: _maxContentWidth,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: _AccountCard(
              key: ValueKey(accounts[i].id),
              account: accounts[i],
              balance: state.balanceOf(accounts[i]),
              onTap: () => _pushAndReload(
                Routes.expensesWalletDetail_(id: accounts[i].id),
              ),
            ),
          ),
        ),
        childCount: accounts.length,
      ),
    );
  }
}

// ─── Summary Focus Block ──────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.totals, required this.archivedCount});

  /// Active-wallet totals keyed by currency code. Different currencies are
  /// listed separately — adding EUR to USD would be meaningless.
  final Map<String, double> totals;
  final int archivedCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final entries = totals.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final titleStyle = HoomiOneUi.expandedTitle(
      context,
    )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600);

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
          if (entries.isEmpty)
            Text('—', style: titleStyle)
          else
            for (final e in entries)
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  formatExpensesMoney(context, e.value, currency: e.key),
                  style: entries.length == 1
                      ? titleStyle
                      : HoomiOneUi.title(context)?.copyWith(
                          color: colors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                ),
              ),
          if (archivedCount > 0) ...[
            const SizedBox(height: HoomiSpacing.md),
            HoomiMetaChip(
              label: '${l10n.expensesWalletsTabArchived}: $archivedCount',
              icon: Icons.archive_outlined,
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Module shortcuts ─────────────────────────────────────────────────────────

/// One-tap entry points to the rest of the module, so a first-time user can
/// discover transactions, categories, budgets and statistics without the
/// drawer.
class _ModuleShortcuts extends StatelessWidget {
  const _ModuleShortcuts({required this.onOpen});

  final void Function(String location) onOpen;

  static const _targets = <(String, String)>[
    ('expensesTransactionsList', Routes.expensesTransactionsList_),
    ('expensesCategories', Routes.expensesCategories_),
    ('expensesBudgets', Routes.expensesBudgets_),
    ('expensesStatistics', Routes.expensesStatistics_),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final (id, location) in _targets)
          ActionChip(
            avatar: Icon(drawerIcon(id), size: 18),
            label: Text(drawerLabel(id, l10n)),
            onPressed: () => onOpen(location),
          ),
      ],
    );
  }
}

// ─── Account Toolbar ─────────────────────────────────────────────────────────

class _AccountToolbar extends StatelessWidget {
  const _AccountToolbar({
    required this.searchController,
    required this.searchFocusNode,
    required this.showSearch,
    required this.showFilters,
    required this.filter,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onFilterChanged,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool showSearch;
  final bool showFilters;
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
        if (showSearch) ...[
          TextField(
            controller: searchController,
            focusNode: searchFocusNode,
            onChanged: onSearchChanged,
            textInputAction: TextInputAction.search,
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
                borderRadius: BorderRadius.circular(
                  HoomiOneUi.mediumGridRadius,
                ),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          if (showFilters) const SizedBox(height: HoomiSpacing.sm),
        ],
        if (showFilters)
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              FilterChip(
                selected: filter == _AccountFilter.all,
                label: Text(l10n.expensesWalletsFilterAll),
                onSelected: (_) => onFilterChanged(_AccountFilter.all),
              ),
              FilterChip(
                selected: filter == _AccountFilter.active,
                label: Text(l10n.expensesWalletsTabActive),
                onSelected: (_) => onFilterChanged(_AccountFilter.active),
              ),
              FilterChip(
                selected: filter == _AccountFilter.archived,
                label: Text(l10n.expensesWalletsTabArchived),
                onSelected: (_) => onFilterChanged(_AccountFilter.archived),
              ),
            ],
          ),
      ],
    );
  }
}

// ─── Account Card ─────────────────────────────────────────────────────────────

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    super.key,
    required this.account,
    required this.balance,
    required this.onTap,
  });

  final AccountOut account;
  final double balance;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isInactive = account.status != AccountStatus.active;
    final parsedColor = parseWalletColor(account.color, colors.accent);
    final iconColor = isInactive ? colors.warning : parsedColor;
    final iconBg = iconColor.withValues(alpha: 0.12);
    final money = formatExpensesMoney(
      context,
      balance,
      currency: account.currency,
    );
    final categoryLabel = account.category.isEmpty
        ? account.currency.toUpperCase()
        : '${walletCategoryLabel(l10n, account.category)} · '
              '${account.currency.toUpperCase()}';

    return Semantics(
      label: [
        account.name,
        categoryLabel,
        money,
        if (isInactive) walletStatusLabel(l10n, account.status),
      ].join(', '),
      button: true,
      excludeSemantics: true,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          minVerticalPadding: HoomiSpacing.sm,
          contentPadding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.sm,
            HoomiSpacing.xs,
          ),
          onTap: onTap,
          leading: CircleAvatar(
            backgroundColor: iconBg,
            foregroundColor: iconColor,
            child: Icon(walletCategoryIcon(account.category)),
          ),
          title: Row(
            children: [
              Flexible(
                child: Text(
                  account.name,
                  style: HoomiOneUi.mainList(
                    context,
                  )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isInactive) ...[
                const SizedBox(width: HoomiSpacing.xs),
                _StatusBadge(label: walletStatusLabel(l10n, account.status)),
              ],
            ],
          ),
          subtitle: Text(
            categoryLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: HoomiOneUi.subList(
              context,
            )?.copyWith(color: colors.inkMuted),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    money,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: balance < 0 ? colors.danger : colors.ink,
                    ),
                  ),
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

// ─── Status Badge ─────────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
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
        label,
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

/// First-run state: explains what a wallet is and that one is needed before
/// any transaction can be logged.
class _AccountEmptyState extends StatelessWidget {
  const _AccountEmptyState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return EmptyStateView(
      icon: Icons.account_balance_wallet_outlined,
      title: l10n.expensesWalletsEmpty,
      subtitle: l10n.expensesWalletsFirstRunBody,
      action: FilledButton.icon(
        onPressed: onAdd,
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesAddWalletCta),
      ),
    );
  }
}

/// Centers a state view inside a `SliverFillRemaining(hasScrollBody: false)`.
/// That sliver measures intrinsic height, which a LayoutBuilder (e.g.
/// [HoomiOneUiResponsiveContent]) cannot report — so plain boxes only.
class _FillCenter extends StatelessWidget {
  const _FillCenter({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: child,
      ),
    );
  }
}
