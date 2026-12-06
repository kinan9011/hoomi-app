import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/expenses_api_paths.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';

final expensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  return ExpensesRepository(ref.watch(dioProvider));
});

class ExpensesRepository {
  const ExpensesRepository(this._dio);

  final Dio _dio;

  // ─── Accounts ──────────────────────────────────────────────────────────────

  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.accounts,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AccountOut.fromJson)
        .toList(growable: false);
  }

  Future<AccountOut> fetchAccount(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.account(id),
        cancelToken: cancelToken,
      ),
    );
    return AccountOut.fromJson(response.data ?? const {});
  }

  Future<AccountOut> createAccount(
    AccountCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.accounts,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AccountOut.fromJson(response.data ?? const {});
  }

  Future<AccountOut> updateAccount(
    String id,
    AccountUpdate request, {
    CancelToken? cancelToken,
  }) async {
    // Backend registers only `PUT /accounts/{id}` (PATCH → 405).
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.account(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AccountOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteAccount(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.account(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.accountBalance(id),
        cancelToken: cancelToken,
      ),
    );
    return AccountBalanceOut.fromJson(response.data ?? const {});
  }

  Future<void> moveAccountTransactions(
    String id,
    MoveTransactionsRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        ExpensesApiPaths.accountMoveTransactions(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<ReconciliationStatement> fetchAccountReconciliation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.accountReconciliation(id),
        cancelToken: cancelToken,
      ),
    );
    return ReconciliationStatement.fromJson(response.data ?? const {});
  }

  // ─── Categories ────────────────────────────────────────────────────────────

  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.categories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(CategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<CategoryOut> createCategory(
    CategoryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.categories,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return CategoryOut.fromJson(response.data ?? const {});
  }

  Future<CategoryOut> updateCategory(
    String id,
    CategoryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      // Backend route is PUT /categories/{id} (routes_expenses.go).
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.category(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return CategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.category(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Transactions (basic CRUD; expanded in Phase 102) ─────────────────────

  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.transactions,
        queryParameters: query.toApiJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionListOut.fromJson(
      response.data ?? const <String, dynamic>{},
    );
  }

  Future<TransactionOut> fetchTransaction(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.transaction(id),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<TransactionOut> createTransaction(
    TransactionCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.transactions,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  /// Same endpoint as [createTransaction] but accepts a body that may include
  /// `splits` (per `openapi.yaml` `TransactionCreateWithSplits`). Used by the
  /// transaction form when the user toggles "Split transaction" on.
  Future<TransactionOut> createTransactionWithSplits(
    TransactionCreateWithSplits request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.transactions,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<TransactionOut> updateTransaction(
    String id,
    TransactionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    // Backend routes only `PUT /transactions/{id}` (PATCH → 405).
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.transaction(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTransaction(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.transaction(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Transaction sub-resources (Phase 102 — API-03) ─────────────────────

  Future<void> batchDeleteTransactions(
    BatchDeleteRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.transactionsBatchDelete,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<CalendarOut> fetchTransactionCalendar({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.transactionsCalendar,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    return CalendarOut.fromJson(response.data ?? const {});
  }

  Future<String> exportTransactionsCsv({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
    ResponseType responseType = ResponseType.plain,
  }) async {
    final response = await _guard(
      () => _dio.get<String>(
        ExpensesApiPaths.transactionsExport,
        queryParameters: query,
        options: Options(responseType: responseType),
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? '';
  }

  Future<List<TransactionMapPoint>> fetchTransactionsMap({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.transactionsMap,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TransactionMapPoint.fromJson)
        .toList(growable: false);
  }

  Future<DuplicateCheckOut> checkTransactionDuplicate({
    required Map<String, dynamic> query,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.transactionsDuplicateCheck,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    return DuplicateCheckOut.fromJson(response.data ?? const {});
  }

  Future<void> setTransactionLocation(
    String id,
    SetLocationRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        ExpensesApiPaths.transactionLocation(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> assignTransactionTags(
    String id,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        ExpensesApiPaths.transactionTagsAssign(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<List<TagOut>> getTransactionTags(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.transactionTags(id),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagOut.fromJson)
        .toList(growable: false);
  }

  // ─── Picture sub-resources (Phase 102 — API-04) ─────────────────────────

  Future<List<PictureOut>> fetchPictures(
    String txId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.transactionPictures(txId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(PictureOut.fromJson)
        .toList(growable: false);
  }

  Future<PictureOut> uploadPicture(
    String txId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    final multipartFile = filename == null
        ? await MultipartFile.fromFile(filePath)
        : await MultipartFile.fromFile(filePath, filename: filename);
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.transactionPictures(txId),
        data: FormData.fromMap({'file': multipartFile}),
        cancelToken: cancelToken,
      ),
    );
    return PictureOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePicture(
    String txId,
    String pictureId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.transactionPicture(txId, pictureId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Receipt recognition (Phase 107 — API-10) ──────────────────────────

  /// Multipart POST to `/receipts/recognize`. Field name is `receipt` per
  /// openapi.yaml. Returns advisory [ReceiptResult] fields for prefill.
  Future<ReceiptResult> recognizeReceipt(
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    final multipartFile = filename == null
        ? await MultipartFile.fromFile(filePath)
        : await MultipartFile.fromFile(filePath, filename: filename);
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.receiptsRecognize,
        data: FormData.fromMap({'receipt': multipartFile}),
        cancelToken: cancelToken,
      ),
    );
    return ReceiptResult.fromJson(response.data ?? const {});
  }

  // ─── Tag Groups (Phase 103 — API-05) ──────────────────────────────────────

  Future<List<TagGroupOut>> fetchTagGroups({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.tagGroups,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagGroupOut.fromJson)
        .toList(growable: false);
  }

  Future<TagGroupOut> createTagGroup(
    TagGroupCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.tagGroups,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagGroupOut.fromJson(response.data ?? const {});
  }

  Future<TagGroupOut> updateTagGroup(
    String id,
    TagGroupUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.tagGroup(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagGroupOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTagGroup(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.tagGroup(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> reorderTagGroups(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        ExpensesApiPaths.tagGroupsReorder,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Tags (Phase 103 — API-06) ────────────────────────────────────────────

  Future<List<TagOut>> fetchTags({
    String? tagGroupId,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.tags,
        queryParameters: tagGroupId == null
            ? null
            : <String, dynamic>{'tagGroupId': tagGroupId},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagOut.fromJson)
        .toList(growable: false);
  }

  Future<TagOut> createTag(
    TagCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.tags,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> updateTag(
    String id,
    TagUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.tag(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () =>
          _dio.delete<void>(ExpensesApiPaths.tag(id), cancelToken: cancelToken),
    );
  }

  Future<void> reorderTags(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        ExpensesApiPaths.tagsReorder,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Templates (Phase 104 — API-07) ───────────────────────────────────────

  Future<List<TemplateOut>> fetchTemplates({
    String? templateType,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.templates,
        queryParameters: templateType == null
            ? null
            : <String, dynamic>{'templateType': templateType},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TemplateOut.fromJson)
        .toList(growable: false);
  }

  Future<TemplateOut> createTemplate(
    TemplateCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.templates,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TemplateOut.fromJson(response.data ?? const {});
  }

  Future<List<TemplateOut>> matchTemplates({
    required String keyword,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.templatesMatch,
        queryParameters: <String, dynamic>{'keyword': keyword},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TemplateOut.fromJson)
        .toList(growable: false);
  }

  Future<TemplateOut> fetchTemplate(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.template(id),
        cancelToken: cancelToken,
      ),
    );
    return TemplateOut.fromJson(response.data ?? const {});
  }

  Future<TemplateOut> updateTemplate(
    String id,
    TemplateUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final data = request.toJson()
      ..removeWhere(
        (key, value) =>
            (key == 'relatedAccountId' || key == 'relatedAccountAmount') &&
            value == null,
      );
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.template(id),
        data: data,
        cancelToken: cancelToken,
      ),
    );
    return TemplateOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.template(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> assignTemplateTags(
    String id,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) => setTemplateTags(id, request, cancelToken: cancelToken);

  Future<void> setTemplateTags(
    String id,
    AssignTagsRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        ExpensesApiPaths.templateTags(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Budgets (basic CRUD; progress added in Phase 110) ────────────────────

  Future<List<BudgetOut>> fetchBudgets({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.budgets,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(BudgetOut.fromJson)
        .toList(growable: false);
  }

  Future<BudgetOut> fetchBudget(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.budget(id),
        cancelToken: cancelToken,
      ),
    );
    return BudgetOut.fromJson(response.data ?? const {});
  }

  Future<BudgetOut> createBudget(
    BudgetCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.budgets,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BudgetOut.fromJson(response.data ?? const {});
  }

  Future<BudgetOut> updateBudget(
    String id,
    BudgetUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      // Backend route is PUT /budgets/{id} (routes_expenses.go).
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.budget(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BudgetOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteBudget(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.budget(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Phase 110 — API-13: progress (spent / limit / percent) for a budget.
  Future<BudgetProgressOut> fetchBudgetProgress(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.budgetProgress(id),
        cancelToken: cancelToken,
      ),
    );
    return BudgetProgressOut.fromJson(response.data ?? const {});
  }

  // ─── Categories: reset + reorder (Phase 110, API-02) ──────────────────────

  /// POST /categories/reset-defaults — returns the freshly seeded category list.
  Future<List<CategoryOut>> resetCategoryDefaults({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        ExpensesApiPaths.categoriesResetDefaults,
        data: const <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    // The Go handler answers 204 No Content; re-read the seeded list then.
    if (data is! List || data.isEmpty) {
      return fetchCategories(cancelToken: cancelToken);
    }
    return data
        .whereType<Map<String, dynamic>>()
        .map(CategoryOut.fromJson)
        .toList(growable: false);
  }

  /// PUT /categories/reorder with ReorderRequest payload.
  Future<void> reorderCategories(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        ExpensesApiPaths.categoriesReorder,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Exchange Rates (Phase 105, API-08) ───────────────────────────────────

  Future<List<ExchangeRateOut>> fetchExchangeRates({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.exchangeRates,
        options: const CacheOptions(
          store: null,
          policy: CachePolicy.noCache,
        ).toOptions(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ExchangeRateOut.fromJson)
        .toList(growable: false);
  }

  Future<List<RateFetchResult>> refreshExchangeRates({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<List<dynamic>>(
        ExpensesApiPaths.exchangeRatesRefresh,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RateFetchResult.fromJson)
        .toList(growable: false);
  }

  Future<List<RateHistoryOut>> fetchExchangeRateHistory(
    ExchangeRateHistoryQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.exchangeRatesHistory,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RateHistoryOut.fromJson)
        .toList(growable: false);
  }

  Future<ExchangeRateOut> setCustomExchangeRate(
    String from,
    String to,
    SetExchangeRateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.exchangeRate(from, to),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ExchangeRateOut.fromJson(response.data ?? const {});
  }

  // ─── Import (Phase 106, API-09) ─────────────────────────────────────────────

  /// Multipart POST to `/import/preview`. Returns the parsed preview.
  /// [format] is the importer registry key (e.g. `csv-default`).
  /// [columnMapping] (optional) is a JSON-string of header→index for CSV.
  /// [delimiter] (optional) is a single rune (CSV only, default auto-detect).
  Future<ImportPreviewResponse> importPreview({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    CancelToken? cancelToken,
  }) async {
    final multipartFile = filename == null
        ? await MultipartFile.fromFile(filePath)
        : await MultipartFile.fromFile(filePath, filename: filename);
    final formMap = <String, dynamic>{
      'format': format,
      'file': multipartFile,
      'account_id': accountId,
    };
    if (columnMapping != null && columnMapping.isNotEmpty) {
      formMap['column_mapping'] = columnMapping;
    }
    if (delimiter != null && delimiter.isNotEmpty) {
      formMap['delimiter'] = delimiter;
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.importPreview,
        data: FormData.fromMap(formMap),
        cancelToken: cancelToken,
      ),
    );
    return ImportPreviewResponse.fromJson(response.data ?? const {});
  }

  Future<List<ImportBatchOut>> fetchImportBatches({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.importBatches,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ImportBatchOut.fromJson)
        .toList(growable: false);
  }

  Future<DeletedCount> rollbackImportBatch(
    String batchId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        ExpensesApiPaths.importBatch(batchId),
        cancelToken: cancelToken,
      ),
    );
    return DeletedCount.fromJson(response.data ?? const {});
  }

  Future<List<ImportRuleOut>> fetchImportRules({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.importRules,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ImportRuleOut.fromJson)
        .toList(growable: false);
  }

  Future<ImportRuleCreated> createImportRule(
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.importRules,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ImportRuleCreated.fromJson(response.data ?? const {});
  }

  Future<ImportRuleCreated> updateImportRule(
    String id,
    ImportRuleCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.importRule(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ImportRuleCreated.fromJson(response.data ?? const {});
  }

  Future<void> deleteImportRule(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.importRule(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET `/import/template` (text/csv). Returns the raw CSV body so the UI
  /// can either show it inline or hand it to `share_plus`.
  Future<String> fetchImportTemplate({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<String>(
        ExpensesApiPaths.importTemplate,
        options: Options(responseType: ResponseType.plain),
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? '';
  }

  // ─── Statistics (Phase 108, API-11) ────────────────────────────────────────

  Future<List<CategoryStatRow>> fetchStatsCategories(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsCategories,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(CategoryStatRow.fromJson)
        .toList(growable: false);
  }

  Future<List<MonthlyTrendRow>> fetchStatsMonthly(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsMonthly,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MonthlyTrendRow.fromJson)
        .toList(growable: false);
  }

  Future<List<AssetTrendPoint>> fetchStatsAssetTrends(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsAssetTrends,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AssetTrendPoint.fromJson)
        .toList(growable: false);
  }

  Future<List<SankeyFlowRow>> fetchStatsSankey(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsSankey,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SankeyFlowRow.fromJson)
        .toList(growable: false);
  }

  Future<List<HeatmapDayRow>> fetchStatsHeatmap(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsHeatmap,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(HeatmapDayRow.fromJson)
        .toList(growable: false);
  }

  Future<List<AmountsQueryRow>> fetchStatsAmounts(
    StatsQuery query, {
    AmountsGroupBy groupBy = AmountsGroupBy.category,
    CancelToken? cancelToken,
  }) async {
    final params = <String, dynamic>{
      ...query.toQueryParameters(),
      'groupBy': groupBy.wireValue,
    };
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.statsAmounts,
        queryParameters: params,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AmountsQueryRow.fromJson)
        .toList(growable: false);
  }

  // ─── Explorers (Phase 109, API-12) ────────────────────────────────────────

  Future<List<ExplorerOut>> fetchExplorers({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.explorers,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ExplorerOut.fromJson)
        .toList(growable: false);
  }

  Future<ExplorerOut> createExplorer(
    ExplorerCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.explorers,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ExplorerOut.fromJson(response.data ?? const {});
  }

  Future<ExplorerOut> fetchExplorer(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.explorer(id),
        cancelToken: cancelToken,
      ),
    );
    return ExplorerOut.fromJson(response.data ?? const {});
  }

  Future<ExplorerOut> updateExplorer(
    String id,
    ExplorerUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.explorer(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ExplorerOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteExplorer(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.explorer(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET `/analysis-configs/{id}/results` — `AmountsQueryRow[]` (OpenAPI
  /// `getExplorerResults`; backend `GetExplorerResults`).
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.explorerResults(id),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AmountsQueryRow.fromJson)
        .toList(growable: false);
  }

  // ─── Format Preferences (Phase 111, API-14) ────────────────────────────────

  Future<FormatPreferences> fetchFormatPreferences({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.formatPreferences,
        cancelToken: cancelToken,
      ),
    );
    return FormatPreferences.fromJson(response.data ?? const {});
  }

  Future<FormatPreferences> setFormatPreferences(
    FormatPreferences request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.formatPreferences,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FormatPreferences.fromJson(response.data ?? const {});
  }

  // ─── MCP JSON-RPC 2.0 (Phase 111, API-15) ──────────────────────────────────

  /// Posts a JSON-RPC 2.0 envelope to `/mcp`. Returns the parsed response.
  Future<JsonRpcResponse> callMcp(
    JsonRpcRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.mcp,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return JsonRpcResponse.fromJson(response.data ?? const {});
  }

  // ─── Map tile proxy (Phase 111, API-16) ────────────────────────────────────

  /// Fetches a raw tile image (PNG / JPEG) for the given provider + z/x/y.
  /// The returned bytes are the response body verbatim — pass them straight
  /// to `Image.memory` or write them to a temp file.
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        ExpensesApiPaths.mapTile(provider, z, x, y),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? const <int>[];
  }

  // ─── Helpers ───────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw ApiErrorMapper.map(e);
    }
  }

  // ─── v2.3 — Phase 22 (async imports), Phase 23 (clustering), Phase 24 (envelopes) ──
  //
  // Phase 0 (TDD RED baseline). Implementations land in Phases 1-4. Each
  // method here will replace its `throw UnimplementedError` with a typed Dio
  // call against the matching `ExpensesApiPaths.*` constant.

  // Phase 22 ────────────────────────────────────────────────────────────────

  /// Multipart POST to `/import`. Returns `202 Accepted` with `{job_id}`.
  /// The wizard polls `/import/jobs/{id}` for status (Phase 22 — v2.3).
  Future<ImportJobEnqueueOut> enqueueImport({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    String? notes,
    CancelToken? cancelToken,
  }) async {
    final multipartFile = filename == null
        ? await MultipartFile.fromFile(filePath)
        : await MultipartFile.fromFile(filePath, filename: filename);
    final formMap = <String, dynamic>{
      'format': format,
      'file': multipartFile,
      'account_id': accountId,
    };
    if (columnMapping != null && columnMapping.isNotEmpty) {
      formMap['column_mapping'] = columnMapping;
    }
    if (delimiter != null && delimiter.isNotEmpty) {
      formMap['delimiter'] = delimiter;
    }
    if (notes != null && notes.isNotEmpty) {
      formMap['notes'] = notes;
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.importEnqueue,
        data: FormData.fromMap(formMap),
        options: Options(
          validateStatus: (status) =>
              status != null && (status >= 200 && status < 300),
        ),
        cancelToken: cancelToken,
      ),
    );
    return ImportJobEnqueueOut.fromJson(response.data ?? const {});
  }

  /// GET `/import/jobs/{id}` — poll target for the import wizard.
  Future<ImportJobOut> fetchImportJob(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.importJob(id),
        cancelToken: cancelToken,
      ),
    );
    return ImportJobOut.fromJson(response.data ?? const {});
  }

  /// POST `/import/jobs/{id}/retry` — reset a failed job to `pending`.
  Future<ImportJobOut> retryImportJob(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.importJobRetry(id),
        cancelToken: cancelToken,
      ),
    );
    return ImportJobOut.fromJson(response.data ?? const {});
  }

  // Phase 23 ────────────────────────────────────────────────────────────────

  /// GET `/clusters?status=…`. Default filter is `pending`.
  Future<List<MerchantClusterOut>> fetchClusters({
    String? status,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{};
    if (status != null && status.isNotEmpty) {
      query['status'] = status;
    }
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.clusters,
        queryParameters: query.isEmpty ? null : query,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MerchantClusterOut.fromJson)
        .toList(growable: false);
  }

  /// POST `/clusters/{id}/accept` — promote a pending cluster to a rule.
  Future<MerchantClusterOut> acceptCluster(
    String id,
    ClusterAcceptRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.clusterAccept(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MerchantClusterOut.fromJson(response.data ?? const {});
  }

  /// POST `/clusters/{id}/reject` — flip a pending cluster to rejected.
  Future<MerchantClusterOut> rejectCluster(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.clusterReject(id),
        cancelToken: cancelToken,
      ),
    );
    return MerchantClusterOut.fromJson(response.data ?? const {});
  }

  /// GET `/clusters/rules?active=true|false`.
  Future<List<NormalizationRuleOut>> fetchNormalizationRules({
    bool? active,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{};
    if (active != null) {
      query['active'] = active ? 'true' : 'false';
    }
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.clusterRules,
        queryParameters: query.isEmpty ? null : query,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(NormalizationRuleOut.fromJson)
        .toList(growable: false);
  }

  // Phase 24 ────────────────────────────────────────────────────────────────

  /// GET `/envelopes?status=…`. Default hides archived.
  Future<List<EnvelopeOutV2>> fetchEnvelopes({
    String? status,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{};
    if (status != null && status.isNotEmpty) {
      query['status'] = status;
    }
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.envelopes,
        queryParameters: query.isEmpty ? null : query,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(EnvelopeOutV2.fromJson)
        .toList(growable: false);
  }

  /// POST `/envelopes` — atomically creates envelope + first funding schedule.
  Future<EnvelopeOutV2> createEnvelope(
    EnvelopeCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.envelopes,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return EnvelopeOutV2.fromJson(response.data ?? const {});
  }

  /// GET `/envelopes/{id}` — `404` for archived envelopes.
  Future<EnvelopeOutV2> fetchEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.envelope(id),
        cancelToken: cancelToken,
      ),
    );
    return EnvelopeOutV2.fromJson(response.data ?? const {});
  }

  /// PATCH `/envelopes/{id}` — `null`/missing fields mean "do not touch".
  Future<EnvelopeOutV2> updateEnvelope(
    String id,
    EnvelopeUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.envelope(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return EnvelopeOutV2.fromJson(response.data ?? const {});
  }

  /// DELETE `/envelopes/{id}` — soft archive; idempotent (always 200).
  /// Returns the archived row (never 404) — see v2.3 §4.5.
  Future<EnvelopeOutV2> archiveEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        ExpensesApiPaths.envelope(id),
        cancelToken: cancelToken,
      ),
    );
    return EnvelopeOutV2.fromJson(response.data ?? const {});
  }

  /// GET `/envelopes/{id}/forecast` — projection at dueDate with status badge.
  Future<EnvelopeForecastOutV2> fetchEnvelopeForecast(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.envelopeForecast(id),
        cancelToken: cancelToken,
      ),
    );
    return EnvelopeForecastOutV2.fromJson(response.data ?? const {});
  }

  /// GET `/envelopes/{id}/funding-events` — desc-sorted by occurredAt.
  Future<List<FundingEventOutV2>> fetchFundingEvents(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.envelopeFundingEvents(id),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FundingEventOutV2.fromJson)
        .toList(growable: false);
  }
}
