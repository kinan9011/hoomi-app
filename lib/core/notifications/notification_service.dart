import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logging/logs.dart';

/// Top-level background message handler.
///
/// MUST be a top-level function (not a class method) and annotated with
/// @pragma('vm:entry-point') so the Dart tree-shaker does not remove it
/// from the background isolate (T-75-02-02 mitigation).
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Background isolate: Firebase may not be fully initialised here.
  // Do not attempt to show local notifications — no UI context available.
  // Log only.
  printLog('[NotificationService] Background message: ${message.messageId}');
}

/// Singleton service managing FCM push notifications.
///
/// Handles all three FCM delivery states:
///   1. Foreground — shows a local notification via flutter_local_notifications.
///   2. Background — handled by [_firebaseMessagingBackgroundHandler].
///   3. Terminated — reads initial message on launch via getInitialMessage().
///
/// All Firebase API calls are wrapped in try/catch so that the service
/// degrades gracefully when Firebase is not initialised (e.g. when
/// `Env.enableAnalytics` is false in dev builds).
class NotificationService {
  NotificationService._();

  /// The singleton instance.
  static final NotificationService instance = NotificationService._();

  bool _initialized = false;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Set by `_HoomiAppState` once the router exists (Wave 4). Routes a
  /// notification tap — local (background task) or FCM — to its target
  /// screen. Null before the widget tree is built; in that case the tap
  /// is buffered in [_pendingRoute] and drained via [consumePendingRoute]
  /// on the app's first frame.
  void Function(String route)? onNotificationTap;

  String? _pendingRoute;

  /// Public so it can be unit-tested directly — the surrounding `init()` is
  /// gated behind Firebase, which isn't available in `flutter_test` (same
  /// gap noted for `_checkPantryExpiry` et al. in background_tasks.dart).
  void handleNotificationTap(String? payload) {
    if (payload == null || payload.isEmpty) return;
    final handler = onNotificationTap;
    if (handler != null) {
      handler(payload);
    } else {
      _pendingRoute = payload;
    }
  }

  /// Consumes and clears the route buffered by a notification tap that
  /// happened before [onNotificationTap] was wired up (cold launch).
  String? consumePendingRoute() {
    final route = _pendingRoute;
    _pendingRoute = null;
    return route;
  }

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'hoomi_general',
    'Hoomi Notifications',
    description: 'General app alerts',
    importance: Importance.high,
  );

  /// Initialises the notification service.
  ///
  /// Idempotent — safe to call multiple times; subsequent calls are no-ops.
  /// Wraps all Firebase calls in try/catch to avoid crashing when Firebase
  /// is not configured (T-75-02-03 mitigation).
  Future<void> init() async {
    if (_initialized) return;

    try {
      // Register background handler.
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // Initialise flutter_local_notifications.
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
      );
      await _localNotifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: (response) =>
            handleNotificationTap(response.payload),
      );

      // App launched by tapping a local notification (cold start) — the
      // response callback above isn't invoked for this case.
      final launchDetails = await _localNotifications
          .getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        handleNotificationTap(launchDetails?.notificationResponse?.payload);
      }

      // Create Android notification channel.
      await _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);

      // Listen to foreground FCM messages.
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        final notification = message.notification;
        if (notification == null) return;
        _localNotifications.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              _channel.id,
              _channel.name,
              channelDescription: _channel.description,
              importance: Importance.high,
              priority: Priority.high,
            ),
            iOS: const DarwinNotificationDetails(),
          ),
        );
      });

      // Handle terminated state: app opened via notification tap.
      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        // Deep-link routing is deferred to a future phase (RESEARCH.md).
        printLog(
          '[NotificationService] App opened from terminated via notification: '
          '${initialMessage.messageId}',
        );
      }

      _initialized = true;
    } catch (e) {
      // Firebase not configured (e.g. Env.enableAnalytics=false in dev).
      // Log and continue — notifications simply won't work in this build.
      printLog(
        '[NotificationService] init() skipped — Firebase unavailable: $e',
      );
    }
  }

  /// Requests FCM permission on first launch only.
  ///
  /// Uses SharedPreferences key `fcm_permission_asked` as a persistent flag.
  /// Subsequent calls are no-ops (idempotent).
  Future<void> requestPermissionIfNeeded() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool('fcm_permission_asked') == true) return;

      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      await prefs.setBool('fcm_permission_asked', true);
    } catch (e) {
      // Firebase not available — write the flag anyway so the dialog is not
      // shown repeatedly on every launch.
      try {
        final prefs = await SharedPreferences.getInstance();
        if (prefs.getBool('fcm_permission_asked') != true) {
          await prefs.setBool('fcm_permission_asked', true);
        }
      } catch (_) {
        // SharedPreferences also unavailable — silently swallow.
      }
      printLog(
        '[NotificationService] requestPermissionIfNeeded() skipped — '
        'Firebase unavailable: $e',
      );
    }
  }

  /// Registers the FCM token with the backend at [/api/v1/devices/register].
  ///
  /// - Fire-and-forget: failure is logged but never rethrown.
  /// - Returns early if the token is null.
  /// - The passed [dio] instance already carries the AuthInterceptor
  ///   (Bearer token), satisfying T-75-02-01.
  Future<void> registerFcmToken(Dio? dio) async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) {
        printLog(
          '[NotificationService] registerFcmToken: token is null, skipping',
        );
        return;
      }

      if (dio == null) {
        printLog(
          '[NotificationService] registerFcmToken: Dio is null, skipping',
        );
        return;
      }

      final platform = Platform.isIOS ? 'ios' : 'android';
      await dio.post<void>(
        '/api/v1/devices/register',
        data: {'fcm_token': token, 'platform': platform},
      );

      printLog('[NotificationService] FCM token registered successfully');
    } catch (e) {
      // Token registration failure must NOT block login flow.
      printLog('[NotificationService] registerFcmToken failed (non-fatal): $e');
    }
  }

  /// Deregister the FCM token with the backend and clear any locally cached
  /// token. Called on logout (F-022 audit) so the old device stops receiving
  /// push notifications after a user signs out.
  ///
  /// Fire-and-forget: failure is logged but never rethrown so the logout
  /// flow can complete even if the backend is unreachable.
  Future<void> unregisterFcmToken(Dio? dio) async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) {
        // No token was ever registered on this device — nothing to do.
        return;
      }
      if (dio != null) {
        await dio.delete<void>(
          '/api/v1/devices/$token',
          options: Options(
            // 404 means the device was already deregistered on the server.
            // Treat it as success so logout can complete.
            validateStatus: (status) =>
                status != null && status >= 200 && status < 400,
          ),
        );
        printLog('[NotificationService] FCM token deregistered successfully');
      } else {
        printLog(
          '[NotificationService] unregisterFcmToken: Dio is null, '
          'skipping backend deregister',
        );
      }
      await FirebaseMessaging.instance.deleteToken();
    } catch (e) {
      printLog(
        '[NotificationService] unregisterFcmToken failed (non-fatal): $e',
      );
    }
  }
}

/// Riverpod provider for [NotificationService].
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService.instance,
);
