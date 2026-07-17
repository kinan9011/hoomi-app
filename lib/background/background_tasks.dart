import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../core/env.dart';

/// The unique task name used both for registration and dispatch matching.
/// MUST match BGTaskSchedulerPermittedIdentifiers in ios/Runner/Info.plist.
const kBackgroundNotifyTask = 'hoomi.background.notify';

/// Background task dispatcher — runs in a separate Dart isolate.
///
/// IMPORTANT: This function MUST be:
///   1. A top-level function (not a class method)
///   2. Annotated with @pragma('vm:entry-point') to survive tree-shaking
///
/// Riverpod ProviderScope is NOT available here — all dependencies are
/// instantiated directly (T-77-05-01 mitigation).
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName == kBackgroundNotifyTask) {
      try {
        await _runExpiryNotifications();
      } catch (e) {
        // Swallow all errors — background task must always return true
        // to satisfy the WorkManager contract and prevent immediate rescheduling
        // as a failed task.
      }
    }
    return true;
  });
}

/// Runs expiry checks and fires local notifications.
///
/// Isolate constraints:
///   - No Riverpod — all plugins instantiated directly
///   - Token read from flutter_secure_storage; returns early if null/empty
///   - Server URL read from SharedPreferences; falls back to default
///   - HTTP errors (401/403) handled gracefully — no crash, no notification
Future<void> _runExpiryNotifications() async {
  // ── 1. Re-initialize flutter_local_notifications in this isolate ─────────
  final plugin = FlutterLocalNotificationsPlugin();
  await plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    ),
  );

  // ── 2. Read auth token from flutter_secure_storage ───────────────────────
  // T-77-05-01: token is read but never logged or exposed.
  const storage = FlutterSecureStorage();
  final token = await storage.read(key: 'auth_token');
  if (token == null || token.isEmpty) {
    // Device may be locked — cannot authenticate; skip silently.
    return;
  }

  // ── 3. Resolve server URL from SharedPreferences ─────────────────────────
  final prefs = await SharedPreferences.getInstance();
  final customUrl = prefs.getString('custom_server_url');
  final baseUrl = (customUrl != null && customUrl.trim().isNotEmpty)
      ? customUrl.trim()
      : Env.defaultBaseUrl;

  // ── 4. Build a bare Dio instance (no Riverpod interceptors) ──────────────
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {'Authorization': 'Bearer $token'},
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  // ── 5. Pantry expiry — items expiring within 3 days ───────────────────────
  await _checkPantryExpiry(dio, plugin);

  // ── 6. Subscription renewal — renewing within 7 days ────────────────────
  await _checkSubscriptionRenewal(dio, plugin);
}

/// Fetches food items with expiringSoon=true and fires a notification for
/// each item expiring within 3 days.
Future<void> _checkPantryExpiry(
  Dio dio,
  FlutterLocalNotificationsPlugin plugin,
) async {
  try {
    final response = await dio.get<dynamic>(
      '/api/v1/food/items',
      queryParameters: {'expiringSoon': true, 'pageSize': 50},
    );

    final data = response.data;
    final List<dynamic> rawItems;
    if (data is List) {
      rawItems = data;
    } else if (data is Map<String, dynamic>) {
      rawItems = (data['items'] as List?) ?? [];
    } else {
      return;
    }

    final now = DateTime.now();
    final threshold = now.add(const Duration(days: 3));

    for (final raw in rawItems) {
      if (raw is! Map<String, dynamic>) continue;
      final id = raw['id'] as String?;
      final name = raw['name'] as String? ?? 'Item';
      final expiryRaw = raw['expiryDate'] as String?;
      if (id == null || expiryRaw == null) continue;

      final expiry = DateTime.tryParse(expiryRaw);
      if (expiry == null) continue;

      // Only notify if expiry is in the future but within 3 days.
      if (expiry.isAfter(now) && expiry.isBefore(threshold)) {
        final daysLeft = expiry.difference(now).inDays;
        final daysText = daysLeft == 0
            ? 'today'
            : 'in $daysLeft day${daysLeft == 1 ? '' : 's'}';

        await plugin.show(
          id: id.hashCode.abs() % 100000,
          title: 'Pantry Alert',
          body: '$name expires $daysText',
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'hoomi_general',
              'Hoomi Notifications',
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
        );
      }
    }
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    if (status == 401 || status == 403) {
      // Token expired or unauthorised — skip silently (T-77-05-01).
      return;
    }
    // Other network errors are swallowed — background task must not crash.
  }
}

/// Fetches the user subscription detail and fires a notification if the
/// subscription renews within 7 days.
Future<void> _checkSubscriptionRenewal(
  Dio dio,
  FlutterLocalNotificationsPlugin plugin,
) async {
  try {
    final response = await dio.get<Map<String, dynamic>>(
      '/api/v1/users/self/subscription',
    );
    final data = response.data;
    if (data == null) return;

    final renewsAtRaw = data['renewsAt'] as String?;
    if (renewsAtRaw == null) return;

    final renewsAt = DateTime.tryParse(renewsAtRaw);
    if (renewsAt == null) return;

    final now = DateTime.now();
    final threshold = now.add(const Duration(days: 7));

    if (renewsAt.isAfter(now) && renewsAt.isBefore(threshold)) {
      final daysLeft = renewsAt.difference(now).inDays;
      final daysText = daysLeft == 0
          ? 'today'
          : 'in $daysLeft day${daysLeft == 1 ? '' : 's'}';

      // Derive a display name from tier info if available.
      final tierName = (data['tier'] as String?) ?? 'Subscription';

      await plugin.show(
        id: 'subscription_renewal'.hashCode.abs() % 100000,
        title: 'Subscription Renewal',
        body: '$tierName renews $daysText',
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'hoomi_general',
            'Hoomi Notifications',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    }
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    if (status == 401 || status == 403) {
      // Token expired or unauthorised — skip silently (T-77-05-01).
      return;
    }
    // Other network errors are swallowed.
  }
}
