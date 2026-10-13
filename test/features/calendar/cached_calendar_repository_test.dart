import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/cached_maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

class _MockSubscriptionTrackerRepository extends Mock
    implements SubscriptionTrackerRepository {}

class _MockWardrobePlanningRepository extends Mock
    implements WardrobePlanningRepository {}

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late PendingSyncRegistry registry;
  late _MockMaintenanceRepository maintenanceInner;
  late _MockSubscriptionTrackerRepository subscriptionInner;
  late _MockWardrobePlanningRepository wardrobeInner;
  late CachedMaintenanceRepository maintenanceRepo;
  late CalendarRepository calendarRepo;
  late bool online;
  late int? groupId;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      sessionIdProvider: () => 'session-1',
    );
    registry = PendingSyncRegistry();
    maintenanceInner = _MockMaintenanceRepository();
    subscriptionInner = _MockSubscriptionTrackerRepository();
    wardrobeInner = _MockWardrobePlanningRepository();
    groupId = 1;
    maintenanceRepo = CachedMaintenanceRepository(
      inner: maintenanceInner,
      db: db,
      activeGroupId: () => groupId,
      outbox: outbox,
      pendingSyncRegistry: registry,
    );
    online = true;
    // Production wiring (cachedCalendarRepositoryProvider): the maintenance
    // half reads through the Drift-backed cache.
    calendarRepo = CalendarRepository(
      maintenanceRepo,
      subscriptionInner,
      wardrobeInner,
      isOnline: () => online,
    );
  });

  group('fetchMonthEvents', () {
    test('caches recurring maintenance + fetches subscription live', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final status = inv.namedArguments[#status] as String;
        if (status == 'both') {
          return MaintenancePage(
            items: [
              MaintenanceEntrySummary(
                id: 'm1',
                name: 'Recurring',
                itemId: 'item-1',
                itemName: 'Test',
                scheduledDate: DateTime.utc(2026, 7, 1),
                recurringIntervalDays: 7,
              ),
            ],
            total: 1,
            page: 1,
            pageSize: 200,
          );
        }
        return const MaintenancePage();
      });
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const SubscriptionCalendarOut(days: {}));

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );

      expect(result.keys, contains(DateTime.utc(2026, 7, 1)));
      expect(result.keys, contains(DateTime.utc(2026, 7, 8)));
      expect(result.keys, contains(DateTime.utc(2026, 7, 15)));
      expect(result.keys, contains(DateTime.utc(2026, 7, 22)));
      expect(result.keys, contains(DateTime.utc(2026, 7, 29)));
      expect(
        result[DateTime.utc(2026, 7, 1)]!.first,
        isA<CalendarEventMaintenance>(),
      );
    });

    test(
      'recurring entry with 30-day interval produces 2 occurrences in July',
      () async {
        when(
          () => maintenanceInner.fetchMaintenance(
            status: any(named: 'status'),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            filters: any(named: 'filters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          final status = inv.namedArguments[#status] as String;
          if (status == 'both') {
            return MaintenancePage(
              items: [
                MaintenanceEntrySummary(
                  id: 'm1',
                  name: 'Recurring',
                  itemId: 'item-1',
                  itemName: 'Test',
                  scheduledDate: DateTime.utc(2026, 7, 1),
                  recurringIntervalDays: 30,
                ),
              ],
              total: 1,
              page: 1,
              pageSize: 200,
            );
          }
          return const MaintenancePage();
        });
        when(
          () => subscriptionInner.fetchCalendar(
            year: any(named: 'year'),
            month: any(named: 'month'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const SubscriptionCalendarOut(days: {}));

        final result = await calendarRepo.fetchMonthEvents(
          DateTime.utc(2026, 7, 15),
          usableModules: const {'maintenance', 'subscriptionTracker'},
        );
        expect(
          result.keys,
          containsAll([DateTime.utc(2026, 7, 1), DateTime.utc(2026, 7, 31)]),
        );
      },
    );

    test(
      'offline skips subscription call and returns maintenance only',
      () async {
        online = false;
        when(
          () => maintenanceInner.fetchMaintenance(
            status: any(named: 'status'),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            filters: any(named: 'filters'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => MaintenancePage(
            items: [
              MaintenanceEntrySummary(
                id: 'm1',
                name: 'Test',
                itemId: 'item-1',
                itemName: 'Test',
                scheduledDate: DateTime.utc(2026, 7, 5),
              ),
            ],
            total: 1,
            page: 1,
            pageSize: 200,
          ),
        );
        when(
          () => subscriptionInner.fetchCalendar(
            year: any(named: 'year'),
            month: any(named: 'month'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const SubscriptionCalendarOut(days: {}));

        final result = await calendarRepo.fetchMonthEvents(
          DateTime.utc(2026, 7, 15),
          usableModules: const {'maintenance', 'subscriptionTracker'},
        );
        expect(result[DateTime.utc(2026, 7, 5)], isNotNull);
        verifyNever(
          () => subscriptionInner.fetchCalendar(
            year: any(named: 'year'),
            month: any(named: 'month'),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );

    test('subscription call failure is graceful when online', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => MaintenancePage(
          items: [
            MaintenanceEntrySummary(
              id: 'm1',
              name: 'Test',
              itemId: 'item-1',
              itemName: 'Test',
              scheduledDate: DateTime.utc(2026, 7, 5),
            ),
          ],
          total: 1,
          page: 1,
          pageSize: 200,
        ),
      );
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );
      expect(result[DateTime.utc(2026, 7, 5)], isNotNull);
    });

    test('null scheduledDate entries are not expanded', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final status = inv.namedArguments[#status] as String;
        if (status == 'both') {
          return MaintenancePage(
            items: [
              MaintenanceEntrySummary(
                id: 'm1',
                name: 'No date',
                itemId: 'item-1',
                itemName: 'Test',
                scheduledDate: null,
                recurringIntervalDays: 30,
              ),
            ],
            total: 1,
            page: 1,
            pageSize: 200,
          );
        }
        return const MaintenancePage();
      });
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const SubscriptionCalendarOut(days: {}));

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );
      expect(result, isEmpty);
    });
    test('completed entry shows once, on its completion day', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        if (inv.namedArguments[#status] != 'both') {
          return const MaintenancePage();
        }
        return MaintenancePage(
          items: [
            // Logged as already done: no scheduled date at all.
            MaintenanceEntrySummary(
              id: 'done',
              name: 'Logged',
              itemId: 'item-1',
              completedDate: DateTime.utc(2026, 7, 9),
            ),
            // Completed recurring entry: one occurrence, no expansion.
            MaintenanceEntrySummary(
              id: 'rec',
              name: 'Recurring done',
              itemId: 'item-1',
              scheduledDate: DateTime.utc(2026, 7, 1),
              completedDate: DateTime.utc(2026, 7, 3),
              recurringIntervalDays: 7,
            ),
          ],
          total: 2,
        );
      });

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance'},
      );

      expect(result.keys.toSet(), {
        DateTime.utc(2026, 7, 9),
        DateTime.utc(2026, 7, 3),
      });
      final event = result[DateTime.utc(2026, 7, 3)]!.single;
      expect(
        (event as CalendarEventMaintenance).date,
        DateTime.utc(2026, 7, 3),
      );
    });

    test('recurring occurrences carry their own day', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        if (inv.namedArguments[#status] != 'both') {
          return const MaintenancePage();
        }
        return MaintenancePage(
          items: [
            MaintenanceEntrySummary(
              id: 'm1',
              name: 'Weekly',
              itemId: 'item-1',
              scheduledDate: DateTime.utc(2026, 7, 1),
              recurringIntervalDays: 7,
            ),
          ],
          total: 1,
        );
      });

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance'},
      );

      final event =
          result[DateTime.utc(2026, 7, 15)]!.single as CalendarEventMaintenance;
      expect(event.date, DateTime.utc(2026, 7, 15));
      expect(event.entry.scheduledDate, DateTime.utc(2026, 7, 1));
    });

    test('throws when every requested source fails', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('maintenance down'));
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('subscriptions down'));

      expect(
        calendarRepo.fetchMonthEvents(
          DateTime.utc(2026, 7, 15),
          usableModules: const {'maintenance', 'subscriptionTracker'},
        ),
        throwsA(isA<Exception>()),
      );
    });

    test('an over-counted total does not page forever', () async {
      var calls = 0;
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        calls++;
        final page = inv.namedArguments[#page] as int;
        if (inv.namedArguments[#status] != 'both' || page > 1) {
          return const MaintenancePage(total: 99);
        }
        return MaintenancePage(
          items: [
            MaintenanceEntrySummary(
              id: 'm1',
              name: 'One',
              itemId: 'item-1',
              scheduledDate: DateTime.utc(2026, 7, 5),
            ),
          ],
          total: 99,
        );
      });

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance'},
      );
      expect(result[DateTime.utc(2026, 7, 5)], hasLength(1));
      expect(calls, 2); // p1 + p2 (empty)
      // One range-filtered `status=both` list covers the month (CAL2).
      verify(
        () => maintenanceInner.fetchMaintenance(
          status: 'both',
          page: 1,
          pageSize: any(named: 'pageSize'),
          filters: {'from': '2026-07-01', 'to': '2026-07-31'},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('lists maintenance before renewals on the same day', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        // Resolve late so the subscription call finishes first.
        await Future<void>.delayed(const Duration(milliseconds: 5));
        if (inv.namedArguments[#status] != 'both') {
          return const MaintenancePage();
        }
        return MaintenancePage(
          items: [
            MaintenanceEntrySummary(
              id: 'm1',
              name: 'Filter',
              itemId: 'item-1',
              scheduledDate: DateTime.utc(2026, 7, 5),
            ),
          ],
          total: 1,
        );
      });
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => SubscriptionCalendarOut(
          days: {
            '2026-07-05': [_subscription()],
            // Outside the month: ignored.
            '2026-08-01': [_subscription()],
          },
        ),
      );

      final result = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );
      expect(result.keys.toSet(), {DateTime.utc(2026, 7, 5)});
      expect(result[DateTime.utc(2026, 7, 5)]!.map((e) => e.runtimeType), [
        CalendarEventMaintenance,
        CalendarEventSubscription,
      ]);
    });
  });
}

TrackedSubscriptionOut _subscription() => TrackedSubscriptionOut(
  id: 's1',
  name: 'Stream',
  category: 'media',
  amount: 9.99,
  currency: 'EUR',
  nextBilling: DateTime(2026, 7, 5),
  startedAt: DateTime(2026, 1, 5),
);
