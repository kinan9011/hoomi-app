import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_sync.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockCalendarRepository extends Mock implements CalendarRepository {}

MaintenanceEntrySummary _makeEntry({
  required String id,
  required DateTime scheduledDate,
  DateTime? completedDate,
}) {
  return MaintenanceEntrySummary(
    id: id,
    itemId: 'item-$id',
    name: 'Maintenance $id',
    scheduledDate: scheduledDate,
    completedDate: completedDate,
  );
}

void main() {
  late _MockCalendarRepository repository;
  late CalendarController controller;

  setUp(() {
    repository = _MockCalendarRepository();
    controller = CalendarController(
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  group('CalendarController', () {
    test('initial state is CalendarLoadStatus.initial with empty maps', () {
      expect(controller.state.status, CalendarLoadStatus.initial);
      expect(controller.state.eventsByDay, isEmpty);
      expect(controller.state.loadedMonths, isEmpty);
    });

    test('loadMonth sets status to loaded on success', () async {
      final month = DateTime(2026, 5);
      final day = DateTime.utc(2026, 5, 14);
      final entry = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: day),
      );

      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => {
          day: [entry],
        },
      );

      await controller.loadMonth(month, usableModules: const {'maintenance'});

      expect(controller.state.status, CalendarLoadStatus.loaded);
      expect(controller.state.eventsByDay[day], [entry]);
    });

    test('loadMonth caches month key and skips re-fetch', () async {
      final month = DateTime(2026, 5);
      final day = DateTime.utc(2026, 5, 14);
      final entry = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: day),
      );

      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => {
          day: [entry],
        },
      );

      await controller.loadMonth(month, usableModules: const {'maintenance'});
      await controller.loadMonth(
        month,
        usableModules: const {'maintenance'},
      ); // second call — should be skipped

      // fetchMonthEvents should only be called once
      verify(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('loadMonth merges events across months', () async {
      final may = DateTime(2026, 5);
      final june = DateTime(2026, 6);

      final mayDay = DateTime.utc(2026, 5, 10);
      final juneDay = DateTime.utc(2026, 6, 5);

      final entryMay = CalendarEventMaintenance(
        _makeEntry(id: 'may', scheduledDate: mayDay),
      );
      final entryJune = CalendarEventMaintenance(
        _makeEntry(id: 'june', scheduledDate: juneDay),
      );

      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final arg = invocation.positionalArguments[0] as DateTime;
        if (arg.month == 5) {
          return {
            mayDay: [entryMay],
          };
        }
        return {
          juneDay: [entryJune],
        };
      });

      await controller.loadMonth(may, usableModules: const {'maintenance'});
      await controller.loadMonth(june, usableModules: const {'maintenance'});

      expect(controller.state.eventsByDay[mayDay], [entryMay]);
      expect(controller.state.eventsByDay[juneDay], [entryJune]);
      expect(controller.state.loadedMonths.length, 2);
    });

    test('loadMonth sets failure status on error', () async {
      final month = DateTime(2026, 5);

      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));

      await controller.loadMonth(month, usableModules: const {'maintenance'});

      expect(controller.state.status, CalendarLoadStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test('eventsForDay normalizes to UTC date key', () async {
      final month = DateTime(2026, 5);
      final utcKey = DateTime.utc(2026, 5, 14);
      final entry = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: utcKey),
      );

      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => {
          utcKey: [entry],
        },
      );

      await controller.loadMonth(month, usableModules: const {'maintenance'});

      // eventsForDay should normalize local DateTime to UTC key
      final result = controller.state.eventsForDay(DateTime(2026, 5, 14));
      expect(result, [entry]);
    });

    test('getEventsForDay returns empty list for day with no events', () {
      final result = controller.getEventsForDay(DateTime(2026, 5, 1));
      expect(result, isEmpty);
    });
  });

  group('CalendarController refresh', () {
    void stubFetch(
      Future<Map<DateTime, List<CalendarEvent>>> Function(DateTime month) f,
    ) {
      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) => f(inv.positionalArguments[0] as DateTime));
    }

    test('reload refetches the month and drops removed events', () async {
      final day = DateTime.utc(2026, 5, 14);
      final entry = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: day),
      );
      var deleted = false;
      stubFetch(
        (_) async => deleted
            ? {}
            : {
                day: [entry],
              },
      );

      await controller.loadMonth(
        DateTime(2026, 5),
        usableModules: const {'maintenance'},
      );
      expect(controller.state.eventsForDay(day), [entry]);

      deleted = true;
      await controller.reload();

      expect(controller.state.eventsForDay(day), isEmpty);
      expect(controller.state.status, CalendarLoadStatus.loaded);
    });

    test('reload forgets other months so they refetch on visit', () async {
      final calls = <int>[];
      stubFetch((month) async {
        calls.add(month.month);
        return {};
      });

      await controller.loadMonth(DateTime(2026, 5), usableModules: const {});
      await controller.loadMonth(DateTime(2026, 6), usableModules: const {});
      await controller.reload();
      await controller.loadMonth(DateTime(2026, 5), usableModules: const {});

      expect(calls, [5, 6, 6, 5]);
    });

    test('reload before the first load does nothing', () async {
      await controller.reload();
      expect(controller.state.status, CalendarLoadStatus.initial);
      verifyNever(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('overlapping loads of one month fire one request', () async {
      final gate = Completer<Map<DateTime, List<CalendarEvent>>>();
      stubFetch((_) => gate.future);

      final first = controller.loadMonth(
        DateTime(2026, 5),
        usableModules: const {},
      );
      final second = controller.loadMonth(
        DateTime(2026, 5, 20),
        usableModules: const {},
      );
      gate.complete({});
      await Future.wait([first, second]);

      verify(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(controller.state.status, CalendarLoadStatus.loaded);
    });

    test('returning to a loaded month clears another month\'s error', () async {
      stubFetch((month) async {
        if (month.month == 6) throw Exception('down');
        return {};
      });

      await controller.loadMonth(DateTime(2026, 5), usableModules: const {});
      await controller.loadMonth(DateTime(2026, 6), usableModules: const {});
      expect(controller.state.status, CalendarLoadStatus.failure);

      await controller.loadMonth(DateTime(2026, 5), usableModules: const {});
      expect(controller.state.status, CalendarLoadStatus.loaded);
      expect(controller.state.error, isNull);
    });

    test('filter narrows eventsForDay and eventDaysInMonth', () {
      final day = DateTime.utc(2026, 5, 3);
      final maintenance = CalendarEventMaintenance(
        _makeEntry(id: 'e1', scheduledDate: day),
      );
      final state = CalendarState(
        status: CalendarLoadStatus.loaded,
        eventsByDay: {
          day: [maintenance],
        },
        loadedMonths: {DateTime.utc(2026, 5)},
      );

      expect(state.eventDaysInMonth(DateTime(2026, 5)), [day]);
      final subsOnly = state.copyWith(filter: CalendarFilter.subscriptions);
      expect(subsOnly.eventsForDay(day), isEmpty);
      expect(subsOnly.eventDaysInMonth(DateTime(2026, 5)), isEmpty);
    });
  });

  group('calendarControllerProvider', () {
    late StreamController<WsEvent> ws;
    late ProviderContainer container;
    var calls = 0;

    setUp(() {
      calls = 0;
      ws = StreamController<WsEvent>.broadcast();
      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        calls++;
        return {};
      });
      container = ProviderContainer(
        overrides: [
          calendarRepositoryProvider.overrideWithValue(repository),
          wsEventStreamProvider.overrideWith((ref) => ws.stream),
        ],
      );
      addTearDown(container.dispose);
      addTearDown(ws.close);
      container.listen(calendarControllerProvider, (_, _) {});
    });

    Future<void> loadOnce() => container
        .read(calendarControllerProvider.notifier)
        .loadMonth(DateTime(2026, 5), usableModules: const {'maintenance'});

    test('a maintenance WS event reloads in place', () async {
      await loadOnce();
      ws.add(const WsEvent.maintenanceMutated());
      await pumpEventQueue();

      expect(calls, 2);
      expect(
        container.read(calendarControllerProvider).status,
        CalendarLoadStatus.loaded,
      );
    });

    test('a subscription write reloads', () async {
      await loadOnce();
      container.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
      await pumpEventQueue();

      expect(calls, 2);
    });

    test('a reload during a load is queued, not dropped', () async {
      final gate = Completer<Map<DateTime, List<CalendarEvent>>>();
      when(
        () => repository.fetchMonthEvents(
          any(),
          usableModules: any(named: 'usableModules'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) {
        calls++;
        return calls == 1 ? gate.future : Future.value({});
      });
      final first = loadOnce();
      ws.add(const WsEvent.maintenanceMutated());
      ws.add(const WsEvent.maintenanceMutated());
      await pumpEventQueue();
      expect(calls, 1);

      gate.complete({});
      await first;
      await pumpEventQueue();
      // One follow-up fetch for the whole burst.
      expect(calls, 2);
    });

    test('subscription and outfit-plan WS events reload (CAL3)', () async {
      await loadOnce();
      ws.add(const WsEvent.subscriptionsMutation(id: 's1', action: 'update'));
      await pumpEventQueue();
      expect(calls, 2);

      ws.add(const WsEvent.wardrobePlanMutation());
      await pumpEventQueue();
      expect(calls, 3);
    });

    test(
      'a collection switch resets to initial for the screen to reload',
      () async {
        await loadOnce();
        container.read(activeGroupIdProvider.notifier).state = 'other';

        final state = container.read(calendarControllerProvider);
        expect(state.status, CalendarLoadStatus.initial);
        expect(state.eventsByDay, isEmpty);
      },
    );
  });
}
