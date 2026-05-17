class AppNotification {
  final String id;
  final String title;
  final String message;
  final bool isRead;
  final DateTime createdAt;
  final String? actionUrl;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.isRead,
    required this.createdAt,
    this.actionUrl,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      throw UnimplementedError();
}

class NotificationPreferences {
  final bool emailEnabled;
  final bool pushEnabled;

  const NotificationPreferences({
    this.emailEnabled = true,
    this.pushEnabled = true,
  });

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      throw UnimplementedError();

  Map<String, dynamic> toJson() => throw UnimplementedError();
}

class PaginatedNotifications {
  final List<AppNotification> items;
  final int total;

  const PaginatedNotifications({required this.items, required this.total});
}
