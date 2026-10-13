import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const MaintenanceEntryUpdate(name: ''));
    registerFallbackValue(<String, Object?>{});
    registerFallbackValue(CancelToken());
  });

  late _MockMaintenanceRepository repository;
  late MaintenanceController controller;

  // Fixed "now": Wednesday 2026-10-14.
  final now = DateTime(2026, 10, 14, 9, 30);

  const entry1 = MaintenanceEntrySummary(
    id: 'maint-1',
    itemId: 'item-1',
    name: 'Oil Change',
  );
  const entry2 = MaintenanceEntrySummary(
    id: 'maint-2',
    itemId: 'item-2',
    name: 'Filter Replace',
  );
  const page1 = MaintenancePage(
    items: [entry1, entry2],
    total: 2,
    page: 1,
    pageSize: 25,
  );

  void stubFetch(Future<MaintenancePage> Function(Invocation) answer) {
    when(
      () => repository.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(answer);
  }

  void stubPatch() {
    when(
      () => repository.patchEntry(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
  }

  Map<String, Object?> capturedPatch() =>
      verify(
            () => repository.patchEntry(
              'maint-1',
              captureAny(),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).captured.single
          as Map<String, Object?>;

  setUp(() {
    repository = _MockMaintenanceRepository();
    controller = MaintenanceController(
      repository: repository,
      cancelToken: CancelToken(),
      clock: () => now,
    );
  });

  test('starts initial: no entries, nothing busy, no notice', () {
    final state = controller.state;
    expect(state.status, MaintenanceLoadStatus.initial);
    expect(state.entries, isEmpty);
    expect(state.isSubmitting, isFalse);
    expect(state.notice, isNull);
    expect(state.activeTab, MaintenanceFilterStatus.scheduled);
  });

  test('the provider does not load on construction', () {
    final container = ProviderContainer(
      overrides: [maintenanceRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    expect(
      container.read(maintenanceControllerProvider).status,
      MaintenanceLoadStatus.initial,
    );
    verifyNever(
      () => repository.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  group('load', () {
    test('loads the active tab', () async {
      stubFetch((_) async => page1);
      await controller.load();
      expect(controller.state.status, MaintenanceLoadStatus.loaded);
      expect(controller.state.entries, [entry1, entry2]);
      expect(controller.state.hasMore, isFalse);
      verify(
        () => repository.fetchMaintenance(
          status: 'scheduled',
          page: 1,
          pageSize: 25,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('failure sets status=failure', () async {
      stubFetch((_) async => throw Exception('boom'));
      await controller.load();
      expect(controller.state.status, MaintenanceLoadStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test('drops a response superseded by a tab switch', () async {
      final scheduled = Completer<MaintenancePage>();
      stubFetch((inv) {
        return inv.namedArguments[#status] == 'scheduled'
            ? scheduled.future
            : Future.value(const MaintenancePage(items: [entry2], total: 1));
      });
      final pending = controller.load();
      controller.switchTab(MaintenanceFilterStatus.completed);
      await pumpEventQueue();
      scheduled.complete(const MaintenancePage(items: [entry1], total: 1));
      await pending;

      expect(controller.state.activeTab, MaintenanceFilterStatus.completed);
      expect(controller.state.entries, [entry2]);
    });
  });

  group('switchTab', () {
    test('clears the list, shows loading and loads the new tab', () async {
      stubFetch((_) async => page1);
      await controller.load();
      controller.switchTab(MaintenanceFilterStatus.completed);
      expect(controller.state.entries, isEmpty);
      expect(controller.state.status, MaintenanceLoadStatus.loading);
      await pumpEventQueue();
      verify(
        () => repository.fetchMaintenance(
          status: 'completed',
          page: 1,
          pageSize: 25,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('re-selecting the loaded tab does not refetch', () async {
      stubFetch((_) async => page1);
      await controller.load();
      controller.switchTab(MaintenanceFilterStatus.scheduled);
      await pumpEventQueue();
      verify(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('loadMore', () {
    test('appends the next page and skips ids already shown', () async {
      stubFetch((inv) async {
        final page = inv.namedArguments[#page] as int;
        return page == 1
            ? MaintenancePage(items: [entry1, entry2], total: 60)
            : MaintenancePage(
                items: [
                  entry2,
                  entry1.copyWith(id: 'maint-3'),
                ],
                total: 60,
                page: 2,
              );
      });
      await controller.load();
      expect(controller.state.hasMore, isTrue);
      await controller.loadMore();
      expect(controller.state.entries.map((e) => e.id), [
        'maint-1',
        'maint-2',
        'maint-3',
      ]);
      expect(controller.state.currentPage, 2);
      expect(controller.state.hasMore, isTrue);
    });

    test('failure leaves the list and reports a loadMore notice', () async {
      var calls = 0;
      stubFetch((_) async {
        if (calls++ == 0) return MaintenancePage(items: [entry1], total: 30);
        throw const NetworkException(message: 'offline');
      });
      await controller.load();
      await controller.loadMore();
      expect(controller.state.entries, [entry1]);
      expect(controller.state.isLoadingMore, isFalse);
      expect(controller.state.notice?.action, MaintenanceAction.loadMore);
      expect(controller.state.notice?.error, isA<NetworkException>());
    });
  });

  group('server filters', () {
    Map<String, String> lastFilters() =>
        verify(
              () => repository.fetchMaintenance(
                status: any(named: 'status'),
                page: any(named: 'page'),
                pageSize: any(named: 'pageSize'),
                filters: captureAny(named: 'filters'),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.last
            as Map<String, String>;

    test('date filter and search go to the server as query params', () async {
      stubFetch((_) async => page1);
      await controller.load();

      controller.setDateFilter(MaintenanceDateFilter.overdue);
      await pumpEventQueue();
      expect(lastFilters(), {'dueBefore': '2026-10-14'});

      controller.setQuery('  gutter ');
      await Future<void>.delayed(const Duration(milliseconds: 600));
      expect(lastFilters(), {'dueBefore': '2026-10-14', 'q': 'gutter'});

      controller.clearFilters();
      await pumpEventQueue();
      expect(lastFilters(), isEmpty);
    });

    test('the Completed tab filters on the completion date', () async {
      stubFetch((_) async => page1);
      controller.switchTab(MaintenanceFilterStatus.completed);
      await pumpEventQueue();
      controller.setDateFilter(
        MaintenanceDateFilter.thisWeek,
        firstDayOfWeekIndex: 1,
      );
      await pumpEventQueue();
      expect(lastFilters(), {
        'completedFrom': '2026-10-12',
        'completedTo': '2026-10-19',
      });
    });
  });

  group('markComplete', () {
    const recurring = MaintenanceEntrySummary(
      id: 'maint-1',
      itemId: 'item-1',
      name: 'Gutter clean',
      description: 'Ladder in shed',
      cost: 42.5,
      recurringIntervalDays: 90,
    );

    test('PATCHes only the completion date, then reloads', () async {
      stubFetch((_) async => page1);
      stubPatch();

      final ok = await controller.markComplete(
        recurring.copyWith(scheduledDate: DateTime(2026, 10, 1)),
      );

      expect(ok, isTrue);
      // Cost, notes and interval are not sent, so a concurrent edit of them
      // on another device survives.
      expect(capturedPatch(), {'completedDate': '2026-10-14'});
      verifyNever(() => repository.updateEntry(any(), any()));
      verify(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(controller.state.notice?.action, MaintenanceAction.complete);
      expect(controller.state.notice?.error, isNull);
      // Recurring: the server already scheduled the follow-up, no undo.
      expect(controller.state.notice?.undoable, isNull);
      expect(controller.state.busyIds, isEmpty);
    });

    test('failure reports the error, clears busy, does not reload', () async {
      when(
        () => repository.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'nope'));

      final ok = await controller.markComplete(recurring);

      expect(ok, isFalse);
      expect(controller.state.notice?.error, isA<ServerException>());
      expect(controller.state.busyIds, isEmpty);
      verifyNever(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          filters: any(named: 'filters'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('a write queued offline counts as success and reloads', () async {
      stubFetch((_) async => page1);
      when(
        () => repository.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const QueuedOfflineException());

      final ok = await controller.markComplete(recurring);

      expect(ok, isTrue);
      expect(controller.state.notice?.error, isA<QueuedOfflineException>());
      expect(controller.state.entries, [entry1, entry2]);
    });

    test('marks only that entry busy and ignores a second tap', () async {
      final gate = Completer<void>();
      stubFetch((_) async => page1);
      when(
        () => repository.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => gate.future);

      final first = controller.markComplete(recurring);
      expect(controller.state.busyIds, {'maint-1'});
      expect(await controller.markComplete(recurring), isFalse);
      gate.complete();
      expect(await first, isTrue);
      verify(
        () => repository.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('a one-off entry with a due date can be undone', () async {
      stubFetch((_) async => page1);
      stubPatch();
      final oneOff = entry1.copyWith(scheduledDate: DateTime(2026, 10, 10));

      await controller.markComplete(oneOff);
      expect(controller.state.notice?.undoable, oneOff);

      expect(await controller.undoComplete(oneOff), isTrue);
      verify(
        () => repository.patchEntry('maint-1', {
          'completedDate': '',
        }, cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(controller.state.notice?.action, MaintenanceAction.undoComplete);
      expect(controller.state.notice?.undoable, isNull);
    });

    test('undo is offered only when it cannot leave a stray entry', () {
      expect(maintenanceCanUndoComplete(recurring), isFalse);
      expect(maintenanceCanUndoComplete(entry1), isFalse); // undated
      expect(
        maintenanceCanUndoComplete(
          entry1.copyWith(scheduledDate: DateTime(2026, 10, 10)),
        ),
        isTrue,
      );
    });
  });

  group('snooze', () {
    test('PATCHes only the new scheduled date', () async {
      stubFetch((_) async => page1);
      stubPatch();
      const entry = MaintenanceEntrySummary(
        id: 'maint-1',
        itemId: 'item-1',
        name: 'Filter',
        cost: 9,
        recurringIntervalDays: 30,
      );

      await controller.snooze(
        entry.copyWith(scheduledDate: DateTime(2026, 10, 20)),
        MaintenanceSnooze.oneWeek,
      );

      expect(capturedPatch(), {'scheduledDate': '2026-10-27'});
      expect(controller.state.notice?.action, MaintenanceAction.snooze);
      expect(controller.state.notice?.date, DateTime(2026, 10, 27));
    });

    test('target counts from today for an overdue or undated entry', () {
      final overdue = entry1.copyWith(scheduledDate: DateTime(2026, 9, 1));
      expect(
        maintenanceSnoozeTarget(overdue, MaintenanceSnooze.oneWeek, now),
        DateTime(2026, 10, 21),
      );
      expect(
        maintenanceSnoozeTarget(entry1, MaintenanceSnooze.twoWeeks, now),
        DateTime(2026, 10, 28),
      );
    });

    test('a month later clamps to the end of a shorter month', () {
      final jan31 = entry1.copyWith(scheduledDate: DateTime(2027, 1, 31));
      expect(
        maintenanceSnoozeTarget(jan31, MaintenanceSnooze.oneMonth, now),
        DateTime(2027, 2, 28),
      );
      final dec15 = entry1.copyWith(scheduledDate: DateTime(2026, 12, 15));
      expect(
        maintenanceSnoozeTarget(dec15, MaintenanceSnooze.oneMonth, now),
        DateTime(2027, 1, 15),
      );
    });
  });

  test('deleteEntry deletes, reloads and reports success', () async {
    stubFetch((_) async => const MaintenancePage());
    when(
      () =>
          repository.deleteEntry(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});

    expect(await controller.deleteEntry('maint-1'), isTrue);

    verify(
      () => repository.deleteEntry(
        'maint-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.entries, isEmpty);
    expect(controller.state.notice?.action, MaintenanceAction.delete);
    expect(controller.state.notice?.error, isNull);
  });

  test('a maintenance live event reloads in place, keeping the tab', () async {
    final events = StreamController<WsEvent>();
    addTearDown(events.close);
    stubFetch((_) async => page1);
    final container = ProviderContainer(
      overrides: [
        maintenanceRepositoryProvider.overrideWithValue(repository),
        wsEventStreamProvider.overrideWith((ref) => events.stream),
      ],
    );
    addTearDown(container.dispose);
    container.listen(maintenanceControllerProvider, (_, _) {});
    final notifier = container.read(maintenanceControllerProvider.notifier);
    notifier.switchTab(MaintenanceFilterStatus.completed);
    await pumpEventQueue();

    events.add(const WsEvent.maintenanceMutated());
    await pumpEventQueue();

    final state = container.read(maintenanceControllerProvider);
    expect(
      identical(
        notifier,
        container.read(maintenanceControllerProvider.notifier),
      ),
      isTrue,
    );
    expect(state.activeTab, MaintenanceFilterStatus.completed);
    expect(state.status, MaintenanceLoadStatus.loaded);
    verify(
      () => repository.fetchMaintenance(
        status: 'completed',
        page: 1,
        pageSize: 25,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(2);
  });
}
