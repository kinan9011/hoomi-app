import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/notification_models.dart';

final notificationsRepositoryProvider =
    Provider<NotificationsRepository>((ref) {
  return NotificationsRepository(ref.read(dioProvider));
});

class NotificationsRepository {
  const NotificationsRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of notifications.
  Future<PaginatedNotifications> fetchNotifications({
    required int page,
    required int pageSize,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/notifications',
        queryParameters: {'page': page, 'pageSize': pageSize},
      ),
    );
    return PaginatedNotifications.fromJson(response.data ?? const {});
  }

  /// Fetches the count of unread notifications.
  Future<int> fetchUnreadCount() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/notifications/unread-count'),
    );
    return (response.data?['count'] as int?) ?? 0;
  }

  /// Deletes a single notification by [id].
  Future<void> deleteNotification(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/notifications/$id'),
    );
  }

  /// Marks all notifications as read.
  Future<void> markAllRead() async {
    await _guard(
      () => _dio.put<void>('/api/v1/notifications/read-all', data: {}),
    );
  }

  /// Fetches notification preferences for the current user.
  Future<NotificationPreferences> fetchNotificationPreferences() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/notifications/preferences',
      ),
    );
    return NotificationPreferences.fromJson(response.data ?? const {});
  }

  /// Updates notification preferences for the current user.
  Future<void> updateNotificationPreferences(
    NotificationPreferences prefs,
  ) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/notifications/preferences',
        data: prefs.toJson(),
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
