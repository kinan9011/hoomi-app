import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/recipe_models.dart';

final mealPlanRepositoryProvider = Provider<MealPlanRepository>((ref) {
  return MealPlanRepository(ref.watch(dioProvider));
});

class MealPlanRepository {
  const MealPlanRepository(this._dio);

  final Dio _dio;

  // ─── Meal Plans CRUD ──────────────────────────────────────────────────────────

  Future<List<MealPlanOut>> fetchMealPlans(MealPlanQuery query, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.mealPlans,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MealPlanOut.fromJson)
        .toList(growable: false);
  }

  Future<MealPlanOut> createMealPlan(MealPlanCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.mealPlans,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> fetchMealPlan(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.mealPlan(id), cancelToken: cancelToken),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> updateMealPlan(String id, MealPlanCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.mealPlan(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteMealPlan(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.mealPlan(id), cancelToken: cancelToken));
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
        '[MealPlanRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
