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
