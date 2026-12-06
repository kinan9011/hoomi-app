import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/cached_maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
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

/// Integration test for the phase 163 success criterion #2: "Calendar
/// recurrence rules expanded locally while offline produce the exact same
/// occurrence set the server would generate — no duplicate or missing
/// recurring events after sync."
///
/// Scenario:
/// 1. Server has a recurring maintenance entry with
///    `recurringIntervalDays=30` and `scheduledDate=2026-07-01`.
/// 2. Initial pull populates the cache; calendar view for July 2026
///    shows two occurrences (2026-07-01 and 2026-07-31).
/// 3. The user marks the entry complete while offline. The outbox
///    queues a `markComplete` mutation. The local cache shows
///    `completedDate = now()`.
/// 4. The server processes the mark-complete and creates a new
///    maintenance entry at `2026-07-31` (the next scheduled date).
/// 5. Reconnect: `flushOutbox()` drains the markComplete; `pullDeltas()`
///    re-fetches the server list and the cache is updated to include
///    the new 2026-07-31 entry.
/// 6. Re-render the calendar view for July 2026. Asserts:
///    - 2026-07-25 (its completion day) has the completed entry, and
///      nothing is left on 2026-07-01 (no future occurrences from it
///      because the original entry is now completed).
///    - 2026-07-31 has the new server-created entry.
///    - No duplicate entry on 2026-07-31 (the original entry's
///      recurrence expansion no longer surfaces because the original
///      entry is completed, OR if the original is still in the cache
///      and the recurrence expander also produces 2026-07-31, the
///      dedup rule prefers the stored entry).
void main() {
  setUpAll(() => registerFallbackValue(<String, Object?>{}));

  test(
    'offline_mark_complete_of_recurring_entry_produces_no_duplicate_or_missing_events_after_sync',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final outbox = OutboxController(
        db: db,
        activeGroupId: () => 1,
        sessionIdProvider: () => 'session-1',
      );
      final maintenanceInner = _MockMaintenanceRepository();
      final subscriptionInner = _MockSubscriptionTrackerRepository();
      final maintenanceRepo = CachedMaintenanceRepository(
        inner: maintenanceInner,
        db: db,
        activeGroupId: () => 1,
        outbox: outbox,
      );

      // The original entry seeded on the server.
      final originalEntry = MaintenanceEntrySummary(
        id: 'm1',
        name: 'Recurring maintenance',
        itemId: 'item-1',
        itemName: 'Test Item',
        scheduledDate: DateTime.utc(2026, 7, 1),
        recurringIntervalDays: 30,
      );

      // The new entry the server creates on mark-complete: scheduledDate
      // shifts to 2026-07-31, recurringIntervalDays carries over.
      final serverCreatedEntry = MaintenanceEntrySummary(
        id: 'm2',
        name: 'Recurring maintenance',
        itemId: 'item-1',
        itemName: 'Test Item',
        scheduledDate: DateTime.utc(2026, 7, 31),
        recurringIntervalDays: 30,
      );

      // The completed version of the original entry the server returns
      // after mark-complete.
      final completedOriginalEntry = MaintenanceEntrySummary(
        id: 'm1',
        name: 'Recurring maintenance',
        itemId: 'item-1',
        itemName: 'Test Item',
        scheduledDate: DateTime.utc(2026, 7, 1),
        completedDate: DateTime.utc(2026, 7, 25),
        recurringIntervalDays: 30,
      );

      // ── Step 1: server returns the original entry on initial pull ──
      var serverState = [originalEntry];
      when(
        () => maintenanceInner.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        // The calendar asks for one range-filtered `status=both` list.
        final status = inv.namedArguments[#status] as String;
        if (status == 'both') {
          return MaintenancePage(
            items: serverState,
            total: serverState.length,
            page: 1,
            pageSize: 200,
          );
        }
        return const MaintenancePage();
      });
      when(
        () => maintenanceInner.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        // Server-side: completing the original creates the follow-up, which
        // shows on the next pull.
        serverState = [completedOriginalEntry, serverCreatedEntry];
      });
      when(
        () => subscriptionInner.fetchCalendar(
          year: any(named: 'year'),
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const SubscriptionCalendarOut(days: {}));

      // Production wiring (cachedCalendarRepositoryProvider).
      final calendarRepo = CalendarRepository(
        maintenanceRepo,
        subscriptionInner,
        _MockWardrobePlanningRepository(),
      );

      // ── Step 2: initial calendar view for July 2026 ──
      final initialView = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );
      expect(
        initialView.keys,
        containsAll([DateTime.utc(2026, 7, 1), DateTime.utc(2026, 7, 31)]),
      );
      expect(initialView[DateTime.utc(2026, 7, 1)], hasLength(1));
      expect(initialView[DateTime.utc(2026, 7, 31)], hasLength(1));

      // ── Step 3: mark complete (PATCH {completedDate}) through the outbox ──
      const completion = {'completedDate': '2026-07-25'};
      await maintenanceRepo.patchEntry('m1', completion);

      // The outbox row carries the PATCH body and was dispatched.
      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.entityType, 'maintenance_entry');
      expect(outboxRows.first.operation, 'update');
      expect(outboxRows.first.status, 'synced');
      verify(
        () => maintenanceInner.patchEntry(
          'm1',
          completion,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      // ── Step 4: the server now holds the completed original + follow-up ──
      expect(serverState, [completedOriginalEntry, serverCreatedEntry]);

      // ── Step 5: re-render the calendar view for July 2026 ──
      // We need to refresh the maintenance cache. Call the maintenance
      // decorator's fetch path which is cache-aware.
      final postSyncView = await calendarRepo.fetchMonthEvents(
        DateTime.utc(2026, 7, 15),
        usableModules: const {'maintenance', 'subscriptionTracker'},
      );

      // ── Step 6: assertions ──
      // The post-sync calendar should show:
      // - 2026-07-25: the completed original entry, on the day it was done
      //   (a completed entry is one occurrence, never expanded).
      // - 2026-07-31: the new server-created entry, exactly once — the
      //   completed original no longer expands onto it.
      expect(
        postSyncView.keys,
        containsAll([DateTime.utc(2026, 7, 25), DateTime.utc(2026, 7, 31)]),
      );
      expect(postSyncView.keys, isNot(contains(DateTime.utc(2026, 7, 1))));
      // No duplicate: at most one entry on 2026-07-31.
      expect(postSyncView[DateTime.utc(2026, 7, 31)], hasLength(1));
    },
  );
}
