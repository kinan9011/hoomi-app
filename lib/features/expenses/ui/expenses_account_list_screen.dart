import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/module_drawer.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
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

/// Glass hue for a wallet: its own colour's hue, or the Money hue for
/// grey / unparseable colours (a grey has no hue to speak of).
double walletHue(AccountOut account) {
  final hsl = HSLColor.fromColor(
    parseWalletColor(account.color, const Color(0xFF9E9E9E)),
  );
  return hsl.saturation < 0.15 ? HoomiModule.expenses.hue : hsl.hue;
}

/// Wallet balance in its currency with the design minus (U+2212) for
/// negative amounts (`eur(n)`, `hoomi-core.jsx:119`).
String formatWalletMoney(
  BuildContext context,
  double amount, {
  required String currency,
}) {
  final text = formatExpensesMoney(context, amount.abs(), currency: currency);
  return amount < 0 ? '\u2212$text' : text;
}

/// Thumb for a wallet: its colour's hue, warn tone while not active.
class WalletThumb extends StatelessWidget {
  const WalletThumb({super.key, required this.account, this.size = 44});

  final AccountOut account;
  final double size;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    if (account.status != AccountStatus.active) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: g.warn.bg,
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: Icon(
          walletCategoryIcon(account.category),
          size: size * 0.48,
          color: g.warn.fg,
        ),
      );
    }
    return HThumb(
      icon: walletCategoryIcon(account.category),
      hue: walletHue(account),
      size: size,
    );
  }
}

/// Hides the keyboard when the user drags the scroll view below it (the
/// `ScrollViewKeyboardDismissBehavior.onDrag` that [GlassScreen] doesn't
/// expose). Only reacts to the nearest scrollable, not to text fields'
/// own inner scrolling.
class KeyboardDismissOnDrag extends StatelessWidget {
  const KeyboardDismissOnDrag({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (n) {
        if (n.depth == 0 && n.dragDetails != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
        return false;
      },
      child: child,
    );
  }
}

enum _AccountFilter { all, active, archived }

/// Search only earns its space once the list is long enough to scan.
const int _kSearchThreshold = 5;

/// Wallets list (List pattern): totals per currency, shortcuts into the
/// module, search / status filter and the wallet rows. Shown at
/// `/expenses/wallets` (and `/expenses` until the Money hub takes the root);
/// the shell draws the top bar (back or menu) for both routes.
class ExpensesAccountListScreen extends ConsumerStatefulWidget {
  const ExpensesAccountListScreen({super.key});

  @override
  ConsumerState<ExpensesAccountListScreen> createState() =>
      _ExpensesAccountListScreenState();
}

class _ExpensesAccountListScreenState
    extends ConsumerState<ExpensesAccountListScreen> {
  static const double _headerActionBreakpoint = 700;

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
    final state = ref.watch(accountListControllerProvider);
    final hasAccounts = state.accounts.isNotEmpty;

    final Widget body;
    if (state.accounts.isEmpty &&
        (state.status == AccountListStatus.initial ||
            state.status == AccountListStatus.loading)) {
      body = const LoadingView();
    } else if (state.accounts.isEmpty &&
        state.status == AccountListStatus.error) {
      body = ErrorView(
        message: l10n.expensesWalletsLoadError,
        onRetry: _reload,
      );
    } else {
      body = KeyboardDismissOnDrag(
        child: GlassScreen(
          onRefresh: () =>
              ref.read(accountListControllerProvider.notifier).load(),
          children: _content(
            context,
            state,
            l10n,
            isRefreshing: state.status == AccountListStatus.loading,
            hasErrorBanner: state.status == AccountListStatus.error,
          ),
        ),
      );
    }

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
          backgroundColor: Colors.transparent,
          // Logging a transaction is the everyday action; it needs a wallet,
          // so the FAB appears only once one exists (the empty state offers
          // "Add wallet" instead).
          floatingActionButton: hasAccounts
              ? HFab(
                  label: l10n.expensesTransactionAddTitle,
                  onPressed: () =>
                      _pushAndReload(Routes.expensesTransactionCreate_),
                )
              : null,
          body: body,
        ),
      ),
    );
  }

  bool _matches(AccountOut a, String query) {
    if (query.isEmpty) return true;
    return a.name.toLowerCase().contains(query) ||
        a.currency.toLowerCase().contains(query) ||
        a.category.toLowerCase().contains(query);
  }

  List<Widget> _content(
    BuildContext context,
    AccountListState state,
    AppLocalizations l10n, {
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
    final wideHeader =
        MediaQuery.sizeOf(context).width >= _headerActionBreakpoint;

    void add() => _pushAndReload(Routes.expensesWalletCreate_);

    return [
      Row(
        children: [
          Expanded(
            child: BigTitle(
              title: l10n.expensesWalletsTitle,
              subtitle: hasNoAccounts
                  ? null
                  : l10n.expensesWalletsSummaryActiveCount(active.length),
              module: HoomiModule.expenses,
            ),
          ),
          if (!hasNoAccounts)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8, bottom: 14),
              child: wideHeader
                  ? HButton.tonal(
                      icon: Icons.add_rounded,
                      label: l10n.expensesAddWalletCta,
                      tooltip: l10n.expensesAddWalletTooltip,
                      onPressed: add,
                    )
                  : HIconButton(
                      icon: Icons.add_card_rounded,
                      label: l10n.expensesAddWalletTooltip,
                      onPressed: add,
                    ),
            ),
        ],
      ),
      if (isRefreshing)
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: LinearProgressIndicator(minHeight: 2),
        ),
      if (hasErrorBanner)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: HoomiInlineErrorBanner(
            message: l10n.expensesWalletsLoadError,
            retryLabel: l10n.commonRetry,
            onRetry: _reload,
          ),
        ),
      if (hasNoAccounts)
        _AccountEmptyState(onAdd: add)
      else ...[
        _SummaryCard(
          totals: state.activeTotalsByCurrency,
          archivedCount: archived.length,
        ),
        const SizedBox(height: 14),
        _ModuleShortcuts(onOpen: context.push),
        if (showSearch) ...[
          const SizedBox(height: 14),
          TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            onChanged: (_) => setState(() {}),
            textInputAction: TextInputAction.search,
            decoration: _searchDecoration(context, l10n),
          ),
        ],
        if (showFilters) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (f, label) in [
                (_AccountFilter.all, l10n.expensesWalletsFilterAll),
                (_AccountFilter.active, l10n.expensesWalletsTabActive),
                (_AccountFilter.archived, l10n.expensesWalletsTabArchived),
              ])
                HChip(
                  label: label,
                  selected: _filter == f,
                  onTap: () => setState(() => _filter = f),
                ),
            ],
          ),
        ],
        if (hasNoSearchResults)
          EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.expensesWalletNoSearchResults,
            subtitle: l10n.expensesWalletsSearchHint,
          ),
        if (filterIsEmpty)
          _filter == _AccountFilter.archived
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
        if (showActive && filteredActive.isNotEmpty) ...[
          SecTitle(title: l10n.expensesWalletsTabActive),
          _walletList(filteredActive, state),
        ],
        if (showArchived && filteredArchived.isNotEmpty) ...[
          SecTitle(title: l10n.expensesWalletsTabArchived),
          _walletList(filteredArchived, state),
        ],
      ],
      // Keeps the last row clear of the FAB.
      const SizedBox(height: 72),
    ];
  }

  InputDecoration _searchDecoration(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final g = context.glass;
    final pill = OutlineInputBorder(
      borderRadius: BorderRadius.circular(999),
      borderSide: BorderSide(color: g.hair),
    );
    return InputDecoration(
      hintText: l10n.expensesWalletsSearchHint,
      prefixIcon: const Icon(Icons.search_rounded),
      suffixIcon: _searchController.text.isNotEmpty
          ? IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: l10n.commonClose,
              onPressed: _clearOrDismissSearch,
            )
          : null,
      filled: true,
      fillColor: g.field,
      constraints: const BoxConstraints(minHeight: 52),
      contentPadding: const EdgeInsetsDirectional.fromSTEB(18, 15, 18, 15),
      border: pill,
      enabledBorder: pill,
      focusedBorder: pill.copyWith(
        borderSide: BorderSide(color: g.accent, width: 1.5),
      ),
    );
  }

  Widget _walletList(List<AccountOut> accounts, AccountListState state) {
    return GlassList(
      children: [
        for (final a in accounts)
          _AccountRow(
            key: ValueKey(a.id),
            account: a,
            balance: state.balanceOf(a),
            onTap: () => _pushAndReload(Routes.expensesWalletDetail_(id: a.id)),
          ),
      ],
    );
  }
}

// ─── Summary ─────────────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.totals, required this.archivedCount});

  /// Active-wallet totals keyed by currency code. Different currencies are
  /// listed separately — adding EUR to USD would be meaningless.
  final Map<String, double> totals;
  final int archivedCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final entries = totals.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final single = entries.length <= 1;
    TextStyle style(double v) => hText(
      context,
      single ? 40 : 26,
      weight: FontWeight.w800,
      letterSpacing: single ? -1 : -0.4,
      color: v < 0 ? g.danger.fg : g.ink,
    );

    return GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.expensesWalletsSummaryTotal,
            style: hText(
              context,
              14.5,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
          const SizedBox(height: 2),
          if (entries.isEmpty)
            Text('—', style: style(0))
          else
            for (final e in entries)
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  formatWalletMoney(context, e.value, currency: e.key),
                  style: style(e.value),
                ),
              ),
          if (archivedCount > 0) ...[
            const SizedBox(height: 12),
            HPill(
              label: '${l10n.expensesWalletsTabArchived}: $archivedCount',
              tone: HTone.warn,
              icon: Icons.archive_rounded,
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Module shortcuts ────────────────────────────────────────────────────────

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
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (id, location) in _targets)
          HChip(
            icon: drawerIcon(id),
            label: drawerLabel(id, l10n),
            onTap: () => onOpen(location),
          ),
      ],
    );
  }
}

// ─── Wallet row ──────────────────────────────────────────────────────────────

class _AccountRow extends StatelessWidget {
  const _AccountRow({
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
    final g = context.glass;
    final isInactive = account.status != AccountStatus.active;
    final money = formatWalletMoney(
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
      child: HRow(
        onTap: onTap,
        leading: WalletThumb(account: account),
        title: Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(account.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            if (isInactive)
              HPill(
                label: walletStatusLabel(l10n, account.status),
                tone: HTone.warn,
              ),
          ],
        ),
        subtitle: Text(
          categoryLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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
                  style: hText(
                    context,
                    16,
                    weight: FontWeight.w800,
                    color: balance < 0 ? g.danger.fg : g.ink,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, color: g.inkMuted, size: 22),
          ],
        ),
      ),
    );
  }
}

// ─── Empty State ─────────────────────────────────────────────────────────────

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
      action: HButton(
        icon: Icons.add_rounded,
        label: l10n.expensesAddWalletCta,
        onPressed: onAdd,
      ),
    );
  }
}
