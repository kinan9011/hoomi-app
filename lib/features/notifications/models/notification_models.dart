// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

/// A single notification returned by GET /api/v1/notifications.
@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String message,
    required bool isRead,
    required DateTime createdAt,
    String? actionUrl,
    String? type,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

/// Notification preferences returned by GET /api/v1/notifications/preferences.
@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool emailEnabled,
    @Default(true) bool pushEnabled,
    @Default(true) bool inAppEnabled,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}

/// Paginated list of notifications returned by GET /api/v1/notifications.
@freezed
class PaginatedNotifications with _$PaginatedNotifications {
  const factory PaginatedNotifications({
    required List<AppNotification> items,
    required int total,
    @Default(1) int page,
    @Default(20) int pageSize,
  }) = _PaginatedNotifications;

  factory PaginatedNotifications.fromJson(Map<String, dynamic> json) =>
      _$PaginatedNotificationsFromJson(json);
}
