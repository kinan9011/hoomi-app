import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/activity_tab_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

ActivityLogPage _makePage({
  int page = 1,
  int pageSize = 25,
  int total = 0,
  List<ActivityLogEntry> items = const [],
}) {
  return ActivityLogPage(
    page: page,
    pageSize: pageSize,
    total: total,
    items: items,
  );
}

ActivityLogEntry _makeEntry(String id) {
  return ActivityLogEntry(
    id: id,
    itemId: 'item-1',
    eventType: 'EventTypeFieldChange',
    createdAt: DateTime(2026, 5, 1),
  );
}

void main() {
  late _MockItemsRepository repository;

  setUp(() {
    repository = _MockItemsRepository();
  });

  ActivityTabController makeController() {
    return ActivityTabController(
      itemId: 'item-1',
      repository: repository,
      cancelToken: CancelToken(),
    );
  }

  group('ActivityTabController', () {
    test('1. Initial state has status=initial, no API call made', () {
      final controller = makeController();

      expect(controller.state.status, ActivityTabStatus.initial);
      expect(controller.state.entries, isEmpty);
      expect(controller.state.currentPage, 1);
      expect(controller.state.totalCount, 0);
      expect(controller.state.selectedFilter, isNull);
      expect(controller.state.isLoadingMore, isFalse);
      verifyNever(
        () => repository.fetchActivity(
          any(),
          page: any(named: 'page'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test(
      '2. load() transitions initial→loading→loaded, sets entries and totalCount',
      () async {
        final entries = [_makeEntry('e1'), _makeEntry('e2')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 50, items: entries));

        final controller = makeController();
        await controller.load();

        expect(controller.state.status, ActivityTabStatus.loaded);
        expect(controller.state.entries, entries);
        expect(controller.state.totalCount, 50);
        expect(controller.state.currentPage, 1);
      },
    );

    test('3. load() transitions to failure on repository exception', () async {
      when(
        () => repository.fetchActivity(
          'item-1',
          page: 1,
          pageSize: 25,
          eventType: null,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));

      final controller = makeController();
      await controller.load();

      expect(controller.state.status, ActivityTabStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test(
      "4. setFilter('EventTypeMove') clears entries, resets currentPage to 1, fetches with eventType='EventTypeMove'",
      () async {
        // First load some data
        final initial = [_makeEntry('e1'), _makeEntry('e2')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 50, items: initial));
        final controller = makeController();
        await controller.load();

        // Now set filter
        final moveEntries = [_makeEntry('m1')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: 'EventTypeMove',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 10, items: moveEntries));

        await controller.setFilter('EventTypeMove');

        expect(controller.state.selectedFilter, 'EventTypeMove');
        expect(controller.state.currentPage, 1);
        expect(controller.state.entries, moveEntries);
        expect(controller.state.totalCount, 10);
      },
    );

    test(
      '5. setFilter(null) after prior filter: entries replaced (not appended), currentPage=1',
      () async {
        final moveEntries = [_makeEntry('m1')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: 'EventTypeMove',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 5, items: moveEntries));
        final controller = makeController();
        await controller.setFilter('EventTypeMove');

        final allEntries = [
          _makeEntry('e1'),
          _makeEntry('e2'),
          _makeEntry('e3'),
        ];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 30, items: allEntries));

        await controller.setFilter(null);

        expect(controller.state.selectedFilter, isNull);
        expect(controller.state.entries, allEntries);
        expect(controller.state.currentPage, 1);
        // Must be replaced, not appended — length should equal allEntries count
        expect(controller.state.entries.length, allEntries.length);
      },
    );

    test(
      '6. loadMore() when hasMore: appends items to entries, increments currentPage',
      () async {
        final page1Items = [_makeEntry('e1'), _makeEntry('e2')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 50, items: page1Items));
        final controller = makeController();
        await controller.load();

        expect(controller.state.hasMore, isTrue);

        final page2Items = [_makeEntry('e3'), _makeEntry('e4')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 2,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => _makePage(page: 2, total: 50, items: page2Items),
        );

        await controller.loadMore();

        expect(controller.state.currentPage, 2);
        expect(controller.state.entries.length, 4);
        expect(controller.state.entries, [...page1Items, ...page2Items]);
        expect(controller.state.isLoadingMore, isFalse);
      },
    );

    test(
      '7. loadMore() when hasMore=false (entries.length == totalCount): no API call',
      () async {
        final items = [_makeEntry('e1'), _makeEntry('e2')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 2, items: items));
        final controller = makeController();
        await controller.load();

        expect(controller.state.hasMore, isFalse);

        await controller.loadMore();

        // Only 1 call (from load) — loadMore is a no-op
        verify(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      '8. loadMore() when isLoadingMore=true: no second API call (guard)',
      () async {
        final page1Items = [_makeEntry('e1')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 50, items: page1Items));
        final controller = makeController();
        await controller.load();

        // Manually set isLoadingMore to simulate concurrent call
        // Call loadMore twice concurrently — the second should be a no-op
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 2,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {
          // Simulate some delay
          await Future<void>.delayed(const Duration(milliseconds: 10));
          return _makePage(page: 2, total: 50, items: [_makeEntry('e2')]);
        });

        // Fire two concurrent loadMore calls
        final f1 = controller.loadMore();
        final f2 = controller.loadMore(); // guard should block this
        await Future.wait<void>([f1, f2]);

        // Only page 2 fetched once despite two calls
        verify(
          () => repository.fetchActivity(
            'item-1',
            page: 2,
            pageSize: 25,
            eventType: null,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      '9. After setFilter then loadMore: loadMore uses the new filter (not old)',
      () async {
        final moveEntries = [_makeEntry('m1')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 1,
            pageSize: 25,
            eventType: 'EventTypeMove',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _makePage(total: 50, items: moveEntries));
        final controller = makeController();
        await controller.setFilter('EventTypeMove');

        final page2MoveEntries = [_makeEntry('m2')];
        when(
          () => repository.fetchActivity(
            'item-1',
            page: 2,
            pageSize: 25,
            eventType: 'EventTypeMove',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => _makePage(page: 2, total: 50, items: page2MoveEntries),
        );

        await controller.loadMore();

        verify(
          () => repository.fetchActivity(
            'item-1',
            page: 2,
            pageSize: 25,
            eventType: 'EventTypeMove',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        expect(controller.state.entries, [...moveEntries, ...page2MoveEntries]);
      },
    );
  });
}
