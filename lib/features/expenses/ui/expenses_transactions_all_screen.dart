import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../data/transaction_calendar_controller.dart';
import '../data/transaction_list_controller.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import '../models/transaction_query.dart';
import 'expenses_transactions_filter_sheet.dart';
import 'widgets/export_dialog.dart';
import 'widgets/transaction_calendar_view.dart';
import 'widgets/transaction_list_row.dart';
import 'widgets/transaction_pagination.dart';
import 'widgets/transaction_selection_bar.dart';
import 'widgets/transaction_table.dart';
import 'widgets/transaction_totals_card.dart';

/// All-transactions list screen (Phase 113).
///
/// Same widget powers both `/expenses/transactions` (no scope) and
/// `/expenses/wallets/:id/transactions` (account scope via [initialAccountId]).
class ExpensesTransactionsAllScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionsAllScreen({
    super.key,
    this.initialAccountId,
    // this.showAppBar = true,
  });

  final String? initialAccountId;
  // Optional app bar integration placeholder:
  // final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionsAllScreen> createState() =>
      _ExpensesTransactionsAllScreenState();
}

class _ExpensesTransactionsAllScreenState
    extends ConsumerState<ExpensesTransactionsAllScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String get _createRoute {
    final accountId = widget.initialAccountId;
    return accountId == null || accountId.isEmpty
        ? Routes.expensesTransactionCreate_
        : '${Routes.expensesTransactionCreate_}?accountId=$accountId';
  }

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final isWide = size.width >= 1024;
    final isTablet = size.width >= 600 && size.width < 1024;

    final listState = ref.watch(
      transactionListControllerProvider(widget.initialAccountId),
    );
    final queryState = ref.watch(
      transactionsQueryControllerProvider(widget.initialAccountId),
    );
    final listController = ref.read(
      transactionListControllerProvider(widget.initialAccountId).notifier,
    );
    final queryController = ref.read(
      transactionsQueryControllerProvider(widget.initialAccountId).notifier,
    );

    // Keep the search field in sync when filters are reset elsewhere.
    ref.listen(
      transactionsQueryControllerProvider(
        widget.initialAccountId,
      ).select((s) => s.query.keyword ?? ''),
      (_, keyword) {
        if (keyword != _searchController.text) {
          _searchController.text = keyword;
        }
      },
    );

    final accountState = ref.watch(accountListControllerProvider);
    // Filters offer active wallets only; lookups must also resolve archived
    // wallets so their transactions still show a name and currency.
    final accounts = accountState.activeAccounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final tagsState = ref.watch(tagsListControllerProvider(null));
    final groupsState = ref.watch(tagGroupsListControllerProvider);
    final referenceLoading =
        tagsState.status == TagsListStatus.loading ||
        groupsState.status == TagGroupsListStatus.loading;

    final accountsById = {for (final a in accountState.accounts) a.id: a};
    final categoriesById = {for (final c in categories) c.id: c};

    // Resolve a `ready` snapshot: prefer live Ready, fall back to stale data
    // when in an Error state (so a failed refetch doesn't blank the screen).
    TransactionListReady? ready;
    if (listState is TransactionListReady) {
      ready = listState;
    } else if (listState is TransactionListError && listState.stale != null) {
      ready = TransactionListReady(
        activeQuery: listState.activeQuery,
        data: listState.stale!,
        selectedIds: const <String>{},
      );
    }

    Widget body;
    Widget? bottomBar;
    if (ready == null) {
      if (listState is TransactionListError) {
        body = ErrorView(
          message: l10n.expensesTransactionListLoadError,
          onRetry: listController.load,
          retryLabel: l10n.commonRetry,
        );
      } else {
        body = const LoadingView();
      }
    } else {
      body = RefreshIndicator.adaptive(
        onRefresh: listController.refresh,
        child: _buildContent(
          context,
          ready,
          queryState,
          queryController,
          accounts,
          accountsById,
          categories,
          categoriesById,
          tagsState.tags,
          groupsState.groups,
          referenceLoading,
          colors,
          l10n,
          isWide,
          isTablet,
        ),
      );
      bottomBar = _buildBottomBar(context, ready, queryState, l10n);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      // Optional app bar placeholder:
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(_createRoute),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesTransactionAddTitle),
      ),
      // Pagination / selection live in the bottom bar so the FAB floats above
      // them instead of covering the "next page" button.
      bottomNavigationBar: bottomBar,
      body: SafeArea(child: HoomiOneUiResponsiveContent(child: body)),
    );
  }

  /// Optional app bar builder placeholder.
  /// Un-comment when optional app bar support is enabled across the shell.
  /*
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(l10n.expensesTransactionsTitle),
      actions: [
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: l10n.expensesTransactionAddTitle,
          onPressed: () => context.push(_createRoute),
        ),
        IconButton(
          icon: const Icon(Icons.download_outlined),
          tooltip: l10n.expensesTransactionsAllExport,
          onPressed: () {
            AnalyticsService.instance.logEvent('expenses_transactions_export');
            showExportDialog(context, filters: TransactionQuery.empty());
          },
        ),
      ],
    );
  }
  */

  Widget? _buildBottomBar(
    BuildContext context,
    TransactionListReady ready,
    TransactionsQueryState queryState,
    AppLocalizations l10n,
  ) {
    final listController = ref.read(
      transactionListControllerProvider(widget.initialAccountId).notifier,
    );
    final queryController = ref.read(
      transactionsQueryControllerProvider(widget.initialAccountId).notifier,
    );
    final selected = ready.selectedIds;
    final children = <Widget>[
      if (selected.isNotEmpty)
        TransactionSelectionBar(
          selectedCount: selected.length,
          onClear: listController.clearSelection,
          onDelete: () async {
            final confirmed = await _confirmBulkDeleteSheet(context, l10n);
            if (confirmed != true) return;
            try {
              await listController.deleteSelected();
              if (!context.mounted) return;
              refreshTransactionViews(ref);
            } catch (_) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.expensesTransactionsAllDeleteError),
                ),
              );
            }
          },
        ),
      // Paging only applies to the list view; the calendar shows a month.
      if (queryState.view == TransactionView.list && ready.data.totalCount > 0)
        TransactionPagination(
          // The list controller owns the current page; the query controller
          // only tracks filters, so read paging from the active query.
          query: ready.activeQuery,
          totalCount: ready.data.totalCount,
          onPageSizeChanged: queryController.updatePageSize,
          onPrev: listController.prevPage,
          onNext: listController.nextPage,
        ),
    ];
    if (children.isEmpty) return null;
    return SafeArea(
      top: false,
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }

  Future<void> _deleteOne(String id, AppLocalizations l10n) async {
    final confirmed = await _confirmBulkDeleteSheet(
      context,
      l10n,
      single: true,
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref
          .read(
            transactionListControllerProvider(widget.initialAccountId).notifier,
          )
          .deleteOne(id);
      if (!mounted) return;
      refreshTransactionViews(ref);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeletedSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesTransactionDeleteError)),
      );
    }
  }

  Widget _buildContent(
    BuildContext context,
    TransactionListReady ready,
    TransactionsQueryState queryState,
    TransactionsQueryController queryController,
    List<AccountOut> accounts,
    Map<String, AccountOut> accountsById,
    List<CategoryOut> categories,
    Map<String, CategoryOut> categoriesById,
    List<TagOut> tags,
    List<TagGroupOut> tagGroups,
    bool referenceLoading,
    HoomiColors colors,
    AppLocalizations l10n,
    bool isWide,
    bool isTablet,
  ) {
    final listController = ref.read(
      transactionListControllerProvider(widget.initialAccountId).notifier,
    );
    final data = ready.data;
    final selected = ready.selectedIds;
    final empty = data.transactions.isEmpty;
    final view = queryState.view;
    final scopedAccountId = ready.activeQuery.accountId;

    final totalsCard = TransactionTotalsCard(
      data: data,
      selectedCount: selected.length,
      view: view,
      onViewChanged: queryController.setView,
      currency: scopedAccountId == null
          ? null
          : accountsById[scopedAccountId]?.currency,
    );

    void openEdit(String id) => context.push(
      widget.initialAccountId == null
          ? Routes.expensesTransactionEdit_(txId: id)
          : '${Routes.expensesTransactionEdit_(txId: id)}?accountId=${widget.initialAccountId}',
    );

    final List<Widget> contentSlivers;
    if (view == TransactionView.list) {
      if (empty) {
        final filtered = queryState.hasActiveFilters;
        contentSlivers = [
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateView(
              icon: filtered
                  ? Icons.filter_alt_off_outlined
                  : Icons.receipt_long_outlined,
              title: filtered
                  ? l10n.expensesTransactionsAllEmptyHeading
                  : l10n.expensesTransactionListEmpty,
              subtitle: filtered
                  ? l10n.expensesTransactionsAllEmptyFilteredBody
                  : l10n.expensesTransactionListEmptyBody,
              action: filtered
                  ? OutlinedButton.icon(
                      icon: const Icon(Icons.filter_alt_off_outlined),
                      label: Text(l10n.expensesTransactionsAllReset),
                      onPressed: queryController.resetFilters,
                    )
                  : FilledButton.icon(
                      icon: const Icon(Icons.add),
                      label: Text(l10n.expensesTransactionAddTitle),
                      onPressed: () => context.push(_createRoute),
                    ),
            ),
          ),
        ];
      } else if (isWide || isTablet) {
        contentSlivers = [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            sliver: SliverToBoxAdapter(
              child: TransactionTable(
                data: data,
                accountsById: accountsById,
                categoriesById: categoriesById,
                selectedIds: selected,
                onToggleRow: (id) {
                  if (id != null) listController.toggleSelection(id);
                },
                onSelectAll: (_) => listController.toggleSelectAll(),
                onEdit: openEdit,
                onDelete: (id) => _deleteOne(id, l10n),
                onTap: (id) =>
                    context.push(Routes.expensesTransactionDetail_(txId: id)),
              ),
            ),
          ),
        ];
      } else {
        final grouped = _groupByDate(data.transactions).entries.toList();
        contentSlivers = [
          SliverList.builder(
            itemCount: grouped.length,
            itemBuilder: (context, i) {
              final entry = grouped[i];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    color: Theme.of(context).colorScheme.surfaceContainerLow,
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                      vertical: HoomiSpacing.xs,
                    ),
                    child: Text(
                      entry.key,
                      style: HoomiOneUi.subheader(context)?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  ...entry.value.map(
                    (tx) => TransactionListRow(
                      tx: tx,
                      account: accountsById[tx.accountId],
                      category: categoriesById[tx.categoryId ?? ''],
                      isSelected: selected.contains(tx.id),
                      onSelectToggle: (v) =>
                          listController.toggleSelection(tx.id),
                      onTap: () => context.push(
                        Routes.expensesTransactionDetail_(txId: tx.id),
                      ),
                      onEdit: () => openEdit(tx.id),
                      onDelete: () => _deleteOne(tx.id, l10n),
                    ),
                  ),
                ],
              );
            },
          ),
        ];
      }
    } else {
      final calState = ref.watch(
        transactionCalendarControllerProvider(widget.initialAccountId),
      );
      final calController = ref.read(
        transactionCalendarControllerProvider(widget.initialAccountId).notifier,
      );
      contentSlivers = [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          sliver: SliverToBoxAdapter(
            child: TransactionCalendarView(
              state: calState,
              onDayTap: (day) {
                queryController.updateDates(
                  start: DateTime(day.year, day.month, day.day),
                  end: DateTime(day.year, day.month, day.day + 1),
                );
                queryController.setView(TransactionView.list);
              },
              onMonthChange: calController.loadMonth,
              onRetry: calController.reload,
            ),
          ),
        ),
      ];
    }

    // Header, totals and search scroll with the content so the list keeps
    // most of the screen on phones (and nothing overflows with the keyboard).
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: _TitleHeader(l10n: l10n, ready: ready, queryState: queryState),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          sliver: SliverToBoxAdapter(child: totalsCard),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.sm)),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: SearchBar(
                    controller: _searchController,
                    hintText: l10n.expensesTransactionsAllSearch,
                    leading: const Icon(Icons.search, size: 20),
                    trailing: [
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          tooltip: l10n.expensesTransactionsAllClear,
                          onPressed: () {
                            _searchController.clear();
                            queryController.updateKeyword('');
                          },
                        ),
                    ],
                    elevation: WidgetStateProperty.all(0),
                    backgroundColor: WidgetStateProperty.all(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: queryController.updateKeyword,
                    onChanged: queryController.updateKeyword,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Badge(
                  isLabelVisible: queryState.hasActiveFilters,
                  child: IconButton.filledTonal(
                    icon: const Icon(Icons.filter_alt_outlined),
                    tooltip: l10n.expensesTransactionsAllFiltersTitle,
                    onPressed: () => showTransactionsFilterSheet(
                      context,
                      ref,
                      initialAccountId: widget.initialAccountId,
                      accounts: accounts,
                      categories: categories,
                      tags: tags,
                      tagGroups: tagGroups,
                      referenceLoading: referenceLoading,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xs)),
        ...contentSlivers,
        // Room for the FAB so it never hides the last row.
        const SliverToBoxAdapter(child: SizedBox(height: 88)),
      ],
    );
  }

  Map<String, List<TransactionOut>> _groupByDate(List<TransactionOut> txs) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final l10n = AppLocalizations.of(context)!;
    final Map<String, List<TransactionOut>> map = {};
    for (final tx in txs) {
      final d = tx.date;
      String key;
      if (d == null) {
        key = '-';
      } else {
        final dd = DateTime(d.year, d.month, d.day);
        if (dd == today) {
          key = l10n.expensesTransactionToday;
        } else if (dd == yesterday) {
          key = l10n.expensesTransactionYesterday;
        } else {
          key = DateFormat.yMMMEd(
            Localizations.localeOf(context).toString(),
          ).format(d);
        }
      }
      map.putIfAbsent(key, () => []).add(tx);
    }
    return map;
  }
}

/// One UI compliant bottom sheet for delete confirmation.
Future<bool?> _confirmBulkDeleteSheet(
  BuildContext context,
  AppLocalizations l10n, {
  bool single = false,
}) {
  final colors =
      Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiOneUi.focusBlockRadius),
      ),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              single
                  ? l10n.expensesTransactionDeleteTitle
                  : l10n.expensesTransactionsAllDeleteTitle,
              style: HoomiOneUi.title(ctx),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              single
                  ? l10n.expensesTransactionDeleteBody
                  : l10n.expensesTransactionsAllDeleteBody,
              style: HoomiOneUi.body(ctx)?.copyWith(color: colors.inkMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.expensesTransactionDeleteConfirm),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.commonCancel),
            ),
          ],
        ),
      ),
    ),
  );
}

class _TitleHeader extends StatelessWidget {
  const _TitleHeader({
    required this.l10n,
    this.ready,
    required this.queryState,
  });

  final AppLocalizations l10n;
  final TransactionListReady? ready;
  final TransactionsQueryState queryState;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: HoomiOneUiViewingHeader(
              title: l10n.expensesTransactionsTitle,
              subtitle: ready == null
                  ? ''
                  : l10n.expensesTransactionsCount(ready!.data.totalCount),
            ),
          ),
          IconButton.filledTonal(
            icon: const Icon(Icons.download_outlined),
            tooltip: l10n.expensesTransactionsAllExport,
            onPressed: () {
              AnalyticsService.instance.logEvent(
                'expenses_transactions_export',
              );
              showExportDialog(
                context,
                filters: ready?.activeQuery ?? queryState.query,
                selectedIds: ready?.selectedIds.toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
