import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
import 'expenses_repository.dart';

/// Cache-aware decorator for [ExpensesRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read-only cache for `expenses`. Caches the
/// primary user-facing reads (accounts, categories, transactions, tags); the
/// rest of the surface (statistics, importers, calendars, maps, MCP, …) is a
/// straight pass-through. Mutations bypass the cache.
class CachedExpensesRepository implements ExpensesRepository {
  CachedExpensesRepository({
    required ExpensesRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  })  : _inner = inner,
        _clock = clock ?? DateTime.now,
        _refreshCooldown = refreshCooldown;

  static const _accountsType = 'expenses_accounts';
  static const _accountType = 'expenses_account';
  static const _categoriesType = 'expenses_categories';
  static const _categoryType = 'expenses_category';
  static const _transactionsType = 'expenses_transactions';
  static const _transactionType = 'expenses_transaction';
  static const _tagsType = 'expenses_tags';

  final ExpensesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();
  String _hashParams(Map<String, Object?> p) =>
      p.entries.map((e) => '${e.key}=${e.value}').join('&').hashCode.toString();

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
    final row = await (db.select(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.equals(type))
          ..where((t) => t.entityId.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    try {
      final v = jsonDecode(row.payloadJson);
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _write(int g, String type, String id, Map<String, dynamic> payload) async {
    await db.into(db.cachedEntities).insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$g:$type:$id',
            groupId: g,
            entityType: type,
            entityId: id,
            payloadJson: jsonEncode(payload),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;
    for (final key in _trackedKeys.toList(growable: false)) {
      try {
        final g = _gid();
        if (g == null) continue;
        if (key.startsWith('$_accountType:item:$g:')) {
          final id = key.substring('$_accountType:item:$g:'.length);
          final fresh = await _inner.fetchAccount(id);
          await _write(g, _accountType, id, fresh.toJson());
        } else if (key.startsWith('$_categoryType:item:$g:')) {
          final id = key.substring('$_categoryType:item:$g:'.length);
          final fresh = await _inner.fetchCategory(id);
          await _write(g, _categoryType, id, fresh.toJson());
        } else if (key.startsWith('$_transactionType:item:$g:')) {
          final id = key.substring('$_transactionType:item:$g:'.length);
          final fresh = await _inner.fetchTransaction(id);
          await _write(g, _transactionType, id, fresh.toJson());
        }
      } catch (e) {
        printLog('[CachedExpensesRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.isIn([
                _accountsType,
                _accountType,
                _categoriesType,
                _categoryType,
                _transactionsType,
                _transactionType,
                _tagsType,
              ])))
        .go();
    _trackedKeys.clear();
  }

  /// Runs [operation] against the inner repo and invalidates this group's
  /// cache on success. The list/detail controllers reload after a successful
  /// mutation, so leaving the read cache intact makes that reload return
  /// stale data until the screen is recreated — see shopping repo for the
  /// same pattern.
  Future<T> _mutate<T>(Future<T> Function() operation) async {
    final result = await operation();
    await invalidateAll();
    return result;
  }

  // ─── Cached reads ─────────────────────────────────────────────────────────

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchAccounts(cancelToken: cancelToken);
    const id = 'all';
    final hit = await _read(g, _accountsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(AccountOut.fromJson)
            .toList(growable: false);
      }
      return const <AccountOut>[];
    }
    final fresh = await _inner.fetchAccounts(cancelToken: cancelToken);
    await _write(
      g,
      _accountsType,
      id,
      {'items': fresh.map((a) => a.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<AccountOut> fetchAccount(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchAccount(id, cancelToken: cancelToken);
    _trackedKeys.add('$_accountType:item:$g:$id');
    final hit = await _read(g, _accountType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshAccount(capturedG, capturedId));
      return AccountOut.fromJson(hit);
    }
    final fresh = await _inner.fetchAccount(id, cancelToken: cancelToken);
    await _write(g, _accountType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshAccount(int g, String id) async {
    try {
      final fresh = await _inner.fetchAccount(id);
      await _write(g, _accountType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedExpensesRepository] refresh account $id failed: $e');
    }
  }

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategories(cancelToken: cancelToken);
    const id = 'all';
    final hit = await _read(g, _categoriesType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        try {
          return items
              .whereType<Map<String, dynamic>>()
              .map(CategoryOut.fromJson)
              .toList(growable: false);
        } catch (e) {
          // ponytail: corrupt cache row — fall through to network and overwrite.
          printLog('[CachedExpensesRepository] cached categories parse failed: $e');
        }
      }
    }
    final fresh = await _inner.fetchCategories(cancelToken: cancelToken);
    await _write(
      g,
      _categoriesType,
      id,
      {'items': fresh.map((c) => c.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<CategoryOut> fetchCategory(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategory(id, cancelToken: cancelToken);
    _trackedKeys.add('$_categoryType:item:$g:$id');
    final hit = await _read(g, _categoryType, id);
    if (hit != null) {
      return CategoryOut.fromJson(hit);
    }
    final fresh = await _inner.fetchCategory(id, cancelToken: cancelToken);
    await _write(g, _categoryType, id, fresh.toJson());
    return fresh;
  }

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchTransactions(query, cancelToken: cancelToken);
    }
    final cacheKey = _transactionsCacheKey(query);
    final hit = await _read(g, _transactionsType, cacheKey);
    if (hit != null) {
      return TransactionListOut.fromJson(hit);
    }
    final fresh = await _inner.fetchTransactions(
      query,
      cancelToken: cancelToken,
    );
    await _write(g, _transactionsType, cacheKey, fresh.toJson());
    return fresh;
  }

  String _transactionsCacheKey(TransactionQuery query) {
    final j = query.toApiJson()..remove('page');
    final sorted = j.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
    return sorted.map((e) => '${e.key}=${e.value}').join('&');
  }

  @override
  Future<TransactionOut> fetchTransaction(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchTransaction(id, cancelToken: cancelToken);
    _trackedKeys.add('$_transactionType:item:$g:$id');
    final hit = await _read(g, _transactionType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshTransaction(capturedG, capturedId));
      return TransactionOut.fromJson(hit);
    }
    final fresh = await _inner.fetchTransaction(id, cancelToken: cancelToken);
    await _write(g, _transactionType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshTransaction(int g, String id) async {
    try {
      final fresh = await _inner.fetchTransaction(id);
      await _write(g, _transactionType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedExpensesRepository] refresh tx $id failed: $e');
    }
  }

  @override
  Future<List<TagOut>> fetchTags({
    String? tagGroupId,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchTags(tagGroupId: tagGroupId, cancelToken: cancelToken);
    }
    final h = _hashParams({
      'tagGroupId': tagGroupId,
      'cancel': cancelToken?.hashCode,
    });
    final id = 'list:$h';
    final hit = await _read(g, _tagsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(TagOut.fromJson)
            .toList(growable: false);
      }
      return const <TagOut>[];
    }
    final fresh = await _inner.fetchTags(
      tagGroupId: tagGroupId,
      cancelToken: cancelToken,
    );
    await _write(
      g,
      _tagsType,
      id,
      {'items': fresh.map((t) => t.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  // ─── Pass-through (un-cached) ──────────────────────────────────────────────

  @override
  Future<AccountOut> createAccount(
    AccountCreate request, {
    CancelToken? cancelToken,
  }) =>
      _mutate(
        () => _inner.createAccount(request, cancelToken: cancelToken),
      );

  @override
  Future<AccountOut> updateAccount(
    String id,
    AccountUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _mutate(
        () => _inner.updateAccount(id, request, cancelToken: cancelToken),
      );

  @override
  Future<void> deleteAccount(String id, {CancelToken? cancelToken}) =>
      _mutate(() => _inner.deleteAccount(id, cancelToken: cancelToken));

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchAccountBalance(id, cancelToken: cancelToken);

  @override
  Future<void> moveAccountTransactions(
    String id,
    MoveTransactionsRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.moveAccountTransactions(id, request, cancelToken: cancelToken);

  @override
  Future<ReconciliationStatement> fetchAccountReconciliation(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchAccountReconciliation(id, cancelToken: cancelToken);

  @override
  Future<CategoryOut> createCategory(
    CategoryCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createCategory(request, cancelToken: cancelToken);

  @override
  Future<CategoryOut> updateCategory(
    String id,
    CategoryUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateCategory(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) =>
      _inner.deleteCategory(id, cancelToken: cancelToken);

  @override
  Future<TransactionOut> createTransaction(
    TransactionCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTransaction(request, cancelToken: cancelToken);

  @override
  Future<TransactionOut> createTransactionWithSplits(
    TransactionCreateWithSplits request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTransactionWithSplits(request, cancelToken: cancelToken);

  @override
  Future<TransactionOut> updateTransaction(
    String id,
    TransactionUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateTransaction(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTransaction(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTransaction(id, cancelToken: cancelToken);

  @override
  Future<void> batchDeleteTransactions(
    BatchDeleteRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.batchDeleteTransactions(request, cancelToken: cancelToken);

  @override
  Future<CalendarOut> fetchTransactionCalendar({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchTransactionCalendar(query: query, cancelToken: cancelToken);

  @override
  Future<String> exportTransactionsCsv({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
    ResponseType responseType = ResponseType.plain,
  }) =>
      _inner.exportTransactionsCsv(
        query: query,
        cancelToken: cancelToken,
        responseType: responseType,
      );

  @override
  Future<List<TransactionMapPoint>> fetchTransactionsMap({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchTransactionsMap(query: query, cancelToken: cancelToken);

  @override
  Future<DuplicateCheckOut> checkTransactionDuplicate({
    required Map<String, dynamic> query,
    CancelToken? cancelToken,
  }) =>
      _inner.checkTransactionDuplicate(query: query, cancelToken: cancelToken);

  @override
  Future<void> setTransactionLocation(
    String id,
    SetLocationRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.setTransactionLocation(id, request, cancelToken: cancelToken);

  @override
  Future<void> assignTransactionTags(
    String id,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.assignTransactionTags(id, request, cancelToken: cancelToken);

  @override
  Future<List<TagOut>> getTransactionTags(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.getTransactionTags(id, cancelToken: cancelToken);

  @override
  Future<List<PictureOut>> fetchPictures(
    String txId, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchPictures(txId, cancelToken: cancelToken);

  @override
  Future<PictureOut> uploadPicture(
    String txId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) =>
      _inner.uploadPicture(
        txId,
        filePath,
        filename: filename,
        cancelToken: cancelToken,
      );

  @override
  Future<void> deletePicture(
    String txId,
    String pictureId, {
    CancelToken? cancelToken,
  }) =>
      _inner.deletePicture(txId, pictureId, cancelToken: cancelToken);

  @override
  Future<ReceiptResult> recognizeReceipt(
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) =>
      _inner.recognizeReceipt(
        filePath,
        filename: filename,
        cancelToken: cancelToken,
      );

  @override
  Future<List<TagGroupOut>> fetchTagGroups({CancelToken? cancelToken}) =>
      _inner.fetchTagGroups(cancelToken: cancelToken);

  @override
  Future<TagGroupOut> createTagGroup(
    TagGroupCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTagGroup(request, cancelToken: cancelToken);

  @override
  Future<TagGroupOut> updateTagGroup(
    String id,
    TagGroupUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateTagGroup(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTagGroup(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTagGroup(id, cancelToken: cancelToken);

  @override
  Future<void> reorderTagGroups(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.reorderTagGroups(request, cancelToken: cancelToken);

  @override
  Future<TagOut> createTag(
    TagCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTag(request, cancelToken: cancelToken);

  @override
  Future<TagOut> updateTag(
    String id,
    TagUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateTag(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTag(id, cancelToken: cancelToken);

  @override
  Future<void> reorderTags(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.reorderTags(request, cancelToken: cancelToken);

  @override
  Future<List<TemplateOut>> fetchTemplates({
    String? templateType,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchTemplates(
        templateType: templateType,
        cancelToken: cancelToken,
      );

  @override
  Future<TemplateOut> createTemplate(
    TemplateCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTemplate(request, cancelToken: cancelToken);

  @override
  Future<List<TemplateOut>> matchTemplates({
    required String keyword,
    CancelToken? cancelToken,
  }) =>
      _inner.matchTemplates(keyword: keyword, cancelToken: cancelToken);

  @override
  Future<TemplateOut> fetchTemplate(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchTemplate(id, cancelToken: cancelToken);

  @override
  Future<TemplateOut> updateTemplate(
    String id,
    TemplateUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateTemplate(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTemplate(id, cancelToken: cancelToken);

  @override
  Future<void> assignTemplateTags(
    String templateId,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.assignTemplateTags(
        templateId,
        request,
        cancelToken: cancelToken,
      );

  @override
  Future<List<BudgetOut>> fetchBudgets({CancelToken? cancelToken}) =>
      _inner.fetchBudgets(cancelToken: cancelToken);

  @override
  Future<BudgetOut> fetchBudget(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchBudget(id, cancelToken: cancelToken);

  @override
  Future<BudgetOut> createBudget(
    BudgetCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createBudget(request, cancelToken: cancelToken);

  @override
  Future<BudgetOut> updateBudget(
    String id,
    BudgetUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateBudget(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteBudget(String id, {CancelToken? cancelToken}) =>
      _inner.deleteBudget(id, cancelToken: cancelToken);

  @override
  Future<BudgetProgressOut> fetchBudgetProgress(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchBudgetProgress(id, cancelToken: cancelToken);

  @override
  Future<List<CategoryOut>> resetCategoryDefaults({CancelToken? cancelToken}) =>
      _inner.resetCategoryDefaults(cancelToken: cancelToken);

  @override
  Future<void> reorderCategories(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.reorderCategories(request, cancelToken: cancelToken);

  @override
  Future<List<ExchangeRateOut>> fetchExchangeRates({CancelToken? cancelToken}) =>
      _inner.fetchExchangeRates(cancelToken: cancelToken);

  @override
  Future<List<RateFetchResult>> refreshExchangeRates({CancelToken? cancelToken}) =>
      _inner.refreshExchangeRates(cancelToken: cancelToken);

  @override
  Future<List<RateHistoryOut>> fetchExchangeRateHistory(
    ExchangeRateHistoryQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchExchangeRateHistory(query, cancelToken: cancelToken);

  @override
  Future<ExchangeRateOut> setCustomExchangeRate(
    String from,
    String to,
    SetExchangeRateRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.setCustomExchangeRate(
        from,
        to,
        request,
        cancelToken: cancelToken,
      );

  @override
  Future<ImportPreviewResponse> importPreview({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    CancelToken? cancelToken,
  }) =>
      _inner.importPreview(
        filePath: filePath,
        format: format,
        accountId: accountId,
        filename: filename,
        columnMapping: columnMapping,
        delimiter: delimiter,
        cancelToken: cancelToken,
      );

  @override
  Future<List<ImportBatchOut>> fetchImportBatches({CancelToken? cancelToken}) =>
      _inner.fetchImportBatches(cancelToken: cancelToken);

  @override
  Future<DeletedCount> rollbackImportBatch(
    String batchId, {
    CancelToken? cancelToken,
  }) =>
      _inner.rollbackImportBatch(batchId, cancelToken: cancelToken);

  @override
  Future<List<ImportRuleOut>> fetchImportRules({CancelToken? cancelToken}) =>
      _inner.fetchImportRules(cancelToken: cancelToken);

  @override
  Future<ImportRuleCreated> createImportRule(
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createImportRule(request, cancelToken: cancelToken);

  @override
  Future<ImportRuleCreated> updateImportRule(
    String id,
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateImportRule(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteImportRule(String id, {CancelToken? cancelToken}) =>
      _inner.deleteImportRule(id, cancelToken: cancelToken);

  @override
  Future<String> fetchImportTemplate({CancelToken? cancelToken}) =>
      _inner.fetchImportTemplate(cancelToken: cancelToken);

  @override
  Future<List<CategoryStatRow>> fetchStatsCategories(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchStatsCategories(query, cancelToken: cancelToken);

  @override
  Future<List<MonthlyTrendRow>> fetchStatsMonthly(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchStatsMonthly(query, cancelToken: cancelToken);

  @override
  Future<List<AssetTrendPoint>> fetchStatsAssetTrends(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchStatsAssetTrends(query, cancelToken: cancelToken);

  @override
  Future<List<SankeyFlowRow>> fetchStatsSankey(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchStatsSankey(query, cancelToken: cancelToken);

  @override
  Future<List<HeatmapDayRow>> fetchStatsHeatmap(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchStatsHeatmap(query, cancelToken: cancelToken);

  @override
  Future<List<AmountsQueryRow>> fetchStatsAmounts(
    StatsQuery query, {
    CancelToken? cancelToken,
    AmountsGroupBy groupBy = AmountsGroupBy.category,
  }) =>
      _inner.fetchStatsAmounts(
        query,
        cancelToken: cancelToken,
        groupBy: groupBy,
      );

  @override
  Future<List<ExplorerOut>> fetchExplorers({CancelToken? cancelToken}) =>
      _inner.fetchExplorers(cancelToken: cancelToken);

  @override
  Future<ExplorerOut> createExplorer(
    ExplorerCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createExplorer(request, cancelToken: cancelToken);

  @override
  Future<ExplorerOut> fetchExplorer(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchExplorer(id, cancelToken: cancelToken);

  @override
  Future<ExplorerOut> updateExplorer(
    String id,
    ExplorerUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateExplorer(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteExplorer(String id, {CancelToken? cancelToken}) =>
      _inner.deleteExplorer(id, cancelToken: cancelToken);

  @override
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchExplorerResults(id, cancelToken: cancelToken);

  @override
  Future<FormatPreferences> fetchFormatPreferences({CancelToken? cancelToken}) =>
      _inner.fetchFormatPreferences(cancelToken: cancelToken);

  @override
  Future<FormatPreferences> setFormatPreferences(
    FormatPreferences request, {
    CancelToken? cancelToken,
  }) =>
      _inner.setFormatPreferences(request, cancelToken: cancelToken);

  @override
  Future<JsonRpcResponse> callMcp(
    JsonRpcRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.callMcp(request, cancelToken: cancelToken);

  @override
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchMapTile(provider, z, x, y, cancelToken: cancelToken);

  // ─── v2.3 pass-throughs (Phase 22 / 23 / 24) ─────────────────────────────

  // Phase 22 — async imports.
  @override
  Future<ImportJobEnqueueOut> enqueueImport({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    String? notes,
    CancelToken? cancelToken,
  }) =>
      _inner.enqueueImport(
        filePath: filePath,
        format: format,
        accountId: accountId,
        filename: filename,
        columnMapping: columnMapping,
        delimiter: delimiter,
        notes: notes,
        cancelToken: cancelToken,
      );

  @override
  Future<ImportJobOut> fetchImportJob(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchImportJob(id, cancelToken: cancelToken);

  @override
  Future<ImportJobOut> retryImportJob(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.retryImportJob(id, cancelToken: cancelToken);

  // Phase 23 — merchant clustering.
  @override
  Future<List<MerchantClusterOut>> fetchClusters({
    String? status,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchClusters(status: status, cancelToken: cancelToken);

  @override
  Future<MerchantClusterOut> acceptCluster(
    String id,
    ClusterAcceptRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.acceptCluster(id, request, cancelToken: cancelToken);

  @override
  Future<MerchantClusterOut> rejectCluster(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.rejectCluster(id, cancelToken: cancelToken);

  @override
  Future<List<NormalizationRuleOut>> fetchNormalizationRules({
    bool? active,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchNormalizationRules(active: active, cancelToken: cancelToken);

  // Phase 24 — envelope budgeting.
  @override
  Future<List<EnvelopeOutV2>> fetchEnvelopes({
    String? status,
    CancelToken? cancelToken,
  }) =>
      _inner.fetchEnvelopes(status: status, cancelToken: cancelToken);

  @override
  Future<EnvelopeOutV2> createEnvelope(
    EnvelopeCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createEnvelope(request, cancelToken: cancelToken);

  @override
  Future<EnvelopeOutV2> fetchEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchEnvelope(id, cancelToken: cancelToken);

  @override
  Future<EnvelopeOutV2> updateEnvelope(
    String id,
    EnvelopeUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateEnvelope(id, request, cancelToken: cancelToken);

  @override
  Future<EnvelopeOutV2> archiveEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.archiveEnvelope(id, cancelToken: cancelToken);

  @override
  Future<EnvelopeForecastOutV2> fetchEnvelopeForecast(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchEnvelopeForecast(id, cancelToken: cancelToken);

  @override
  Future<List<FundingEventOutV2>> fetchFundingEvents(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchFundingEvents(id, cancelToken: cancelToken);

  @override
  Future<void> setTemplateTags(
    String id,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.setTemplateTags(id, request, cancelToken: cancelToken);
}
