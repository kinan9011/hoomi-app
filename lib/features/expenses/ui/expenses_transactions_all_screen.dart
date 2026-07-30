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

    final accounts = ref.watch(accountListControllerProvider).activeAccounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final tagsState = ref.watch(tagsListControllerProvider(null));
    final groupsState = ref.watch(tagGroupsListControllerProvider);
    final referenceLoading =
        tagsState.status == TagsListStatus.loading ||
        groupsState.status == TagGroupsListStatus.loading;

    final accountsById = {for (final a in accounts) a.id: a};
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
    if (ready == null) {
      if (listState is TransactionListError) {
        body = ErrorView(
          message: listState.message,
          onRetry: listController.load,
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
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      // Optional app bar placeholder:
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(
          '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
        ),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesTransactionAddTitle),
      ),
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
          onPressed: () => context.push(
            '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
          ),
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

    final totalsCard = TransactionTotalsCard(
      data: data,
      selectedCount: selected.length,
      view: view,
      onViewChanged: queryController.setView,
    );

    Widget listArea;
    if (view == TransactionView.list) {
      if (empty) {
        listArea = SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: EmptyStateView(
            icon: Icons.receipt_long_outlined,
            title: l10n.expensesTransactionListEmpty,
            subtitle: l10n.expensesTransactionListEmptyBody,
          ),
        );
      } else if (isWide || isTablet) {
        listArea = TransactionTable(
          data: data,
          accountsById: accountsById,
          categoriesById: categoriesById,
          selectedIds: selected,
          onToggleRow: (id) {
            if (id != null) listController.toggleSelection(id);
          },
          onEdit: (id) => context.push(
            '${Routes.expensesTransactionEdit_(txId: id)}?accountId=${widget.initialAccountId ?? ''}',
          ),
          onDelete: (id) async {
            await listController.deleteOne(id);
          },
          onTap: (id) =>
              context.push(Routes.expensesTransactionDetail_(txId: id)),
        );
      } else {
        final grouped = _groupByDate(data.transactions);
        listArea = ListView.builder(
          itemCount: grouped.length,
          itemBuilder: (context, i) {
            final entry = grouped.entries.elementAt(i);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: Theme.of(context).colorScheme.surfaceContainerLow,
                  padding: const EdgeInsets.symmetric(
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
                    onEdit: () => context.push(
                      '${Routes.expensesTransactionEdit_(txId: tx.id)}?accountId=${widget.initialAccountId ?? ''}',
                    ),
                    onDelete: () async {
                      await listController.deleteOne(tx.id);
                    },
                  ),
                ),
              ],
            );
          },
        );
      }
    } else {
      final calState = ref.watch(
        transactionCalendarControllerProvider(widget.initialAccountId),
      );
      listArea = TransactionCalendarView(
        state: calState,
        onDayTap: (day) {
          queryController.updateDates(
            start: DateTime(day.year, day.month, day.day),
            end: DateTime(day.year, day.month, day.day + 1),
          );
          queryController.setView(TransactionView.list);
        },
        onMonthChange: (year, month) {
          ref
              .read(
                transactionCalendarControllerProvider(
                  widget.initialAccountId,
                ).notifier,
              )
              .loadMonth(year, month);
        },
      );
    }

    final pagination = TransactionPagination(
      query: queryState.query,
      totalCount: data.totalCount,
      onPageSizeChanged: queryController.updatePageSize,
      onPrev: listController.prevPage,
      onNext: listController.nextPage,
    );

    final selectionBar = selected.isEmpty
        ? null
        : TransactionSelectionBar(
            selectedCount: selected.length,
            onClear: listController.clearSelection,
            onDelete: () async {
              final confirmed = await _confirmBulkDeleteSheet(context, l10n);
              if (confirmed != true) return;
              try {
                await listController.deleteSelected();
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.expensesTransactionsAllDeleteError),
                  ),
                );
              }
            },
          );

    return Column(
      children: [
        // When optional app bar support is enabled, hide this page header so the
        // title and navigation action remain single-source.
        _TitleHeader(l10n: l10n, ready: ready, queryState: queryState),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: totalsCard,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: SearchBar(
                  hintText: l10n.expensesTransactionsAllSearch,
                  leading: const Icon(Icons.search, size: 20),
                  elevation: WidgetStateProperty.all(0),
                  backgroundColor: WidgetStateProperty.all(
                    Theme.of(context).colorScheme.surfaceContainerLow,
                  ),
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
        const SizedBox(height: HoomiSpacing.xs),
        ?selectionBar,
        Expanded(child: listArea),
        pagination,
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
          key = DateFormat.yMMMd().format(d);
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
  AppLocalizations l10n,
) {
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
              l10n.expensesTransactionsAllDeleteTitle,
              style: HoomiOneUi.title(ctx),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesTransactionsAllDeleteBody,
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
              subtitle: ready == null ? '' : '${ready!.data.totalCount} items',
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
