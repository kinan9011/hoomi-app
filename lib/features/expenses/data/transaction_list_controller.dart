// Phase 113 — All-transactions list controller (sealed state + debouncing).
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
import 'account_list_controller.dart';
import 'expenses_repository.dart';
import 'transaction_calendar_controller.dart';
import 'transaction_detail_controller.dart';

// ─── State ────────────────────────────────────────────────────────────────────

sealed class TransactionListState {
  const TransactionListState({required this.activeQuery});
  final TransactionQuery activeQuery;
}

class TransactionListInitial extends TransactionListState {
  const TransactionListInitial({required super.activeQuery});
}

class TransactionListLoading extends TransactionListState {
  const TransactionListLoading({required super.activeQuery});
}

class TransactionListReady extends TransactionListState {
  const TransactionListReady({
    required super.activeQuery,
    required this.data,
    required this.selectedIds,
  });

  final TransactionListOut data;
  final Set<String> selectedIds;
}

class TransactionListError extends TransactionListState {
  const TransactionListError({
    required super.activeQuery,
    required this.message,
    this.stale,
  });

  final String message;
  final TransactionListOut? stale;
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final transactionListControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionListController, TransactionListState, String?>((
      ref,
      accountId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = TransactionListController(
        repository: ref.read(expensesRepositoryProvider),
        initialAccountId: accountId,
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });

/// Refreshes every live transaction view after a create / edit / delete:
/// the all-transactions list (key `null`), wallet-scoped lists and calendars
/// for [accountIds], the detail of [transactionId], and wallet balances.
///
/// Lists are refreshed in place rather than invalidated: invalidating would
/// drop the user's filters and orphan the query controller, which holds a
/// reference to the list notifier.
void refreshTransactionViews(
  WidgetRef ref, {
  Iterable<String?> accountIds = const [],
  String? transactionId,
}) {
  final keys = <String?>{null, ...accountIds.where((id) => id != '')};
  for (final key in keys) {
    final list = transactionListControllerProvider(key);
    if (ref.exists(list)) ref.read(list.notifier).refresh();
    final calendar = transactionCalendarControllerProvider(key);
    if (ref.exists(calendar)) ref.read(calendar.notifier).reload();
  }
  if (transactionId != null) {
    final detail = transactionDetailControllerProvider(transactionId);
    if (ref.exists(detail)) ref.read(detail.notifier).load();
  }
  if (ref.exists(accountListControllerProvider)) {
    ref.read(accountListControllerProvider.notifier).load();
  }
}

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionListController extends StateNotifier<TransactionListState> {
  TransactionListController({
    required ExpensesRepository repository,
    required String? initialAccountId,
    required CancelToken cancelToken,
    Duration keywordDebounce = const Duration(milliseconds: 300),
    Duration fieldDebounce = const Duration(milliseconds: 120),
  }) : _repository = repository,
       _initialAccountId = initialAccountId,
       _cancelToken = cancelToken,
       _keywordDebounce = keywordDebounce,
       _fieldDebounce = fieldDebounce,
       super(
         TransactionListInitial(
           activeQuery: TransactionQuery.empty().copyWith(
             accountId: initialAccountId,
           ),
         ),
       );

  final ExpensesRepository _repository;
  final String? _initialAccountId;
  final CancelToken _cancelToken;
  final Duration _keywordDebounce;
  final Duration _fieldDebounce;

  Timer? _debounce;
  int _requestId = 0;

  void _scheduleFetch(TransactionQuery query, {bool isKeyword = false}) {
    _debounce?.cancel();
    final delay = isKeyword ? _keywordDebounce : _fieldDebounce;
    _debounce = Timer(delay, () => _runFetch(query));
  }

  void _updateActiveQuery(TransactionQuery query) {
    final current = state;
    if (current is TransactionListReady) {
      state = TransactionListReady(
        activeQuery: query,
        data: current.data,
        selectedIds: const <String>{},
      );
    } else if (current is TransactionListLoading) {
      state = TransactionListLoading(activeQuery: query);
    } else if (current is TransactionListError) {
      state = TransactionListError(
        activeQuery: query,
        message: current.message,
        stale: current.stale,
      );
    } else {
      state = TransactionListInitial(activeQuery: query);
    }
  }

  Future<void> _runFetch(TransactionQuery query) async {
    final id = ++_requestId;
    try {
      final data = await _repository.fetchTransactions(
        query,
        cancelToken: _cancelToken,
      );
      if (id != _requestId || !mounted) return;
      final existingSelection = state is TransactionListReady
          ? (state as TransactionListReady).selectedIds
                .where((id) => data.transactions.any((t) => t.id == id))
                .toSet()
          : <String>{};
      state = TransactionListReady(
        activeQuery: state.activeQuery,
        data: data,
        selectedIds: existingSelection,
      );
    } catch (error) {
      if (id != _requestId || !mounted) return;
      printError(error, null, '[TransactionListController] fetch failed');
      final stale = state is TransactionListReady
          ? (state as TransactionListReady).data
          : null;
      state = TransactionListError(
        activeQuery: state.activeQuery,
        message: error.toString(),
        stale: stale,
      );
    }
  }

  Future<void> load() async {
    final q = state.activeQuery;
    _debounce?.cancel();
    await _runFetch(q);
  }

  Future<void> refresh() => load();

  void setQuery(
    TransactionQuery next, {
    bool resetPage = true,
    bool isKeyword = false,
  }) {
    final merged =
        resetPage && next.page != 1 && next.page == state.activeQuery.page
        ? next.copyWith(page: 1)
        : next;
    final query = merged
        .copyWith(accountId: _initialAccountId)
        .copyWith(clearAccountId: _initialAccountId == null);
    _updateActiveQuery(query);
    _scheduleFetch(query, isKeyword: isKeyword);
  }

  Future<void> nextPage() async {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final totalPages = (ready.data.totalCount / ready.activeQuery.pageSize)
        .ceil()
        .clamp(1, 9999);
    if (ready.activeQuery.page >= totalPages) return;
    setQuery(
      ready.activeQuery.copyWith(page: ready.activeQuery.page + 1),
      resetPage: false,
    );
  }

  Future<void> prevPage() async {
    final ready = state;
    if (ready is! TransactionListReady) return;
    if (ready.activeQuery.page <= 1) return;
    setQuery(
      ready.activeQuery.copyWith(page: ready.activeQuery.page - 1),
      resetPage: false,
    );
  }

  void toggleSelection(String id) {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final next = Set<String>.from(ready.selectedIds);
    if (!next.add(id)) next.remove(id);
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: next,
    );
  }

  void toggleSelectAll() {
    final ready = state;
    if (ready is! TransactionListReady) return;
    final ids = ready.data.transactions.map((t) => t.id).toSet();
    final next = ready.selectedIds.containsAll(ids) && ids.isNotEmpty
        ? <String>{}
        : ids;
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: next,
    );
  }

  void clearSelection() {
    final ready = state;
    if (ready is! TransactionListReady) return;
    state = TransactionListReady(
      activeQuery: ready.activeQuery,
      data: ready.data,
      selectedIds: const <String>{},
    );
  }

  Future<void> deleteOne(String id) async {
    try {
      await _repository.deleteTransaction(id, cancelToken: _cancelToken);
      await refresh();
    } catch (error) {
      printError(error, null, '[TransactionListController] deleteOne failed');
      rethrow;
    }
  }

  Future<void> deleteSelected() async {
    final ready = state;
    if (ready is! TransactionListReady || ready.selectedIds.isEmpty) return;
    final ids = ready.selectedIds.toList();
    AnalyticsService.instance.logEvent(
      'expenses_transactions_bulk_delete',
      parameters: {'count': ids.length},
    );
    try {
      await _repository.batchDeleteTransactions(
        BatchDeleteRequest(ids: ids),
        cancelToken: _cancelToken,
      );
      await refresh();
    } catch (error) {
      printError(
        error,
        null,
        '[TransactionListController] deleteSelected failed',
      );
      rethrow;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
