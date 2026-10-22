import 'dart:convert';
import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../core/api/custom_headers.dart';
import '../core/env.dart';
import '../core/offline/attachment_controller.dart';
import '../core/offline/attachment_upload_queue.dart';
import '../core/offline/attachment_upload_worker.dart';
import '../core/offline/hoomi_offline_database.dart';
import '../core/offline/sync_reconciler.dart';
import '../core/routing/generated/manifest.dart';
import '../features/items/data/group_id_hash.dart';
import '../features/items/models/item_models.dart';
import '../core/network/force_offline_provider.dart';
import '../core/api/items_api_paths.dart';
import '../core/api/wardrobe_api_paths.dart';

/// The unique task name used both for registration and dispatch matching.
/// MUST match BGTaskSchedulerPermittedIdentifiers in ios/Runner/Info.plist.
const kBackgroundNotifyTask = 'hoomi.background.notify';

/// Periodic background delta-pull task (Phase 160 plan 05). Reuses
/// [SyncReconciler] directly inside the background isolate — no Riverpod.
const kBackgroundSyncPullTask = 'hoomi.background.sync_pull';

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
    } else if (taskName == kBackgroundSyncPullTask) {
      try {
        await _runSyncPull();
      } catch (e) {
        // Swallow all errors — same contract as kBackgroundNotifyTask.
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
      android: AndroidInitializationSettings('ic_stat_hoomi'),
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
  // No server connected (and none built in): nothing to ask.
  if (baseUrl.isEmpty) return;

  // ── 4. Build a bare Dio instance (no Riverpod interceptors) ──────────────
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        ...await readCustomHeaders(storage),
        'Authorization': 'Bearer $token',
      },
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  // ── 5. Pantry expiry — items expiring within 3 days ───────────────────────
  await _checkPantryExpiry(dio, plugin);

  // ── 6. Subscription renewal — renewing within 7 days ────────────────────
  if (Env.paymentsEnabled) await _checkSubscriptionRenewal(dio, plugin);

  // ── 7. Wardrobe lending due — reminder within 1 day ─────────────────────
  await _checkWardrobeLendings(dio, plugin);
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
          payload: Routes.pantryFoodDetail_(id: id),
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

/// Testable core of the background sync-pull task. Pulls server-side
/// item deltas for [groupId] via [ItemsRepository] and reconciles them
/// into the local [AppDatabase] via [SyncReconciler] — the same
/// reconciler the foreground [SyncEngine] uses (plan 160-04).
///
/// Isolated from the WorkManager/platform-channel surface so it can be
/// unit-tested directly with a mocktail [Dio] and an in-memory
/// [AppDatabase] — matches the project's existing background-task
/// testability gap noted in 160-VALIDATION.md (the WorkManager-bound
/// `_runSyncPull` and `callbackDispatcher` itself remain untestable in
/// `flutter_test`, same as `_runExpiryNotifications`).
///
/// Auth-exhausted 401/403 responses are swallowed silently — the next
/// 15-minute tick will retry once the user re-authenticates. Other
/// `DioException`s are rethrown so the isolate wrapper's outer
/// try/catch is the final backstop, matching the existing two-layer
/// swallow pattern used by `_checkPantryExpiry`.
Future<void> runSyncPull({
  required Dio dio,
  required AppDatabase db,
  required int groupId,
}) async {
  try {
    final pendingRows =
        await (db.select(db.outboxEntries)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.status.equals('pending')))
            .get();
    final excludeEntityIds = <String>{};
    for (final row in pendingRows) {
      final payload = _tryDecode(row.payloadJson);
      final id = payload['id'];
      if (id is String && id.isNotEmpty) excludeEntityIds.add(id);
    }

    final collected = <ItemSummary>[];
    var page = 1;
    const pageSize = 100;
    while (true) {
      // ponytail: raw dio.get keeps DioException intact (the
      // ItemsRepository._guard wrapper maps it to SessionExpiredException
      // before our 401/403 swallow can read the status code, so we go
      // straight to the network here).
      final response = await dio.get<Map<String, dynamic>>(
        ItemsApiPaths.items,
        queryParameters: ItemsQuery(
          page: page,
          pageSize: pageSize,
        ).toQueryParameters(),
      );
      final pageData = response.data ?? const <String, dynamic>{};
      final itemsPage = ItemsPage.fromJson(pageData);
      collected.addAll(itemsPage.items);
      if (collected.length >= itemsPage.total) break;
      page++;
    }

    await SyncReconciler(db: db).reconcileFullRefetch(
      groupId: groupId,
      serverItems: collected,
      excludeEntityIds: excludeEntityIds,
    );
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    if (status == 401 || status == 403) {
      return;
    }
    rethrow;
  }
}

Map<String, dynamic> _tryDecode(String json) {
  try {
    final decoded = jsonDecode(json);
    if (decoded is Map<String, dynamic>) return decoded;
    return const <String, dynamic>{};
  } catch (_) {
    return const <String, dynamic>{};
  }
}

/// Background attachment-resume entry point (OFFUX-05). Drains the durable
/// attachment upload queue after the cache pull using the same Dio that
/// [runSyncPull] authenticated.
///
/// Defense-in-depth gate checks match [_runSyncPull] — if the developer
/// force-offline override is active, auth token is missing, or the active
/// group id is non-positive, the function returns true without touching
/// the queue or the network. Any error raised during the resume is caught
/// and logged; the function is best-effort and always returns `true`
/// regardless of outcome (D-16). The queue's own transitions persist
/// `updatedAt` and `lastError` for the foreground diagnostics/banner UI
/// (D-08).
Future<bool> runAttachmentResume({
  required Dio dio,
  required AppDatabase db,
  required int groupId,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(kForceOfflinePrefKey) ?? false) {
      // Developer forced offline — skip attachment resume entirely.
      return true;
    }

    const storage = FlutterSecureStorage();
    final token = await storage.read(key: 'auth_token');
    if (token == null || token.isEmpty) {
      return true;
    }

    if (groupId <= 0) {
      return true;
    }

    final queue = AttachmentUploadQueue(db: db);
    final transport = DioAttachmentUploadTransport(dio);
    final worker = AttachmentUploadWorker(queue: queue, transport: transport);
    final controller = AttachmentController(
      queue: queue,
      worker: worker,
      // ponytail: background isolate has no Riverpod scope, so the
      // active-group closure receives the hash we already resolved in
      // [_runSyncPull]. Session id is unavailable in the isolate; the
      // controller treats it as best-effort and proceeds.
      activeGroupId: () => groupId,
      sessionIdProvider: () => null,
    );
    await controller.resync();
  } catch (error, stackTrace) {
    developer.log(
      'attachment resume failed',
      error: error,
      stackTrace: stackTrace,
    );
  }
  return true;
}

/// Isolate wrapper for [runSyncPull]. Builds the bare Dio + AppDatabase,
/// honours the developer force-offline override, reads the auth token /
/// persisted active group id from SharedPreferences / flutter_secure_storage
/// — same isolation contract as [_runExpiryNotifications].
Future<void> _runSyncPull() async {
  final prefs = await SharedPreferences.getInstance();
  if (prefs.getBool(kForceOfflinePrefKey) ?? false) {
    // Developer forced offline — skip pull entirely.
    return;
  }

  final persistedGroupId = prefs.getString('active_group_id');
  if (persistedGroupId == null || persistedGroupId.isEmpty) {
    return;
  }
  final groupId = groupIdHash(persistedGroupId);

  const storage = FlutterSecureStorage();
  final token = await storage.read(key: 'auth_token');
  if (token == null || token.isEmpty) {
    return;
  }

  final customUrl = prefs.getString(Env.keyCustomServerUrl);
  final baseUrl = (customUrl != null && customUrl.trim().isNotEmpty)
      ? customUrl.trim()
      : Env.defaultBaseUrl;
  if (baseUrl.isEmpty) return;

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        ...await readCustomHeaders(storage),
        'Authorization': 'Bearer $token',
      },
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  final db = AppDatabase();

  await runSyncPull(dio: dio, db: db, groupId: groupId);

  // OFFUX-05: extend the existing task to also resume eligible attachment
  // uploads after the cache pull. No new scheduler — same isolate, same
  // dependency stack. The resume function does its own gate checks for
  // defense-in-depth (force-offline / auth / group).
  await runAttachmentResume(dio: dio, db: db, groupId: groupId);
}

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
        payload: Routes.billingRoot_,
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

/// Fetches active wardrobe lendings and fires a notification for each whose
/// `nextReminderAt` falls within the next day. Wave 4: the backend publishes
/// no `wardrobe.lending.return_due` event (backend ask #3), so this polls
/// the same `lending/active` list the lifecycle repository uses. Skips
/// silently when the module is off/premium-locked (403/404) or the group
/// simply has none due.
Future<void> _checkWardrobeLendings(
  Dio dio,
  FlutterLocalNotificationsPlugin plugin,
) async {
  try {
    final response = await dio.get<Map<String, dynamic>>(
      WardrobeApiPaths.lendingActive,
    );
    final data = response.data;
    if (data == null) return;

    final rawLendings = (data['lendings'] as List?) ?? const [];
    final now = DateTime.now();
    final threshold = now.add(const Duration(days: 1));

    for (final raw in rawLendings) {
      if (raw is! Map<String, dynamic>) continue;
      final itemId = raw['item_id'] as String?;
      final nextReminderRaw = raw['next_reminder_at'] as String?;
      if (itemId == null || nextReminderRaw == null) continue;

      final nextReminderAt = DateTime.tryParse(nextReminderRaw);
      if (nextReminderAt == null) continue;
      if (nextReminderAt.isAfter(threshold)) continue;

      await plugin.show(
        id: 'wardrobe_lending_$itemId'.hashCode.abs() % 100000,
        title: 'Wardrobe',
        body: 'A lent item is due back soon',
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'hoomi_general',
            'Hoomi Notifications',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: Routes.wardrobeItemDetail_(id: itemId),
      );
    }
  } on DioException catch (e) {
    final status = e.response?.statusCode;
    if (status == 401 || status == 403 || status == 404) {
      // Module off/premium-locked, or not yet available — skip silently.
      return;
    }
    // Other network errors are swallowed.
  }
}
