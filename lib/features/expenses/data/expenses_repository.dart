import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/expenses_api_paths.dart';
import '../models/expenses_models.dart';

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

  Future<AccountOut> fetchAccount(
    String id, {
    CancelToken? cancelToken,
  }) async {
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
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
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

  Future<CategoryOut> fetchCategory(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.category(id),
        cancelToken: cancelToken,
      ),
    );
    return CategoryOut.fromJson(response.data ?? const {});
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
      () => _dio.patch<Map<String, dynamic>>(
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

  Future<List<TransactionOut>> fetchTransactions({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.transactions,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TransactionOut.fromJson)
        .toList(growable: false);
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

  Future<TransactionOut> updateTransaction(
    String id,
    TransactionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.transaction(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTransaction(
    String id, {
    CancelToken? cancelToken,
  }) async {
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
      () => _dio.delete<void>(
        ExpensesApiPaths.tag(id),
        cancelToken: cancelToken,
      ),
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
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ExpensesApiPaths.template(id),
        data: request.toJson(),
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

  Future<BudgetOut> fetchBudget(
    String id, {
    CancelToken? cancelToken,
  }) async {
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
      () => _dio.patch<Map<String, dynamic>>(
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

  // ─── Exchange Rates (Phase 105, API-08) ───────────────────────────────────

  Future<List<ExchangeRateOut>> fetchExchangeRates({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.exchangeRates,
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

  // ─── Helpers ───────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw ApiErrorMapper.map(e);
    }
  }
}