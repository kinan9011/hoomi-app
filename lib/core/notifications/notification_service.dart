import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../env.dart';
import '../firebase/firebase_status.dart';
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
/// Push is independent of the analytics flag: it runs whenever
/// [Env.enablePush] is on and Firebase initialised. All Firebase API calls
/// are guarded and wrapped in try/catch so the service degrades gracefully
/// when Firebase is unavailable (placeholder config, init threw).
class NotificationService {
  NotificationService._();

  /// The singleton instance.
  static final NotificationService instance = NotificationService._();

  bool _initialized = false;
  bool _localInitialized = false;

  /// FCM may only be touched when push is enabled and Firebase initialised.
  bool get _pushAvailable => Env.enablePush && isFirebaseReady;
  StreamSubscription<RemoteMessage>? _onMessageSub;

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
    // Only in-app paths: a payload is pushed straight onto the router.
    if (payload == null || !isAppRoute(payload)) return;
    final handler = onNotificationTap;
    if (handler != null) {
      handler(payload);
    } else {
      _pendingRoute = payload;
    }
  }

  /// Called for every foreground push so the in-app inbox and unread badge
  /// can refresh. Set by `_HoomiAppState`.
  void Function()? onPushReceived;

  /// True for an in-app location such as `/items/42`; false for an empty
  /// string, a protocol-relative `//host` or a full URL.
  static bool isAppRoute(String route) =>
      route.startsWith('/') && !route.startsWith('//');

  /// Target route carried by an FCM data message (`data.route`), if valid.
  static String? routeFromPushData(Map<String, dynamic> data) {
    final route = data['route'];
    return route is String && isAppRoute(route) ? route : null;
  }

  StreamSubscription<RemoteMessage>? _onOpenedSub;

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

    // Local notifications do not depend on Firebase: background-task alerts
    // (pantry expiry, billing, wardrobe lending) and their tap routing must
    // work even when Firebase is absent (dev builds) or its init throws.
    if (!_localInitialized) {
      try {
        const androidSettings = AndroidInitializationSettings('ic_stat_hoomi');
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
        _localInitialized = true;
      } catch (e) {
        printLog('[NotificationService] local notifications init failed: $e');
      }
    }

    if (!_pushAvailable) {
      printLog('[NotificationService] push skipped - Firebase not initialised');
      return;
    }

    try {
      // Register background handler.
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // Listen to foreground FCM messages. Guarded so a retried init()
      // (after a later Firebase failure) cannot stack a second listener and
      // show every push twice.
      _onMessageSub ??= FirebaseMessaging.onMessage.listen((
        RemoteMessage message,
      ) async {
        onPushReceived?.call();
        final notification = message.notification;
        if (notification == null) return;
        // Settings › "In-app alerts" switch (NotificationToggleTile). Only
        // the in-app banner can be muted; the OS shows background pushes.
        final prefs = await SharedPreferences.getInstance();
        if (prefs.getString(Env.keyNotificationsEnabled) == 'false') return;
        await _localNotifications.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          payload: routeFromPushData(message.data),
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

      // App in background, user taps the system notification.
      _onOpenedSub ??= FirebaseMessaging.onMessageOpenedApp.listen(
        (message) => handleNotificationTap(routeFromPushData(message.data)),
      );

      // Terminated state: app launched by tapping the notification. The
      // route is buffered until the router exists.
      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        handleNotificationTap(routeFromPushData(initialMessage.data));
      }

      _initialized = true;
    } catch (e) {
      // Firebase misconfigured. Log and continue — push notifications simply won't work in this build.
      printLog(
        '[NotificationService] init() skipped — Firebase unavailable: $e',
      );
    }
  }

  /// Asks for notification permission once, remembered in SharedPreferences
  /// (`fcm_permission_asked`). Called after a successful sign-in, never at
  /// launch, so the system prompt arrives when the user has context.
  ///
  /// Uses FCM's request when push is available, else the local-notifications
  /// plugin (background-task alerts still need the Android 13+ permission).
  /// Subsequent calls are no-ops (idempotent).
  Future<void> requestPermissionIfNeeded() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(Env.keyNotificationPermissionAsked) == true) return;
      // Written first: whatever happens below, never prompt twice.
      await prefs.setBool(Env.keyNotificationPermissionAsked, true);

      if (_pushAvailable) {
        await FirebaseMessaging.instance.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
      } else {
        await _requestLocalPermission();
      }
    } catch (e) {
      printLog('[NotificationService] requestPermissionIfNeeded failed: $e');
    }
  }

  Future<void> _requestLocalPermission() async {
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  /// Registers the FCM token with the backend at [/api/v1/devices/register].
  ///
  /// - Fire-and-forget: failure is logged but never rethrown.
  /// - Returns early if the token is null.
  /// - The passed [dio] instance already carries the AuthInterceptor
  ///   (Bearer token), satisfying T-75-02-01.
  Future<void> registerFcmToken(Dio? dio) async {
    if (!_pushAvailable) return;
    try {
      // ignore: deprecated_member_use, register() yields an FID; backend still sends to FCM tokens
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

      await _postToken(dio, token);
      // FCM rotates tokens; re-register so pushes keep arriving (SN13).
      _registerDio = dio;
      // ignore: deprecated_member_use, register() yields an FID; backend still sends to FCM tokens
      _tokenRefreshSub ??= FirebaseMessaging.instance.onTokenRefresh.listen((
        fresh,
      ) async {
        final current = _registerDio;
        if (current == null) return;
        try {
          await _postToken(current, fresh);
        } catch (e) {
          printLog('[NotificationService] token refresh register: $e');
        }
      });
    } catch (e) {
      // Token registration failure must NOT block login flow.
      printLog('[NotificationService] registerFcmToken failed (non-fatal): $e');
    }
  }

  Dio? _registerDio;
  StreamSubscription<String>? _tokenRefreshSub;

  Future<void> _postToken(Dio dio, String token) async {
    final platform = Platform.isIOS ? 'ios' : 'android';
    await dio.post<void>(
      '/api/v1/devices/register',
      data: {'fcm_token': token, 'platform': platform},
    );
    printLog('[NotificationService] FCM token registered successfully');
  }

  /// Deregister the FCM token with the backend and clear any locally cached
  /// token. Called on logout (F-022 audit) so the old device stops receiving
  /// push notifications after a user signs out.
  ///
  /// Fire-and-forget: failure is logged but never rethrown so the logout
  /// flow can complete even if the backend is unreachable.
  Future<void> unregisterFcmToken(Dio? dio) async {
    _registerDio = null;
    await _tokenRefreshSub?.cancel();
    _tokenRefreshSub = null;
    if (!_pushAvailable) return;
    try {
      // ignore: deprecated_member_use, register() yields an FID; backend still sends to FCM tokens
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
      // ignore: deprecated_member_use, register() yields an FID; backend still sends to FCM tokens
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
