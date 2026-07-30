import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics_service.dart';
import '../models/expenses_models.dart';
import '../models/transaction_query.dart';
import 'transaction_list_controller.dart';

class TransactionsQueryState {
  const TransactionsQueryState({
    required this.query,
    required this.view,
  });

  factory TransactionsQueryState.initial(String? accountId) =>
      TransactionsQueryState(
        query: TransactionQuery.empty().copyWith(accountId: accountId),
        view: TransactionView.list,
      );

  final TransactionQuery query;
  final TransactionView view;

  bool get hasActiveFilters => query.hasActiveFilters;

  TransactionsQueryState copyWith({
    TransactionQuery? query,
    TransactionView? view,
  }) =>
      TransactionsQueryState(
        query: query ?? this.query,
        view: view ?? this.view,
      );
}

class TransactionsQueryController
    extends StateNotifier<TransactionsQueryState> {
  TransactionsQueryController({
    required String? initialAccountId,
    required this.listController,
  })  : _initialAccountId = initialAccountId,
        super(TransactionsQueryState.initial(initialAccountId));

  final String? _initialAccountId;
  final TransactionListController listController;

  void _pushToList({bool isKeyword = false}) {
    final q = state.query.copyWith(accountId: _initialAccountId).copyWith(
      clearAccountId: _initialAccountId == null,
    );
    listController.setQuery(q, isKeyword: isKeyword);
  }

  void _logFilterChanged(String key, {required bool hasValue}) {
    AnalyticsService.instance.logEvent(
      'expenses_transactions_filter_changed',
      parameters: {'key': key, 'hasValue': hasValue},
    );
  }

  void updateKeyword(String? keyword) {
    state = state.copyWith(
      query: state.query.copyWith(
        keyword: keyword,
        clearKeyword: keyword == null || keyword.isEmpty,
        page: 1,
      ),
    );
    _pushToList(isKeyword: true);
    _logFilterChanged('keyword',
        hasValue: keyword != null && keyword.isNotEmpty);
  }

  void updateAccount(String? id) {
    state = state.copyWith(
      query: state.query.copyWith(
        accountId: id,
        clearAccountId: id == null,
        page: 1,
      ),
    );
    _pushToList();
    _logFilterChanged('account', hasValue: id != null);
  }

  void updateCategory(String? id) {
    state = state.copyWith(
      query: state.query.copyWith(
        categoryId: id,
        clearCategoryId: id == null,
        page: 1,
      ),
    );
    _pushToList();
    _logFilterChanged('category', hasValue: id != null);
  }

  void updateType(TransactionType? type) {
    state = state.copyWith(
      query: state.query.copyWith(
        type: type,
        clearType: type == null,
        page: 1,
      ),
    );
    _pushToList();
    _logFilterChanged('type', hasValue: type != null);
  }

  void updateDates({DateTime? start, DateTime? end}) {
    state = state.copyWith(
      query: state.query.copyWith(
        startTime: start,
        endTime: end,
        clearStartTime: start == null,
        clearEndTime: end == null,
        page: 1,
      ),
    );
    _pushToList();
    _logFilterChanged('dates', hasValue: start != null || end != null);
  }

  void updateTags(List<String> ids, TagFilterMode mode) {
    state = state.copyWith(
      query: state.query.copyWith(
        tagIds: ids,
        tagFilterMode: mode,
        page: 1,
      ),
    );
    _pushToList();
    _logFilterChanged('tags', hasValue: ids.isNotEmpty);
  }

  void updateTagMode(TagFilterMode mode) {
    state = state.copyWith(
      query: state.query.copyWith(tagFilterMode: mode, page: 1),
    );
    _pushToList();
  }

  void updateSort(TransactionSort sort, TransactionSortDir dir) {
    state = state.copyWith(
      query: state.query.copyWith(sort: sort, sortDir: dir, page: 1),
    );
    _pushToList();
  }

  void updatePageSize(int pageSize) {
    state = state.copyWith(
      query: state.query.copyWith(pageSize: pageSize, page: 1),
    );
    _pushToList();
  }

  void updatePage(int page) {
    state = state.copyWith(query: state.query.copyWith(page: page));
    _pushToList();
  }

  void setView(TransactionView view) {
    state = state.copyWith(view: view);
    AnalyticsService.instance.logEvent(
      'expenses_transactions_view_mode',
      parameters: {'mode': view.name},
    );
  }

  void resetFilters() {
    state = TransactionsQueryState.initial(_initialAccountId);
    _pushToList();
    _logFilterChanged('reset', hasValue: false);
  }
}

final transactionsQueryControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionsQueryController, TransactionsQueryState, String?>(
  (ref, initialAccountId) {
    final list = ref.read(
      transactionListControllerProvider(initialAccountId).notifier,
    );
    return TransactionsQueryController(
      initialAccountId: initialAccountId,
      listController: list,
    );
  },
);