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
import 'widgets/transaction_filter_bar.dart';
import 'widgets/transaction_list_row.dart';
import 'widgets/transaction_pagination.dart';
import 'widgets/transaction_selection_bar.dart';
import 'widgets/transaction_table.dart';
import 'widgets/transaction_totals_card.dart';

/// All-transactions list screen (Phase 113).
///
/// Same widget powers both `/expenses/transactions` (no scope) and
/// `/expenses/wallets/:id/transactions` (account scope via [initialAccountId]).
///
/// When [showAppBar] is `false` (the route-factory default), the screen owns
/// the title strip + FAB so it can be embedded inside any shell.
class ExpensesTransactionsAllScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionsAllScreen({
    super.key,
    this.initialAccountId,
    this.showAppBar = false,
  });

  final String? initialAccountId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionsAllScreen> createState() =>
      _ExpensesTransactionsAllScreenState();
}

class _ExpensesTransactionsAllScreenState
    extends ConsumerState<ExpensesTransactionsAllScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 1024;
    final isTablet = width >= 600 && width < 1024;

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
    final referenceLoading = tagsState.status == TagsListStatus.loading ||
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
      body = RefreshIndicator(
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
      backgroundColor: colors.bg,
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesTransactionsTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => context.push(
                    '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () {
                    AnalyticsService.instance.logEvent(
                      'expenses_transactions_export',
                    );
                    showExportDialog(
                      context,
                      filters: queryState.query,
                      selectedIds: ready?.selectedIds.toList(),
                    );
                  },
                ),
              ],
            )
          : null,
      floatingActionButton: widget.showAppBar
          ? null
          : FloatingActionButton.extended(
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              onPressed: () => context.push(
                '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
              ),
              icon: const Icon(Icons.add),
              label: Text(l10n.expensesTransactionAddTitle),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(child: body),
      ),
    );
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

    final totalsCard = TransactionTotalsCard(
      data: data,
      selectedCount: selected.length,
      view: view,
      onViewChanged: queryController.setView,
    );

    final filterBar = TransactionFilterBar(
      state: queryState,
      accounts: accounts,
      categories: categories,
      tags: tags,
      tagGroups: tagGroups,
      referenceLoading: referenceLoading,
      controller: queryController,
    );

    Widget listArea;
    if (view == TransactionView.list) {
      if (empty) {
        listArea = EmptyStateView(
          icon: Icons.receipt_long_outlined,
          title: l10n.expensesTransactionListEmpty,
          subtitle: l10n.expensesTransactionListEmptyBody,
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
          onTap: (id) => context.push(
            Routes.expensesTransactionDetail_(txId: id),
          ),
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
                  color: colors.surface,
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Text(
                    entry.key,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                ...entry.value.map(
                  (tx) => TransactionListRow(
                    tx: tx,
                    account: accountsById[tx.accountId],
                    category: categoriesById[tx.categoryId ?? ''],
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
              final confirmed = await _confirmBulkDelete(context, l10n);
              if (confirmed != true) return;
              try {
                await listController.deleteSelected();
              } catch (_) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.expensesTransactionsAllDeleteError)),
                );
              }
            },
          );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 320, child: filterBar),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                if (!widget.showAppBar) _TitleHeader(l10n: l10n),
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: totalsCard,
                ),
                ?selectionBar,
                Expanded(child: listArea),
                pagination,
              ],
            ),
          ),
        ],
      );
    }
    return Column(
      children: [
        if (!widget.showAppBar) _TitleHeader(l10n: l10n),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            children: [
              Expanded(child: totalsCard),
              IconButton(
                icon: const Icon(Icons.filter_alt),
                onPressed: () => showTransactionsFilterSheet(
                  context,
                  ref,
                  initialAccountId: widget.initialAccountId,
                ),
              ),
            ],
          ),
        ),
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

Future<bool?> _confirmBulkDelete(BuildContext context, AppLocalizations l10n) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.expensesTransactionsAllDeleteTitle),
      content: Text(l10n.expensesTransactionsAllDeleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l10n.expensesTransactionDeleteConfirm),
        ),
      ],
    ),
  );
}

class _TitleHeader extends StatelessWidget {
  const _TitleHeader({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          l10n.expensesTransactionsTitle,
          style: HoomiOneUi.title(context)?.copyWith(color: colors.ink),
        ),
      ),
    );
  }
}