import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/calendar/data/cached_calendar_repository.dart';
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

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _FakeOnlineStatus implements OnlineStatusSnapshot {
  _FakeOnlineStatus(this.online);
  bool online;
  @override
  bool get isOnline => online;
}

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late PendingSyncRegistry registry;
  late _MockMaintenanceRepository maintenanceInner;
  late _MockSubscriptionTrackerRepository subscriptionInner;
  late _MockWardrobePlanningRepository wardrobeInner;
  late CachedMaintenanceRepository maintenanceRepo;
  late CachedCalendarRepository calendarRepo;
  late _FakeOnlineStatus online;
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
    online = _FakeOnlineStatus(true);
    calendarRepo = CachedCalendarRepository(
      inner: _MockCalendarRepository(),
      maintenance: maintenanceRepo,
      subscriptionTracker: subscriptionInner,
      wardrobePlanning: wardrobeInner,
      activeGroupId: () => groupId,
      onlineStatus: online,
    );
  });

  group('fetchMonthEvents', () {
    test('caches recurring maintenance + fetches subscription live', () async {
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final status = inv.namedArguments[#status] as String;
        if (status == 'scheduled') {
          return MaintenancePage(
            items: [
              MaintenanceEntrySummary(
                id: 'm1',
                name: 'Recurring',
                itemId: 'item-1',
                itemName: 'Test',
                itemID: 'item-1',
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
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          final status = inv.namedArguments[#status] as String;
          if (status == 'scheduled') {
            return MaintenancePage(
              items: [
                MaintenanceEntrySummary(
                  id: 'm1',
                  name: 'Recurring',
                  itemId: 'item-1',
                  itemName: 'Test',
                  itemID: 'item-1',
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
        online.online = false;
        when(
          () => maintenanceInner.fetchMaintenance(
            status: any(named: 'status'),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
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
                itemID: 'item-1',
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
              itemID: 'item-1',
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
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final status = inv.namedArguments[#status] as String;
        if (status == 'scheduled') {
          return MaintenancePage(
            items: [
              MaintenanceEntrySummary(
                id: 'm1',
                name: 'No date',
                itemId: 'item-1',
                itemName: 'Test',
                itemID: 'item-1',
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
  });
}
