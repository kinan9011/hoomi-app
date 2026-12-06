import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/device_time_zone.dart';
import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/notifications_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/notification_models.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>((
  ref,
) {
  return NotificationsRepository(ref.watch(dioProvider));
});

/// The quiet-hours zone (SN16) for this device: its IANA name
/// ([DeviceTimeZone]) when known. Otherwise a whole-hour UTC [offset] maps to
/// `Etc/GMT∓N` (IANA inverts the sign), which does not follow DST; null for
/// other offsets.
String? deviceQuietHoursTimeZone(Duration offset) {
  final device = DeviceTimeZone.name;
  if (device != null) return device;
  if (offset.inMinutes % 60 != 0) return null;
  final hours = offset.inHours;
  if (hours == 0) return 'Etc/UTC';
  return 'Etc/GMT${hours > 0 ? '-' : '+'}${hours.abs()}';
}

class NotificationsRepository {
  const NotificationsRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of notifications.
  /// [read] `false` asks the server for unread notifications only (SN12).
  Future<PaginatedNotifications> fetchNotifications({
    required int page,
    required int pageSize,
    bool? read,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        NotificationsApiPaths.notifications,
        // The backend reads `limit` (UserNotificationQuery); `pageSize` was
        // ignored, so it silently used its default of 50.
        queryParameters: {'page': page, 'limit': pageSize, 'read': ?read},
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
      (data as Map<String, dynamic>?) ?? const {},
    );
  }

  /// Fetches the count of unread notifications.
  Future<int> fetchUnreadCount({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        NotificationsApiPaths.unreadCount,
        cancelToken: cancelToken,
      ),
    );
    return (response.data?['count'] as num?)?.toInt() ?? 0;
  }

  /// Deletes a single notification by [id].
  Future<void> deleteNotification(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        NotificationsApiPaths.notification(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// `POST /notifications/{id}/read` (SN12).
  Future<void> markRead(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        NotificationsApiPaths.markRead(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Marks all notifications as read.
  Future<void> markAllRead({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        NotificationsApiPaths.markAllRead,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches the list of per-topic notification preferences.
  /// GET /api/v1/notifications/preferences → JSON array of NotificationPreference.
  Future<List<NotificationPreference>> fetchPreferencesList({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        NotificationsApiPaths.preferences,
        cancelToken: cancelToken,
      ),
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
  Future<void> updatePreferencesList(
    List<NotificationPreference> prefs, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        NotificationsApiPaths.preferences,
        data: {
          'preferences': prefs
              .map(
                (p) => {
                  'eventTopic': p.eventTopic,
                  'enabled': p.enabled,
                  'externalEnabled': p.externalEnabled,
                  'inAppEnabled': p.inAppEnabled,
                },
              )
              .toList(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches the list of per-notifier notification triggers.
  /// GET /api/v1/notifications/triggers → JSON array of NotificationTrigger.
  Future<List<NotificationTrigger>> fetchTriggers({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        NotificationsApiPaths.triggers,
        cancelToken: cancelToken,
      ),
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
  Future<void> updateTriggers(
    List<NotificationTrigger> triggers, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        NotificationsApiPaths.triggers,
        data: {
          'triggers': triggers
              .map(
                (t) => {
                  'eventTopic': t.eventTopic,
                  'notifierId': t.notifierId,
                  'enabled': t.enabled,
                },
              )
              .toList(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET /api/v1/notifications/log/export → text/csv bytes.
  Future<Uint8List> exportLog({
    String? topic,
    String? status,
    int? limit,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        NotificationsApiPaths.logExport,
        queryParameters: {'topic': ?topic, 'status': ?status, 'limit': ?limit},
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(response.data!);
  }

  /// POST /api/v1/notifications/log/retry → returns the number of
  /// notifications the server re-queued for delivery.
  Future<int> retryFailedNotifications() async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(NotificationsApiPaths.logRetry),
    );
    return (response.data?['retried'] as int?) ?? 0;
  }

  /// GET /api/v1/users/self/notification-channels.
  Future<NotificationChannelSettings> fetchChannelSettings() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        NotificationsApiPaths.notificationChannels,
      ),
    );
    return _channelSettingsFromJson(response.data);
  }

  /// PUT /api/v1/users/self/notification-channels.
  ///
  /// A `null` quiet-hours time clears it (SN15). [NotificationChannelSettings.timeZone]
  /// is set to the device's IANA zone when known; without it, an `Etc/`
  /// offset zone is refreshed from the device and a real IANA zone set
  /// elsewhere is kept (see [deviceQuietHoursTimeZone]). [now] is for tests.
  Future<NotificationChannelSettings> updateChannelSettings(
    NotificationChannelSettings settings, {
    DateTime? now,
  }) async {
    final stored = settings.timeZone;
    final timeZone =
        (DeviceTimeZone.name != null ||
            stored == null ||
            stored.startsWith('Etc/'))
        ? deviceQuietHoursTimeZone((now ?? DateTime.now()).timeZoneOffset) ??
              stored
        : stored;
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        NotificationsApiPaths.notificationChannels,
        data: {...settings.toJson(), 'timeZone': timeZone},
      ),
    );
    return _channelSettingsFromJson(response.data);
  }

  static NotificationChannelSettings _channelSettingsFromJson(
    Map<String, dynamic>? json,
  ) {
    final settings = NotificationChannelSettings.fromJson(json ?? const {});
    String? orNull(String? v) => (v == null || v.isEmpty) ? null : v;
    return settings.copyWith(
      quietHoursStart: orNull(settings.quietHoursStart),
      quietHoursEnd: orNull(settings.quietHoursEnd),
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
