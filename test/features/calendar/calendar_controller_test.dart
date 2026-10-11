import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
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
        if (arg.month == 5)
          return {
            mayDay: [entryMay],
          };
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
}
