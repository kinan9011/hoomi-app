import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

const _shoes = WardrobeItem(
  id: 'item-2',
  groupId: 'g',
  name: 'Running shoes',
  attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
    registerFallbackValue(const WardrobeSearchRequest());
    registerFallbackValue(const WardrobeSavedViewCreateRequest(name: 'x'));
    registerFallbackValue(const WardrobeSavedViewUpdateRequest());
    registerFallbackValue(
      const WardrobeBulkRequest(op: 'move', itemIds: <String>[]),
    );
  });

  late _MockWardrobeItemsRepository repository;
  late CancelToken cancelToken;
  late WardrobeItemsController controller;

  setUp(() {
    repository = _MockWardrobeItemsRepository();
    cancelToken = CancelToken();
    controller = WardrobeItemsController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  tearDown(() => controller.dispose());

  group('load / refresh', () {
    test('load populates items and status=loaded', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer, _shoes]);

      await controller.load();

      expect(controller.state.status, WardrobeItemsStatus.loaded);
      expect(controller.state.items, hasLength(2));
    });

    test('load with an empty array sets status=empty', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);

      await controller.load();

      expect(controller.state.status, WardrobeItemsStatus.empty);
    });

    test('load failure sets status=failure with an empty list', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));

      await controller.load();

      expect(controller.state.status, WardrobeItemsStatus.failure);
      expect(controller.state.error, isNotNull);
    });

    test('refresh reloads and clears isRefreshing when done', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer]);

      await controller.refresh();

      expect(controller.state.items, hasLength(1));
      expect(controller.state.isRefreshing, isFalse);
    });

    test('setTypeFilter deterministically filters visibleItems', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer, _shoes]);
      await controller.load();

      controller.setTypeFilter('shoes');
      expect(controller.state.visibleItems, [_shoes]);

      controller.setTypeFilter(null);
      expect(controller.state.visibleItems, hasLength(2));
    });

    test('visibleItems follows the user sort choice client-side, '
        'including newest first by created_at (WR1)', () async {
      final coat = WardrobeItem(
        id: 'item-3',
        groupId: 'g',
        name: 'alpine coat',
        createdAt: DateTime.utc(2026, 10, 1),
        attributes: const WardrobeItemAttributes(wardrobeType: 'clothing'),
      );
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_shoes, _blazer, coat]);
      await controller.load();

      // Default: name A–Z, case-insensitive.
      expect(controller.state.visibleItems.map((i) => i.name), [
        'alpine coat',
        'Navy blazer',
        'Running shoes',
      ]);

      controller.setSort(WardrobeItemsSort.nameDesc);
      expect(controller.state.visibleItems.map((i) => i.name), [
        'Running shoes',
        'Navy blazer',
        'alpine coat',
      ]);

      controller.setSort(WardrobeItemsSort.type);
      expect(controller.state.visibleItems.map((i) => i.id), [
        'item-3', // clothing: alpine coat
        'item-1', // clothing: Navy blazer
        'item-2', // shoes
      ]);

      controller.setSort(WardrobeItemsSort.newest);
      expect(controller.state.visibleItems.first.id, 'item-3');
    });

    test('refresh also reloads saved views', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer]);
      when(
        () =>
            repository.fetchSavedViews(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const [
          WardrobeSavedView(id: 'v1', userId: 'u', groupId: 'g', name: 'V'),
        ],
      );

      await controller.refresh();

      expect(controller.state.savedViews, hasLength(1));
    });

    test('scheduleQuietReload coalesces a burst into one request and never '
        'shows the loading state', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer]);
      await controller.load();
      clearInteractions(repository);
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer, _shoes]);

      final statuses = <WardrobeItemsStatus>[];
      final sub = controller.stream.listen((s) => statuses.add(s.status));
      controller
        ..scheduleQuietReload(delay: const Duration(milliseconds: 10))
        ..scheduleQuietReload(delay: const Duration(milliseconds: 10))
        ..scheduleQuietReload(delay: const Duration(milliseconds: 10));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await sub.cancel();

      verify(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(controller.state.items, hasLength(2));
      expect(statuses, isNot(contains(WardrobeItemsStatus.loading)));
    });
  });

  group('create', () {
    test('createItem appends the created item and reports success', () async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _blazer);

      final created = await controller.createItem(
        const WardrobeItemWriteRequest(
          name: 'Navy blazer',
          wardrobeType: 'clothing',
        ),
      );

      expect(created, isNotNull);
      expect(controller.state.items, contains(_blazer));
      expect(controller.state.createStatus, WardrobeMutationStatus.success);
    });

    test(
      'createItem failure reports failure and does not add an item',
      () async {
        when(
          () => repository.createItem(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(Exception('boom'));

        final created = await controller.createItem(
          const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
        );

        expect(created, isNull);
        expect(controller.state.items, isEmpty);
        expect(controller.state.createStatus, WardrobeMutationStatus.failure);
      },
    );
  });

  group('delete', () {
    test('deleteItem removes the item from the list only after success '
        '(never optimistically before confirmation)', () async {
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer, _shoes]);
      await controller.load();

      final deleteCompleter = Completer<void>();
      when(
        () => repository.deleteItem(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => deleteCompleter.future);

      final future = controller.deleteItem('item-1');
      // Still pending: item must remain visible until the request settles.
      expect(controller.state.items, contains(_blazer));
      expect(controller.state.pendingDeleteIds, contains('item-1'));

      deleteCompleter.complete();
      final ok = await future;

      expect(ok, isTrue);
      expect(controller.state.items, isNot(contains(_blazer)));
      expect(controller.state.pendingDeleteIds, isEmpty);
    });

    test(
      'a failed delete leaves the item visible (no stale optimistic removal)',
      () async {
        when(
          () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => const [_blazer]);
        await controller.load();

        when(
          () => repository.deleteItem(
            'item-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(Exception('403'));

        final ok = await controller.deleteItem('item-1');

        expect(ok, isFalse);
        expect(controller.state.items, contains(_blazer));
        expect(controller.state.deleteError, isNotNull);
      },
    );
  });

  group('search — race-safe / superseded', () {
    test('a stale in-flight search response never overwrites a newer query\'s '
        'results (superseded via request-id + CancelToken)', () async {
      final firstCompleter = Completer<WardrobeSearchResponse>();
      final secondCompleter = Completer<WardrobeSearchResponse>();

      when(
        () => repository.search(
          any(that: predicate<WardrobeSearchRequest>((r) => r.query == 'aaa')),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => firstCompleter.future);
      when(
        () => repository.search(
          any(that: predicate<WardrobeSearchRequest>((r) => r.query == 'bbb')),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) => secondCompleter.future);

      controller.setSearchQuery('aaa');
      await Future<void>.delayed(const Duration(milliseconds: 450));
      expect(controller.state.searchStatus, WardrobeSearchStatus.loading);

      controller.setSearchQuery('bbb');
      await Future<void>.delayed(const Duration(milliseconds: 450));

      // Resolve the newer request first.
      secondCompleter.complete(
        const WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-2', name: 'bbb hit')],
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(controller.state.searchHits.single.itemId, 'item-2');

      // The stale first request resolves afterwards — must be ignored.
      firstCompleter.complete(
        const WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-1', name: 'aaa hit')],
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(controller.state.searchHits.single.itemId, 'item-2');
    });

    test('clearSearch resets to idle with no hits', () async {
      when(
        () => repository.search(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-1', name: 'x')],
        ),
      );

      controller.setSearchQuery('x');
      await Future<void>.delayed(const Duration(milliseconds: 450));
      expect(controller.state.searchHits, isNotEmpty);

      controller.clearSearch();
      expect(controller.state.searchStatus, WardrobeSearchStatus.idle);
      expect(controller.state.searchHits, isEmpty);
      expect(controller.state.searchQuery, isEmpty);
    });

    test('an empty query never issues a search request', () async {
      controller.setSearchQuery('');
      await Future<void>.delayed(const Duration(milliseconds: 450));

      verifyNever(
        () => repository.search(any(), cancelToken: any(named: 'cancelToken')),
      );
      expect(controller.state.searchStatus, WardrobeSearchStatus.idle);
    });

    test('typing shows the loading state during the debounce (no "no '
        'matches" flash before the request fires)', () {
      controller.setSearchQuery('bla');
      expect(controller.state.isSearching, isTrue);
      expect(controller.state.searchStatus, WardrobeSearchStatus.loading);
    });

    test('the type filter is sent with the search and changing it re-runs '
        'the search', () async {
      final sent = <WardrobeSearchRequest>[];
      when(
        () => repository.search(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        sent.add(invocation.positionalArguments.first as WardrobeSearchRequest);
        return const WardrobeSearchResponse(
          hits: [
            WardrobeSearchHit(
              itemId: 'item-2',
              name: 'Running shoes',
              wardrobeType: 'shoes',
            ),
          ],
        );
      });

      controller.setTypeFilter('shoes');
      controller.setSearchQuery('run');
      await Future<void>.delayed(const Duration(milliseconds: 450));
      expect(sent.single.query, 'run');
      expect(sent.single.filters?['item_type']?.value, 'shoes');

      controller.setTypeFilter('bag');
      await Future<void>.delayed(Duration.zero);
      expect(sent, hasLength(2));
      expect(sent.last.filters?['item_type']?.value, 'bag');
      // A stale hit of another type is hidden client-side meanwhile.
      expect(controller.state.visibleSearchHits, isEmpty);

      controller.setTypeFilter(null);
      await Future<void>.delayed(Duration.zero);
      expect(sent.last.filters, isNull);
    });

    test('loadMoreSearchResults failure keeps the hits and records the '
        'error for the retry affordance', () async {
      when(
        () => repository.search(
          any(that: predicate<WardrobeSearchRequest>((r) => r.cursor == null)),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-1', name: 'x')],
          nextCursor: 'c1',
        ),
      );
      when(
        () => repository.search(
          any(that: predicate<WardrobeSearchRequest>((r) => r.cursor == 'c1')),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('page 2 down'));

      controller.setSearchQuery('x');
      await Future<void>.delayed(const Duration(milliseconds: 450));
      await controller.loadMoreSearchResults();

      expect(controller.state.searchHits, hasLength(1));
      expect(controller.state.hasMoreSearchResults, isTrue);
      expect(controller.state.isSearchingMore, isFalse);
      expect(controller.state.searchError, isNotNull);
    });

    test('a 400 on a page request (stale cursor) restarts the search from '
        'page one (WR6)', () async {
      var firstPages = 0;
      when(
        () => repository.search(
          any(that: predicate<WardrobeSearchRequest>((r) => r.cursor == null)),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        firstPages++;
        return WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-$firstPages', name: 'x')],
          nextCursor: firstPages == 1 ? 'old-cursor' : null,
        );
      });
      when(
        () => repository.search(
          any(
            that: predicate<WardrobeSearchRequest>(
              (r) => r.cursor == 'old-cursor',
            ),
          ),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ValidationException(message: 'invalid cursor'));

      controller.setSearchQuery('x');
      await Future<void>.delayed(const Duration(milliseconds: 450));
      await controller.loadMoreSearchResults();
      await Future<void>.delayed(Duration.zero);

      expect(firstPages, 2);
      expect(controller.state.searchHits.single.itemId, 'item-2');
      expect(controller.state.hasMoreSearchResults, isFalse);
      expect(controller.state.searchError, isNull);
    });
  });

  group('saved views', () {
    const view = WardrobeSavedView(
      id: 'view-1',
      userId: 'u',
      groupId: 'g',
      name: 'Shoes',
      pinned: true,
      filterSpec: {
        'filters': {
          'item_type': {'op': 'eq', 'value': 'shoes'},
        },
      },
    );

    test(
      'createSavedView captures the current type filter as a filterSpec',
      () async {
        when(
          () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => const [_blazer, _shoes]);
        await controller.load();
        controller.setTypeFilter('shoes');

        when(
          () => repository.createSavedView(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => view);

        final ok = await controller.createSavedView('Shoes');

        expect(ok, isTrue);
        final sent =
            verify(
                  () => repository.createSavedView(
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as WardrobeSavedViewCreateRequest;
        expect(sent.filterSpec, {
          'filters': {
            'item_type': {'op': 'eq', 'value': 'shoes'},
          },
        });
        expect(controller.state.savedViews, contains(view));
      },
    );

    test('updateSavedView replaces the matching view in place', () async {
      when(
        () =>
            repository.fetchSavedViews(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [view]);
      await controller.loadSavedViews();

      const renamed = WardrobeSavedView(
        id: 'view-1',
        userId: 'u',
        groupId: 'g',
        name: 'All shoes',
      );
      when(
        () => repository.updateSavedView(
          'view-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => renamed);

      final ok = await controller.updateSavedView('view-1', name: 'All shoes');

      expect(ok, isTrue);
      expect(controller.state.savedViews.single.name, 'All shoes');
    });

    test('pinSavedView flips pinned locally on success', () async {
      const unpinned = WardrobeSavedView(
        id: 'view-1',
        userId: 'u',
        groupId: 'g',
        name: 'Shoes',
      );
      when(
        () =>
            repository.fetchSavedViews(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [unpinned]);
      await controller.loadSavedViews();

      when(
        () => repository.pinSavedView(
          'view-1',
          true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final ok = await controller.pinSavedView('view-1', true);

      expect(ok, isTrue);
      expect(controller.state.savedViews.single.pinned, isTrue);
    });

    test('a 409 pin (limit of 4 reached) keeps the view unpinned and '
        'exposes the ConflictException (WR8)', () async {
      const unpinned = WardrobeSavedView(
        id: 'view-1',
        userId: 'u',
        groupId: 'g',
        name: 'Shoes',
      );
      when(
        () =>
            repository.fetchSavedViews(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [unpinned]);
      await controller.loadSavedViews();
      when(
        () => repository.pinSavedView(
          'view-1',
          true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ConflictException(message: 'pin limit'));

      final ok = await controller.pinSavedView('view-1', true);

      expect(ok, isFalse);
      expect(controller.state.savedViews.single.pinned, isFalse);
      expect(controller.state.savedViewError, isA<ConflictException>());
    });

    test(
      'reorderSavedViews applies optimistically and rolls back on failure',
      () async {
        const second = WardrobeSavedView(
          id: 'view-2',
          userId: 'u',
          groupId: 'g',
          name: 'Blazers',
        );
        when(
          () => repository.fetchSavedViews(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [view, second]);
        await controller.loadSavedViews();

        when(
          () => repository.reorderSavedViews([
            'view-2',
            'view-1',
          ], cancelToken: any(named: 'cancelToken')),
        ).thenThrow(Exception('boom'));

        final ok = await controller.reorderSavedViews(['view-2', 'view-1']);

        expect(ok, isFalse);
        // Rolled back to the original order after the request failed.
        expect(controller.state.savedViews, [view, second]);
      },
    );

    test(
      'applySavedView marks isSearching so the view\'s hits render',
      () async {
        when(
          () => repository.applySavedView(
            'view-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeSearchResponse(
            hits: [WardrobeSearchHit(itemId: 'item-2', name: 'Running shoes')],
            nextCursor: 'cursor-1',
          ),
        );

        await controller.applySavedView('view-1');

        expect(controller.state.isSearching, isTrue);
        expect(controller.state.searchHits, isNotEmpty);
        expect(controller.state.appliedSavedViewId, 'view-1');
      },
    );

    test(
      'loadMoreSearchResults on an applied view resends its filterSpec, not the (empty) query',
      () async {
        when(
          () => repository.fetchSavedViews(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [view]);
        await controller.loadSavedViews();

        when(
          () => repository.applySavedView(
            'view-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeSearchResponse(
            hits: [WardrobeSearchHit(itemId: 'item-2', name: 'Running shoes')],
            nextCursor: 'cursor-1',
          ),
        );
        await controller.applySavedView('view-1');

        when(
          () => repository.search(
            any(
              that: predicate<WardrobeSearchRequest>(
                (r) => r.cursor == 'cursor-1' && r.filters != null,
              ),
            ),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeSearchResponse(
            hits: [WardrobeSearchHit(itemId: 'item-3', name: 'Boots')],
          ),
        );

        await controller.loadMoreSearchResults();

        expect(controller.state.searchHits, hasLength(2));
      },
    );

    test('clearAppliedSavedView returns to the plain item list', () async {
      when(
        () => repository.applySavedView(
          'view-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeSearchResponse(
          hits: [WardrobeSearchHit(itemId: 'item-1', name: 'x')],
        ),
      );
      await controller.applySavedView('view-1');

      controller.clearAppliedSavedView();

      expect(controller.state.appliedSavedViewId, isNull);
      expect(controller.state.isSearching, isFalse);
      expect(controller.state.searchHits, isEmpty);
    });
  });

  group('bulk (Wave 5)', () {
    test('bulkApply sends the request and reloads the item list', () async {
      when(
        () => repository.bulk(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeBulkResult(applied: ['item-1']));
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_shoes]);

      final result = await controller.bulkApply('soft_delete', ['item-1']);

      expect(result?.applied, ['item-1']);
      expect(controller.state.items, [_shoes]);
      final sent =
          verify(
                () => repository.bulk(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeBulkRequest;
      expect(sent.op, 'soft_delete');
      expect(sent.itemIds, ['item-1']);
    });

    test('bulkApply with a move request nests args.move', () async {
      when(
        () => repository.bulk(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeBulkResult(applied: ['item-1']));
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const []);

      await controller.bulkApply('move', [
        'item-1',
      ], move: const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'));

      final sent =
          verify(
                () => repository.bulk(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeBulkRequest;
      expect(sent.args, {
        'move': {
          'location_id': null,
          'pseudo_location': 'laundry_basket',
          'note': null,
        },
      });
    });

    test('bulkApply returns null and does not reload on failure', () async {
      when(
        () => repository.bulk(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));

      final result = await controller.bulkApply('soft_delete', ['item-1']);

      expect(result, isNull);
      verifyNever(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      );
    });

    test('undoBulk reloads the item list on success', () async {
      when(
        () => repository.undoBulk(
          'undo-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeBulkResult(applied: ['item-1']));
      when(
        () => repository.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [_blazer]);

      final result = await controller.undoBulk('undo-1');

      expect(result, isNotNull);
      expect(controller.state.items, [_blazer]);
    });
  });
}
