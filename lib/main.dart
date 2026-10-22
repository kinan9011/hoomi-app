import 'dart:async';
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:workmanager/workmanager.dart';

import 'app.dart';
import 'background/background_tasks.dart';
import 'core/analytics/analytics_service.dart';
import 'core/api/custom_headers.dart';
import 'core/api/server_config_provider.dart';
import 'core/env.dart';
import 'core/force_update/force_update_checker.dart';
import 'core/force_update/force_update_dialog.dart';
import 'core/logging/logs.dart';
import 'core/time/device_time_zone.dart';
import 'core/notifications/notification_service.dart';
import 'core/offline/hoomi_offline_database.dart';
import 'core/offline/offline_database_provider.dart';
import 'features/items/data/cached_items_repository_provider.dart';
import 'features/items/data/items_repository.dart';
import 'features/locations/data/cached_locations_repository_provider.dart';
import 'features/locations/data/locations_repository.dart';
import 'features/tags/data/cached_tags_repository_provider.dart';
import 'features/tags/data/tags_repository.dart';
import 'features/dashboard/data/cached_dashboard_repository_provider.dart';
import 'features/dashboard/data/dashboard_repository.dart';
import 'features/dashboard/data/legacy_dashboard_prefs.dart';
import 'features/food/data/cached_food_repository_provider.dart';
import 'features/food/data/food_repository.dart';
import 'features/supplies/data/cached_supplies_repository_provider.dart';
import 'features/supplies/data/supplies_repository.dart';
import 'features/shopping/data/cached_shopping_repository_provider.dart';
import 'features/shopping/data/shopping_repository.dart';
import 'features/expenses/data/cached_expenses_repository_provider.dart';
import 'features/expenses/data/expenses_repository.dart';
import 'features/reports/data/cached_reports_repository_provider.dart';
import 'features/reports/data/reports_repository.dart';
import 'features/maintenance/data/cached_maintenance_repository_provider.dart';
import 'features/maintenance/data/maintenance_repository.dart';
import 'features/recipes/data/cached_recipes_repository_provider.dart';
import 'features/recipes/data/recipes_repository.dart';
import 'features/templates/data/cached_templates_repository_provider.dart';
import 'features/templates/data/templates_repository.dart';
import 'features/calendar/data/cached_calendar_repository_provider.dart';
import 'features/calendar/data/calendar_repository.dart';
import 'features/wardrobe/data/cached_wardrobe_items_repository_provider.dart';
import 'features/wardrobe/data/wardrobe_items_repository.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      unawaited(DeviceTimeZone.load());

      // Edge-to-edge: let the app draw behind the status bar and nav bar,
      // while MediaQuery still reports the correct safe-area insets so
      // nothing is obscured. Required on Android 10+ / Flutter 3.22+.
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

      // Background task scheduler — mobile only (WorkManager unsupported on desktop/web).
      // T-77-05-02: ExistingPeriodicWorkPolicy.keep prevents duplicate tasks
      // on every app restart.
      if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
        await Workmanager().initialize(callbackDispatcher);
        await Workmanager().registerPeriodicTask(
          kBackgroundNotifyTask,
          kBackgroundNotifyTask,
          frequency: const Duration(hours: 24),
          existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
        );
        await Workmanager().registerPeriodicTask(
          kBackgroundSyncPullTask,
          kBackgroundSyncPullTask,
          frequency: const Duration(minutes: 15),
          existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
          constraints: Constraints(networkType: NetworkType.connected),
        );
      }

      // Force-update check — network failure does NOT block launch (D-17)
      final checkDio = Dio(
        BaseOptions(
          baseUrl: Env.defaultBaseUrl,
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 5),
        ),
      );
      final staleMinVersion = await runForceUpdateCheck(checkDio);
      if (staleMinVersion != null) {
        runApp(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ForceUpdateDialog(minVersion: staleMinVersion),
            debugShowCheckedModeBanner: false,
          ),
        );
        return; // Do NOT proceed to normal app launch
      }

      // Guard: only init Firebase + analytics when the flag is on.
      // Dummy config files satisfy the native build step; they will not
      // connect to Firebase when enableAnalytics=false (dev default).
      if (Env.enableAnalytics) {
        await Firebase.initializeApp();
        AnalyticsService.instance.init();
      }

      // FCM push notifications — NotificationService guards internally when
      // Firebase is not initialised (e.g. enableAnalytics=false in dev).
      await NotificationService.instance.init();
      await NotificationService.instance.requestPermissionIfNeeded();

      assertHttpsInRelease();

      final sharedPrefs = await SharedPreferences.getInstance();
      // Old dashboard keys, once the shell layout migrated from them is saved.
      unawaited(clearLegacyDashboardPrefs(sharedPrefs));
      final savedUrl = sharedPrefs.getString(Env.keyCustomServerUrl);
      final savedHeaders = await readCustomHeaders(
        const FlutterSecureStorage(),
      );
      printLog(
        '[App] Custom server URL from prefs: ${savedUrl ?? "(none — using default)"}',
      );

      // Open the offline Drift database once at startup. The provider is
      // process-wide (no autoDispose) so the file handle stays open for the
      // app lifetime. Phase 159 wires the outbox controller; the registry
      // hydrates itself from the outbox on first read so QR / print
      // blocking has immediate visibility into queued mutations.
      final appDatabase = AppDatabase();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        Sentry.captureException(details.exception, stackTrace: details.stack);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        Sentry.captureException(error, stackTrace: stack);
        return true;
      };

      const sentryDsn = Env.sentryDsn;
      const appEnv = Env.appEnv;

      if (sentryDsn.isNotEmpty) {
        await SentryFlutter.init(
          (options) {
            options.dsn = sentryDsn;
            options.environment = appEnv;
            options.tracesSampleRate = appEnv == 'prod' ? 0.2 : 1.0;
            options.debug = kDebugMode;
          },
          appRunner: () => runApp(
            ProviderScope(
              overrides: [
                sharedPreferencesProvider.overrideWithValue(sharedPrefs),
                initialServerUrlProvider.overrideWithValue(savedUrl),
                initialCustomHeadersProvider.overrideWithValue(savedHeaders),
                appDatabaseProvider.overrideWithValue(appDatabase),
                // ignore: deprecated_member_use
                itemsRepositoryProvider.overrideWithProvider(
                  cachedItemsRepositoryProvider,
                ),
                // Phase 162 / OFFREAD-05: Tier 1 read-rollout.
                locationsRepositoryProvider.overrideWithProvider(
                  cachedLocationsRepositoryProvider,
                ),
                tagsRepositoryProvider.overrideWithProvider(
                  cachedTagsRepositoryProvider,
                ),
                foodRepositoryProvider.overrideWithProvider(
                  cachedFoodRepositoryProvider,
                ),
                suppliesRepositoryProvider.overrideWithProvider(
                  cachedSuppliesRepositoryProvider,
                ),
                shoppingRepositoryProvider.overrideWithProvider(
                  cachedShoppingRepositoryProvider,
                ),
                expensesRepositoryProvider.overrideWithProvider(
                  cachedExpensesRepositoryProvider,
                ),
                // Phase 162 / OFFREAD-06: dashboard + reports cached reads.
                dashboardRepositoryProvider.overrideWithProvider(
                  cachedDashboardRepositoryProvider,
                ),
                reportsRepositoryProvider.overrideWithProvider(
                  cachedReportsRepositoryProvider,
                ),
                // Phase 163 / ROLLOUT-01: Tier 2 write+sync rollout.
                maintenanceRepositoryProvider.overrideWithProvider(
                  cachedMaintenanceRepositoryProvider,
                ),
                recipesRepositoryProvider.overrideWithProvider(
                  cachedRecipesRepositoryProvider,
                ),
                templatesRepositoryProvider.overrideWithProvider(
                  cachedTemplatesRepositoryProvider,
                ),
                calendarRepositoryProvider.overrideWithProvider(
                  cachedCalendarRepositoryProvider,
                ),
                // Wave 7: Wardrobe cached reads + outbox write queue.
                wardrobeItemsRepositoryProvider.overrideWithProvider(
                  cachedWardrobeItemsRepositoryProvider,
                ),
              ],
              child: const HoomiApp(),
            ),
          ),
        );
      } else {
        printLog('[App] Sentry DSN not configured — crash reporting disabled');
        runApp(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(sharedPrefs),
              initialServerUrlProvider.overrideWithValue(savedUrl),
              initialCustomHeadersProvider.overrideWithValue(savedHeaders),
              appDatabaseProvider.overrideWithValue(appDatabase),
              // ignore: deprecated_member_use
              itemsRepositoryProvider.overrideWithProvider(
                cachedItemsRepositoryProvider,
              ),
              // Phase 162 / OFFREAD-05: Tier 1 read-rollout.
              locationsRepositoryProvider.overrideWithProvider(
                cachedLocationsRepositoryProvider,
              ),
              tagsRepositoryProvider.overrideWithProvider(
                cachedTagsRepositoryProvider,
              ),
              foodRepositoryProvider.overrideWithProvider(
                cachedFoodRepositoryProvider,
              ),
              suppliesRepositoryProvider.overrideWithProvider(
                cachedSuppliesRepositoryProvider,
              ),
              shoppingRepositoryProvider.overrideWithProvider(
                cachedShoppingRepositoryProvider,
              ),
              expensesRepositoryProvider.overrideWithProvider(
                cachedExpensesRepositoryProvider,
              ),
              // Phase 162 / OFFREAD-06: dashboard + reports cached reads.
              dashboardRepositoryProvider.overrideWithProvider(
                cachedDashboardRepositoryProvider,
              ),
              reportsRepositoryProvider.overrideWithProvider(
                cachedReportsRepositoryProvider,
              ),
              // Phase 163 / ROLLOUT-01: Tier 2 write+sync rollout.
              maintenanceRepositoryProvider.overrideWithProvider(
                cachedMaintenanceRepositoryProvider,
              ),
              recipesRepositoryProvider.overrideWithProvider(
                cachedRecipesRepositoryProvider,
              ),
              templatesRepositoryProvider.overrideWithProvider(
                cachedTemplatesRepositoryProvider,
              ),
              calendarRepositoryProvider.overrideWithProvider(
                cachedCalendarRepositoryProvider,
              ),
              // Wave 7: Wardrobe cached reads + outbox write queue.
              wardrobeItemsRepositoryProvider.overrideWithProvider(
                cachedWardrobeItemsRepositoryProvider,
              ),
            ],
            child: const HoomiApp(),
          ),
        );
      }
    },
    (error, stack) {
      printError(error, stack, '[App] Unhandled error in zone');
      Sentry.captureException(error, stackTrace: stack);
    },
  );
}
