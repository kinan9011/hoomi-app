import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/expenses_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';

final expensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  return ExpensesRepository(ref.watch(dioProvider));
});

class ExpensesRepository {
  const ExpensesRepository(this._dio);

  final Dio _dio;

  // ─── Wallets ──────────────────────────────────────────────────────────────────

  Future<List<WalletOut>> fetchWallets({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.wallets,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(WalletOut.fromJson)
        .toList(growable: false);
  }

  Future<WalletOut> fetchWallet(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.wallet(id),
        cancelToken: cancelToken,
      ),
    );
    return WalletOut.fromJson(response.data ?? const {});
  }

  Future<WalletOut> createWallet(
    WalletCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.wallets,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WalletOut.fromJson(response.data ?? const {});
  }

  Future<WalletOut> updateWallet(
    String id,
    WalletUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.wallet(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WalletOut.fromJson(response.data ?? const {});
  }

  Future<void> archiveWallet(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ExpensesApiPaths.walletArchive(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> unarchiveWallet(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ExpensesApiPaths.walletUnarchive(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> deleteWallet(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.wallet(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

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

  // ─── Transactions ─────────────────────────────────────────────────────────────

  Future<List<TransactionOut>> fetchTransactions(
    String walletId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.walletTransactions(walletId),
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

  Future<void> deleteTransaction(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.transaction(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<TransactionOut> createFxTransfer(
    FxTransferCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.transactionsFxTransfer,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<TransactionOut> uploadAttachment(
    String txId,
    String filePath,
    String fileName, {
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(filePath, filename: fileName),
    });
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.transactionAttachment(txId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return TransactionOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteAttachment(String txId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.transactionAttachment(txId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Budgets ─────────────────────────────────────────────────────────────────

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

  // ─── Recurring Rules ─────────────────────────────────────────────────────────

  Future<List<RecurringRuleOut>> fetchRecurringRules({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.recurringRules,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecurringRuleOut.fromJson)
        .toList(growable: false);
  }

  Future<RecurringRuleOut> fetchRecurringRule(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.recurringRule(id),
        cancelToken: cancelToken,
      ),
    );
    return RecurringRuleOut.fromJson(response.data ?? const {});
  }

  Future<RecurringRuleOut> createRecurringRule(
    RecurringRuleCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.recurringRules,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecurringRuleOut.fromJson(response.data ?? const {});
  }

  Future<RecurringRuleOut> updateRecurringRule(
    String id,
    RecurringRuleUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.recurringRule(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecurringRuleOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteRecurringRule(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.recurringRule(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<RecurringRuleOut> pauseRecurringRule(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.recurringRulePause(id),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return RecurringRuleOut.fromJson(response.data ?? const {});
  }

  // ─── Debts ───────────────────────────────────────────────────────────────────

  Future<List<DebtOut>> fetchDebts({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.debts,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(DebtOut.fromJson)
        .toList(growable: false);
  }

  Future<DebtOut> fetchDebt(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.debt(id),
        cancelToken: cancelToken,
      ),
    );
    return DebtOut.fromJson(response.data ?? const {});
  }

  Future<DebtOut> createDebt(
    DebtCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.debts,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return DebtOut.fromJson(response.data ?? const {});
  }

  Future<DebtOut> updateDebt(
    String id,
    DebtUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.debt(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return DebtOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteDebt(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.debt(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<DebtOut> settleDebt(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.debtSettle(id),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return DebtOut.fromJson(response.data ?? const {});
  }

  // ─── Finance Events ───────────────────────────────────────────────────────────

  Future<List<FinanceEventOut>> fetchEvents({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.events,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FinanceEventOut.fromJson)
        .toList(growable: false);
  }

  Future<FinanceEventOut> fetchEvent(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ExpensesApiPaths.event(id),
        cancelToken: cancelToken,
      ),
    );
    return FinanceEventOut.fromJson(response.data ?? const {});
  }

  Future<FinanceEventOut> createEvent(
    FinanceEventCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ExpensesApiPaths.events,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FinanceEventOut.fromJson(response.data ?? const {});
  }

  Future<FinanceEventOut> updateEvent(
    String id,
    FinanceEventUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ExpensesApiPaths.event(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FinanceEventOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteEvent(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.event(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<List<TransactionOut>> fetchEventTransactions(
    String eventId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ExpensesApiPaths.eventTransactions(eventId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TransactionOut.fromJson)
        .toList(growable: false);
  }

  Future<void> linkTransactionToEvent(
    String eventId,
    String txId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        ExpensesApiPaths.eventTransaction(eventId, txId),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> unlinkTransactionFromEvent(
    String eventId,
    String txId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ExpensesApiPaths.eventTransaction(eventId, txId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[ExpensesRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
