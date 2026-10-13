/// Canonical path constants for Notification, Preferences, Triggers, Log,
/// and Per-user Notification Channel APIs.
abstract final class NotificationsApiPaths {
  // ── Notification list + actions ─────────────────────────────────────
  static const String notifications = '/api/v1/notifications';
  static const String unreadCount = '/api/v1/notifications/unread-count';
  static const String markAllRead = '/api/v1/notifications/mark-all-read';
  static String notification(String id) => '/api/v1/notifications/$id';
  static String markRead(String id) => '/api/v1/notifications/$id/read';

  // ── Preferences + triggers ──────────────────────────────────────────
  static const String preferences = '/api/v1/notifications/preferences';
  static const String triggers = '/api/v1/notifications/triggers';

  // ── Log ─────────────────────────────────────────────────────────────
  static const String log = '/api/v1/notifications/log';
  static const String logExport = '/api/v1/notifications/log/export';
  static const String logRetry = '/api/v1/notifications/log/retry';
  static const String logTopics = '/api/v1/notifications/topics';

  // ── Notification channels (user-level settings) ─────────────────────
  static const String notificationChannels =
      '/api/v1/users/self/notification-channels';
}
