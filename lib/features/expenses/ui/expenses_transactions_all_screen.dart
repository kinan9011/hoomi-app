import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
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
      body = GlassScreen(
        onRefresh: listController.refresh,
        children: _buildContent(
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
          l10n,
          isWide,
          isTablet,
        ),
      );
      bottomBar = _buildBottomBar(context, ready, queryState, l10n);
    }

    // The shell draws the top bar (back) for both routes; this is the body.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        label: l10n.expensesTransactionAddTitle,
        onPressed: () => context.push(_createRoute),
      ),
      // Pagination / selection live in the bottom bar so the FAB floats above
      // them instead of covering the "next page" button.
      bottomNavigationBar: bottomBar,
      body: body,
    );
  }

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

  List<Widget> _buildContent(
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
    AppLocalizations l10n,
    bool isWide,
    bool isTablet,
  ) {
    final g = context.glass;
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

    final List<Widget> content;
    if (view == TransactionView.list) {
      if (empty) {
        final filtered = queryState.hasActiveFilters;
        content = [
          EmptyStateView(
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
                ? HButton.glass(
                    icon: Icons.filter_alt_off_rounded,
                    label: l10n.expensesTransactionsAllReset,
                    onPressed: queryController.resetFilters,
                  )
                : HButton(
                    icon: Icons.add_rounded,
                    label: l10n.expensesTransactionAddTitle,
                    onPressed: () => context.push(_createRoute),
                  ),
          ),
        ];
      } else if (isWide || isTablet) {
        content = [
          TransactionTable(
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
        ];
      } else {
        content = [
          for (final entry in _groupByDate(data.transactions).entries) ...[
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 16, 4, 8),
              child: Semantics(
                header: true,
                child: Text(
                  entry.key,
                  style: hText(
                    context,
                    14.5,
                    weight: FontWeight.w800,
                    color: g.inkSoft,
                  ),
                ),
              ),
            ),
            GlassList(
              children: [
                for (final tx in entry.value)
                  TransactionListRow(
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
              ],
            ),
          ],
        ];
      }
    } else {
      final calState = ref.watch(
        transactionCalendarControllerProvider(widget.initialAccountId),
      );
      final calController = ref.read(
        transactionCalendarControllerProvider(widget.initialAccountId).notifier,
      );
      content = [
        TransactionCalendarView(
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
      ];
    }

    // Header, totals and search scroll with the content so the list keeps
    // most of the screen on phones (and nothing overflows with the keyboard).
    return [
      _TitleHeader(l10n: l10n, ready: ready, queryState: queryState),
      totalsCard,
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: queryController.updateKeyword,
              onChanged: (v) {
                setState(() {});
                queryController.updateKeyword(v);
              },
              decoration: _pillDecoration(
                context,
                hint: l10n.expensesTransactionsAllSearch,
                suffix: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        tooltip: l10n.expensesTransactionsAllClear,
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                          queryController.updateKeyword('');
                        },
                      ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          HIconButton(
            icon: Icons.tune_rounded,
            label: l10n.expensesTransactionsAllFiltersTitle,
            badge: queryState.hasActiveFilters,
            size: 52,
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
        ],
      ),
      const SizedBox(height: 4),
      ...content,
      // Room for the FAB so it never hides the last row.
      const SizedBox(height: 72),
    ];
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

/// Pill search field in the [HField] look (HField takes no suffix action).
InputDecoration _pillDecoration(
  BuildContext context, {
  required String hint,
  Widget? suffix,
}) {
  final g = context.glass;
  final pill = OutlineInputBorder(
    borderRadius: BorderRadius.circular(999),
    borderSide: BorderSide(color: g.hair),
  );
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: g.field,
    constraints: const BoxConstraints(minHeight: 52),
    contentPadding: const EdgeInsetsDirectional.fromSTEB(18, 15, 18, 15),
    prefixIcon: const Icon(Icons.search_rounded),
    suffixIcon: suffix,
    border: pill,
    enabledBorder: pill,
    focusedBorder: pill.copyWith(
      borderSide: BorderSide(color: g.accent, width: 1.5),
    ),
  );
}

/// Glass confirmation before deleting one or the selected transactions.
Future<bool?> _confirmBulkDeleteSheet(
  BuildContext context,
  AppLocalizations l10n, {
  bool single = false,
}) {
  return showGlassSheet<bool>(
    context,
    title: single
        ? l10n.expensesTransactionDeleteTitle
        : l10n.expensesTransactionsAllDeleteTitle,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          single
              ? l10n.expensesTransactionDeleteBody
              : l10n.expensesTransactionsAllDeleteBody,
          style: hText(ctx, 15, color: ctx.glass.inkSoft),
        ),
        const SizedBox(height: 20),
        HButton.danger(
          full: true,
          icon: Icons.delete_outline_rounded,
          label: l10n.expensesTransactionDeleteConfirm,
          onPressed: () => Navigator.of(ctx).pop(true),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: l10n.commonCancel,
          onPressed: () => Navigator.of(ctx).pop(false),
        ),
      ],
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
    return Row(
      children: [
        Expanded(
          child: BigTitle(
            title: l10n.expensesTransactionsTitle,
            subtitle: ready == null
                ? null
                : l10n.expensesTransactionsCount(ready!.data.totalCount),
            module: HoomiModule.expenses,
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: HIconButton(
            icon: Icons.download_rounded,
            label: l10n.expensesTransactionsAllExport,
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
        ),
      ],
    );
  }
}
