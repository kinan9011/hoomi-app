import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/recipe_models.dart';

final mealPlanRepositoryProvider = Provider<MealPlanRepository>((ref) {
  return MealPlanRepository(ref.read(dioProvider));
});

class MealPlanRepository {
  const MealPlanRepository(this._dio);

  final Dio _dio;

  // ─── Meal Plans CRUD ──────────────────────────────────────────────────────────

  Future<List<MealPlanOut>> fetchMealPlans(MealPlanQuery query) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.mealPlans,
        queryParameters: query.toQueryParameters(),
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MealPlanOut.fromJson)
        .toList(growable: false);
  }

  Future<MealPlanOut> createMealPlan(MealPlanCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.mealPlans,
        data: request.toJson(),
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> fetchMealPlan(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.mealPlan(id)),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> updateMealPlan(String id, MealPlanCreate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.mealPlan(id),
        data: request.toJson(),
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteMealPlan(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.mealPlan(id)));
  }

  // ─── Meal Plan Entries CRUD ───────────────────────────────────────────────────

  Future<List<MealPlanOut>> fetchMealPlanEntries(String planId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.mealPlanEntries(planId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MealPlanOut.fromJson)
        .toList(growable: false);
  }

  Future<MealPlanOut> createMealPlanEntry(
    String planId,
    MealPlanCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.mealPlanEntries(planId),
        data: request.toJson(),
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> fetchMealPlanEntry(
    String planId,
    String entryId,
  ) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.mealPlanEntry(planId, entryId),
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<MealPlanOut> updateMealPlanEntry(
    String planId,
    String entryId,
    MealPlanCreate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.mealPlanEntry(planId, entryId),
        data: request.toJson(),
      ),
    );
    return MealPlanOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteMealPlanEntry(String planId, String entryId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.mealPlanEntry(planId, entryId),
      ),
    );
  }

  // ─── Shopping List Generation ─────────────────────────────────────────────────

  Future<Map<String, dynamic>> generateShoppingList(String planId) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.mealPlanToShoppingList(planId),
        data: {},
      ),
    );
    return response.data ?? const {};
  }

  // ─── Nutrition ────────────────────────────────────────────────────────────────

  Future<NutritionInfo> fetchNutrition(String planId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.mealPlanNutrition(planId),
      ),
    );
    return NutritionInfo.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(
        error,
        error.stackTrace,
        '[MealPlanRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
