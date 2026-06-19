import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/subscription_tracker_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';

final subscriptionTrackerRepositoryProvider =
    Provider<SubscriptionTrackerRepository>((ref) {
      return SubscriptionTrackerRepository(ref.watch(dioProvider));
    });

class SubscriptionTrackerRepository {
  const SubscriptionTrackerRepository(this._dio);

  final Dio _dio;

  // ─── Subscriptions (Collection) ──────────────────────────────────────────────

  Future<List<TrackedSubscriptionOut>> fetchSubscriptions({
    String? category,
    bool? active,
  CancelToken? cancelToken,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (category != null) queryParameters['category'] = category;
    if (active != null) queryParameters['active'] = active;

    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.subscriptions,
        queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TrackedSubscriptionOut.fromJson)
        .toList(growable: false);
  }

  Future<TrackedSubscriptionOut> createSubscription(
    TrackedSubscriptionCreate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscriptions,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  // ─── Subscription (Single) ───────────────────────────────────────────────────

  Future<TrackedSubscriptionOut> fetchSubscription(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscription(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> updateSubscription(
    String id,
    TrackedSubscriptionUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscription(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSubscription(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(SubscriptionTrackerApiPaths.subscription(id), cancelToken: cancelToken)
    );
  }

  // ─── Lifecycle Actions ───────────────────────────────────────────────────────

  Future<TrackedSubscriptionOut> cancelSubscription(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.cancel(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> reactivateSubscription(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.reactivate(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> pauseSubscription(
    String id, {
    DateTime? pauseUntil,
  CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.pause(id),
        data: pauseUntil != null
            ? TrackedSubscriptionPauseInput(pauseUntil: pauseUntil).toJson()
            : null,
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> resumeSubscription(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.resume(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  // ─── Read-Only Aggregates ────────────────────────────────────────────────────

  Future<List<String>> fetchCategories({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(SubscriptionTrackerApiPaths.categories, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data.whereType<String>().toList(growable: false);
  }

  Future<SubscriptionTrackerStats> fetchStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(SubscriptionTrackerApiPaths.stats, cancelToken: cancelToken)
    );
    return SubscriptionTrackerStats.fromJson(response.data ?? const {});
  }

  Future<List<TrackedSubscriptionOut>> fetchUpcoming({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(SubscriptionTrackerApiPaths.upcoming, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TrackedSubscriptionOut.fromJson)
        .toList(growable: false);
  }

  Future<List<MonthlySpend>> fetchMonthlyHistory({CancelToken? cancelToken}) async {
    final response = await _guard(
      () =>
          _dio.get<List<dynamic>>(SubscriptionTrackerApiPaths.monthlyHistory, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MonthlySpend.fromJson)
        .toList(growable: false);
  }

  // ─── Guard ──────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[SubscriptionTrackerRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
