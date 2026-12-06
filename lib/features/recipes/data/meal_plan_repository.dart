import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/recipe_models.dart';
import 'recipes_repository.dart';

final mealPlanRepositoryProvider = Provider<MealPlanRepository>((ref) {
  return MealPlanRepository(ref.watch(dioProvider));
});

class MealPlanRepository {
  const MealPlanRepository(this._dio);

  final Dio _dio;

  // ─── Meal Plans CRUD ──────────────────────────────────────────────────────────
  //
  // Contract: `GET /meal-plans?from&to` (inclusive, at most
  // [maxRangeDays] days), `POST`, `PUT /meal-plans/{id}` (full replace of
  // date, slot, notes and servings) and `DELETE /meal-plans/{id}`. The server
  // rejects a date that is not `YYYY-MM-DD` with 400; dates are zero-padded
  // here so "2026-1-5" from a caller still works.

  /// Longest `from`..`to` range the server accepts, both days included.
  static const int maxRangeDays = 366;

  /// Normalises [value] to `YYYY-MM-DD`, or throws [ValidationException].
  static String normalizeDate(String value) {
    final trimmed = value.trim();
    final match = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})').firstMatch(trimmed);
    if (match != null) {
      final y = int.parse(match.group(1)!);
      final m = int.parse(match.group(2)!);
      final d = int.parse(match.group(3)!);
      final date = DateTime.utc(y, m, d);
      if (date.year == y && date.month == m && date.day == d) {
        return '${y.toString().padLeft(4, '0')}-'
            '${m.toString().padLeft(2, '0')}-'
            '${d.toString().padLeft(2, '0')}';
      }
    }
    throw ValidationException(
      message: 'Invalid date "$value", expected YYYY-MM-DD',
      fieldErrors: const {
        'plannedDate': ['format'],
      },
    );
  }

  Future<List<MealPlanOut>> fetchMealPlans(
    MealPlanQuery query, {
    CancelToken? cancelToken,
  }) async {
    final params = MealPlanQuery(
      from: normalizeDate(query.from),
      to: normalizeDate(query.to),
    ).toQueryParameters();
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.mealPlans,
        queryParameters: params,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MealPlanOut.fromJson)
        .map(_withAbsoluteCover)
        .toList(growable: false);
  }

  Future<MealPlanOut> createMealPlan(
    MealPlanCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.mealPlans,
        data: request
            .copyWith(
              plannedDate: normalizeDate(request.plannedDate),
              notes: _notesOrNull(request.notes),
              servings: _servingsOrNull(request.servings),
            )
            .toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _withAbsoluteCover(MealPlanOut.fromJson(response.data ?? const {}));
  }

  /// Edits or moves an entry in place (same id). Notes and servings are
  /// replaced, so callers pass the entry's current values to keep them.
  Future<MealPlanOut> updateMealPlan(
    String id,
    MealPlanUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.mealPlan(id),
        data: request
            .copyWith(
              plannedDate: normalizeDate(request.plannedDate),
              notes: _notesOrNull(request.notes),
              servings: _servingsOrNull(request.servings),
            )
            .toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _withAbsoluteCover(MealPlanOut.fromJson(response.data ?? const {}));
  }

  static String? _notesOrNull(String? notes) {
    final trimmed = notes?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  /// The server rejects servings < 1; anything else means "recipe default".
  static int? _servingsOrNull(int? servings) =>
      servings != null && servings > 0 ? servings : null;

  Future<void> deleteMealPlan(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.mealPlan(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// The backend's `coverUrl` is server-relative; see
  /// [RecipesRepository.absoluteMediaUrl].
  MealPlanOut _withAbsoluteCover(MealPlanOut plan) {
    final cover = plan.coverUrl;
    if (cover == null || cover.trim().isEmpty) return plan;
    return plan.copyWith(
      coverUrl: RecipesRepository(_dio).absoluteMediaUrl(cover),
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
        '[MealPlanRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
