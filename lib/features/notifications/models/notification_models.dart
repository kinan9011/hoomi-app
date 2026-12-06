// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

/// A single notification returned by GET /api/v1/notifications.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    // Backend UserNotificationOut uses `body` / `read`.
    @JsonKey(name: 'body') @Default('') String message,
    @JsonKey(name: 'read') @Default(false) bool isRead,
    required DateTime createdAt,
    @Default(<String, dynamic>{}) Map<String, dynamic> payload,
    @JsonKey(name: 'eventTopic') String? type,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

/// Paginated list of notifications returned by GET /api/v1/notifications.
@freezed
abstract class PaginatedNotifications with _$PaginatedNotifications {
  const factory PaginatedNotifications({
    required List<AppNotification> items,
    required int total,
    @Default(1) int page,
    @Default(20) int pageSize,
  }) = _PaginatedNotifications;

  factory PaginatedNotifications.fromJson(Map<String, dynamic> json) =>
      _$PaginatedNotificationsFromJson(json);
}

/// Per-topic notification preference returned by GET /api/v1/notifications/preferences (D-16).
@freezed
abstract class NotificationPreference with _$NotificationPreference {
  const factory NotificationPreference({
    String? id,
    required String eventTopic,
    @Default(true) bool enabled,
    @Default(true) bool externalEnabled,
    @Default(true) bool inAppEnabled,
  }) = _NotificationPreference;

  factory NotificationPreference.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferenceFromJson(json);
}

/// Per-notifier trigger returned by GET /api/v1/notifications/triggers (D-16).
@freezed
abstract class NotificationTrigger with _$NotificationTrigger {
  const factory NotificationTrigger({
    String? id,
    required String eventTopic,
    required String notifierId,
    @Default(false) bool enabled,
  }) = _NotificationTrigger;

  factory NotificationTrigger.fromJson(Map<String, dynamic> json) =>
      _$NotificationTriggerFromJson(json);
}

/// User-level notification channel settings returned by
/// GET /api/v1/users/self/notification-channels (Phase 118).
@freezed
abstract class NotificationChannelSettings with _$NotificationChannelSettings {
  const factory NotificationChannelSettings({
    @Default(true) bool pushEnabled,
    @Default(false) bool emailDigestEnabled,
    String? quietHoursStart, // HH:MM format, nullable
    String? quietHoursEnd, // HH:MM format, nullable
    /// IANA zone quiet hours are evaluated in (SN16); null means UTC.
    String? timeZone,
  }) = _NotificationChannelSettings;

  factory NotificationChannelSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationChannelSettingsFromJson(json);
}
