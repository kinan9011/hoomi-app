import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/notification_models.dart';

final notificationsRepositoryProvider =
    Provider<NotificationsRepository>((ref) {
  return NotificationsRepository(ref.watch(dioProvider));
});

class NotificationsRepository {
  const NotificationsRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of notifications.
  Future<PaginatedNotifications> fetchNotifications({
    required int page,
    required int pageSize,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        '/api/v1/notifications',
        queryParameters: {'page': page, 'pageSize': pageSize},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    if (data is List) {
      final items = data
          .whereType<Map<String, dynamic>>()
          .map(AppNotification.fromJson)
          .toList();
      return PaginatedNotifications(
        items: items,
        total: items.length,
        page: page,
        pageSize: pageSize,
      );
    }
    return PaginatedNotifications.fromJson(
        (data as Map<String, dynamic>?) ?? const {});
  }

  /// Fetches the count of unread notifications.
  Future<int> fetchUnreadCount({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/notifications/unread-count', cancelToken: cancelToken),
    );
    return (response.data?['count'] as int?) ?? 0;
  }

  /// Deletes a single notification by [id].
  Future<void> deleteNotification(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/notifications/$id', cancelToken: cancelToken),
    );
  }

  /// Marks all notifications as read.
  Future<void> markAllRead({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>('/api/v1/notifications/mark-all-read', data: {}, cancelToken: cancelToken),
    );
  }

  /// Fetches the list of per-topic notification preferences.
  /// GET /api/v1/notifications/preferences → JSON array of NotificationPreference.
  Future<List<NotificationPreference>> fetchPreferencesList({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>('/api/v1/notifications/preferences', cancelToken: cancelToken),
    );
    final data = response.data;
    final items = data is List
        ? data
        : (data is Map<String, dynamic> ? data['items'] as List? : null) ?? [];
    return items
        .map((e) => NotificationPreference.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Updates the list of per-topic notification preferences.
  /// PUT /api/v1/notifications/preferences with body {"preferences": [...]}.
  Future<void> updatePreferencesList(List<NotificationPreference> prefs, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/notifications/preferences',
        data: {
          'preferences': prefs
              .map((p) => {
                    'eventTopic': p.eventTopic,
                    'enabled': p.enabled,
                    'externalEnabled': p.externalEnabled,
                    'inAppEnabled': p.inAppEnabled,
                  })
              .toList(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches the list of per-notifier notification triggers.
  /// GET /api/v1/notifications/triggers → JSON array of NotificationTrigger.
  Future<List<NotificationTrigger>> fetchTriggers({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>('/api/v1/notifications/triggers', cancelToken: cancelToken),
    );
    final data = response.data;
    final items = data is List
        ? data
        : (data is Map<String, dynamic> ? data['items'] as List? : null) ?? [];
    return items
        .map((e) => NotificationTrigger.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Updates the list of per-notifier notification triggers.
  /// PUT /api/v1/notifications/triggers with body {"triggers": [...]}.
  Future<void> updateTriggers(List<NotificationTrigger> triggers, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/notifications/triggers',
        data: {
          'triggers': triggers
              .map((t) => {
                    'eventTopic': t.eventTopic,
                    'notifierId': t.notifierId,
                    'enabled': t.enabled,
                  })
              .toList(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      if (de.type == DioExceptionType.cancel) rethrow;
      printError(de, de.stackTrace, '[NotificationsRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
