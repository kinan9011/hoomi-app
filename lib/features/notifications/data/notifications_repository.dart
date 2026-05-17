import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/notification_models.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => throw UnimplementedError(),
);

class NotificationsRepository {
  const NotificationsRepository(this._dio);

  final dynamic _dio;

  Future<PaginatedNotifications> fetchNotifications({
    required int page,
    required int pageSize,
  }) => throw UnimplementedError();

  Future<int> fetchUnreadCount() => throw UnimplementedError();

  Future<void> deleteNotification(String id) => throw UnimplementedError();

  Future<void> markAllRead() => throw UnimplementedError();

  Future<NotificationPreferences> fetchNotificationPreferences() =>
      throw UnimplementedError();

  Future<void> updateNotificationPreferences(
    NotificationPreferences prefs,
  ) => throw UnimplementedError();
}
