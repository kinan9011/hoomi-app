// Controller tests for the trips & wishlist audit fixes: current
// findings, pack-state counters pushed to the trips list, clean
// "Check packing" runs, dismissals, batch adds, full-replace updates, list
// upserts/removals, refresh failures and collection switches.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trip_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trips_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_wishlist_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_wishlist_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripsRepository extends Mock implements WardrobeTripsRepository {}

class _MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

WardrobeTrip _trip({String id = 't-1', String destination = 'Vienna'}) =>
    WardrobeTrip(
      id: id,
      groupId: 'g-1',
      destination: destination,
      startDate: DateTime.utc(2026, 8, 1),
      endDate: DateTime.utc(2026, 8, 5),
      createdAt: DateTime.utc(2026, 7, 1),
      updatedAt: DateTime.utc(2026, 7, 1),
    );

WardrobePackListItem _pack(
  String id, {
  String state = WardrobePackState.planned,
  String? itemId,
  int position = 0,
}) => WardrobePackListItem(
  id: id,
  tripId: 't-1',
  itemId: itemId ?? 'item-$id',
  state: state,
  position: position,
);

WardrobePackingFinding _finding(
  String id, {
  required DateTime at,
  String subject = 'No shoes packed',
  String explanation = 'x',
  bool dismissed = false,
}) => WardrobePackingFinding(
  id: id,
  tripId: 't-1',
  source: 'rule',
  severity: 'warning',
  subjectSummary: subject,
  explanation: explanation,
  dismissed: dismissed,
  evaluatedAt: at,
);

WardrobeWishlistItem _wish(String id, {DateTime? fulfilledAt}) =>
    WardrobeWishlistItem(
      id: id,
      groupId: 'g-1',
      product: 'Coat $id',
      fulfilledAt: fulfilledAt,
      createdAt: DateTime.utc(2026, 5, 1),
      updatedAt: DateTime.utc(2026, 5, 1),
    );

void main() {
  setUpAll(() {
    registerFallbackValue(
      WardrobeTripWriteRequest(
        destination: 'Fallback',
        startDate: DateTime.utc(2026, 1, 1),
        endDate: DateTime.utc(2026, 1, 2),
      ),
    );
    registerFallbackValue(const WardrobeAddPackItemRequest(itemId: 'x'));
    registerFallbackValue(
      const WardrobeUpdatePackItemStateRequest(state: 'planned'),
    );
    registerFallbackValue(const WardrobeDismissFindingRequest(findingId: 'x'));
    registerFallbackValue(const WardrobeWishlistWriteRequest(product: 'x'));
    registerFallbackValue(
      const WardrobeWishlistFulfillRequest(sourceItemId: 'x'),
    );
  });

  test('tripWithCounters counts packed, missing and returned rows', () {
    final trip = tripWithCounters(_trip(), [
      _pack('1', state: WardrobePackState.packed),
      _pack('2', state: WardrobePackState.packed),
      _pack('3', state: WardrobePackState.missing),
      _pack('4', state: WardrobePackState.returned),
      _pack('5'),
    ]);
    expect(trip.packedCount, 2);
    expect(trip.missingCount, 1);
    expect(trip.returnedCount, 1);
  });

  group('WardrobeTripDetailController', () {
    late _MockTripsRepository repo;
    late ProviderContainer container;

    setUp(() {
      repo = _MockTripsRepository();
      container = ProviderContainer(
        overrides: [wardrobeTripsRepositoryProvider.overrideWithValue(repo)],
      );
      when(
        () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => WardrobeTripsListResponse(trips: [_trip()]));
    });

    tearDown(() => container.dispose());

    Future<WardrobeTripDetailController> load({
      List<WardrobePackListItem> items = const [],
      List<WardrobePackingFinding> findings = const [],
    }) async {
      when(
        () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripDetailResponse(
          trip: _trip(),
          items: items,
          findings: findings,
          currentFindings: findings,
        ),
      );
      container.listen(wardrobeTripDetailControllerProvider('t-1'), (_, _) {});
      final controller = container.read(
        wardrobeTripDetailControllerProvider('t-1').notifier,
      );
      await controller.load();
      return controller;
    }

    test('shows current_findings, not the whole ledger (WR36)', () async {
      when(
        () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripDetailResponse(
          trip: _trip(),
          findings: [
            _finding('old', at: DateTime.utc(2026, 8, 1)),
            _finding('new', at: DateTime.utc(2026, 8, 2)),
          ],
          currentFindings: [_finding('new', at: DateTime.utc(2026, 8, 2))],
        ),
      );
      container.listen(wardrobeTripDetailControllerProvider('t-1'), (_, _) {});
      final controller = container.read(
        wardrobeTripDetailControllerProvider('t-1').notifier,
      );
      await controller.load();

      expect(controller.state.activeFindings.map((f) => f.id), ['new']);
    });

    test('rows are ordered by position', () async {
      final controller = await load(
        items: [_pack('b', position: 2), _pack('a', position: 1)],
      );
      expect(controller.state.items.map((i) => i.id), ['a', 'b']);
    });

    test(
      'a pack state change updates the trip counters and the trips list',
      () async {
        container.listen(wardrobeTripsControllerProvider, (_, _) {});
        await container.read(wardrobeTripsControllerProvider.notifier).load();
        final controller = await load(items: [_pack('p-1')]);
        when(
          () => repo.updatePackItemState(
            't-1',
            'p-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => _pack('p-1', state: WardrobePackState.packed),
        );

        final ok = await controller.updatePackItemState(
          'p-1',
          WardrobePackState.packed,
        );

        expect(ok, isTrue);
        expect(controller.state.trip!.packedCount, 1);
        expect(controller.state.packedOrDoneCount, 1);
        expect(
          container
              .read(wardrobeTripsControllerProvider)
              .trips
              .single
              .packedCount,
          1,
        );
      },
    );

    test('a failed state change keeps the row and returns false', () async {
      final controller = await load(items: [_pack('p-1')]);
      when(
        () => repo.updatePackItemState(
          't-1',
          'p-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ValidationException(message: 'invalid transition'));

      final ok = await controller.updatePackItemState(
        'p-1',
        WardrobePackState.returned,
      );

      expect(ok, isFalse);
      expect(controller.state.items.single.state, WardrobePackState.planned);
      expect(controller.state.pendingItemStateIds, isEmpty);
    });

    test('addPackItems appends rows at increasing positions', () async {
      final controller = await load(items: [_pack('p-0', position: 4)]);
      final positions = <int>[];
      var n = 0;
      when(
        () => repo.addPackItem(
          't-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final request =
            invocation.positionalArguments[1] as WardrobeAddPackItemRequest;
        positions.add(request.position);
        n++;
        return _pack(
          'new-$n',
          itemId: request.itemId,
          position: request.position,
        );
      });

      final added = await controller.addPackItems(['a', 'b']);

      expect(added, 2);
      expect(positions, [5, 6]);
      expect(controller.state.items.map((i) => i.itemId), [
        'item-p-0',
        'a',
        'b',
      ]);
    });

    test('addPackItems stops at the first failure and reports it', () async {
      final controller = await load();
      var calls = 0;
      when(
        () => repo.addPackItem(
          't-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        calls++;
        if (calls == 2) throw const ServerException(message: 'boom');
        return _pack('new-$calls');
      });

      final added = await controller.addPackItems(['a', 'b', 'c']);

      expect(added, 1);
      expect(calls, 2);
      expect(controller.state.items, hasLength(1));
      expect(controller.state.addItemError, isA<ServerException>());
    });

    test('a clean Check packing run hides the previous warnings', () async {
      final controller = await load(
        findings: [_finding('old', at: DateTime.utc(2026, 8, 1))],
      );
      expect(controller.state.activeFindings, hasLength(1));
      when(
        () => repo.evaluateWarnings(
          't-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeEvaluateTripResponse());
      // The ledger keeps the old row; current_findings is empty (WR36).
      when(
        () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripDetailResponse(
          trip: _trip(),
          findings: [_finding('old', at: DateTime.utc(2026, 8, 1))],
        ),
      );

      final count = await controller.evaluateWarnings();

      expect(count, 0);
      expect(controller.state.activeFindings, isEmpty);
    });

    test('dismissing hides the finding at once; failure keeps it', () async {
      final controller = await load(
        findings: [
          _finding('f-1', at: DateTime.utc(2026, 8, 1)),
          _finding(
            'f-2',
            at: DateTime.utc(2026, 8, 1),
            subject: 'No formal outfit',
          ),
        ],
      );
      when(
        () => repo.dismissFinding(
          't-1',
          const WardrobeDismissFindingRequest(findingId: 'f-1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeDismissFindingResponse());
      when(
        () => repo.dismissFinding(
          't-1',
          const WardrobeDismissFindingRequest(findingId: 'f-2'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'boom'));

      expect(await controller.dismissFinding('f-1'), isTrue);
      expect(await controller.dismissFinding('f-2'), isFalse);

      expect(controller.state.activeFindings.map((f) => f.id), ['f-2']);
      expect(controller.state.pendingDismissFindingIds, isEmpty);
    });

    test('updateTrip sends the full trip and refreshes the list', () async {
      container.listen(wardrobeTripsControllerProvider, (_, _) {});
      await container.read(wardrobeTripsControllerProvider.notifier).load();
      final controller = await load();
      when(
        () => repo.updateTrip(
          't-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _trip(destination: 'Rome'));
      final request = WardrobeTripWriteRequest(
        destination: 'Rome',
        startDate: DateTime.utc(2026, 8, 1),
        endDate: DateTime.utc(2026, 8, 5),
        weatherSnapshot: 'sunny',
      );

      final ok = await controller.updateTrip(request);

      expect(ok, isTrue);
      final sent =
          verify(
                () => repo.updateTrip(
                  't-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeTripWriteRequest;
      final json = sent.toJson();
      expect(json['start_date'], '2026-08-01');
      expect(json['end_date'], '2026-08-05');
      expect(json['weather_snapshot'], 'sunny');
      expect(controller.state.trip!.destination, 'Rome');
      expect(
        container
            .read(wardrobeTripsControllerProvider)
            .trips
            .single
            .destination,
        'Rome',
      );
    });

    test('a failed refresh keeps the loaded trip on screen', () async {
      final controller = await load();
      when(
        () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      await controller.refresh();

      expect(controller.state.status, WardrobeTripDetailStatus.loaded);
      expect(controller.state.trip, isNotNull);
      expect(controller.state.error, isA<NetworkException>());
    });
  });

  group('WardrobeTripsController', () {
    late _MockTripsRepository repo;
    late ProviderContainer container;

    setUp(() {
      repo = _MockTripsRepository();
      container = ProviderContainer(
        overrides: [wardrobeTripsRepositoryProvider.overrideWithValue(repo)],
      );
    });

    tearDown(() => container.dispose());

    test('deleting the last trip switches to the empty state', () async {
      when(
        () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => WardrobeTripsListResponse(trips: [_trip()]));
      when(
        () => repo.deleteTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeTripDeleteResponse(deleted: true, id: 't-1'),
      );
      container.listen(wardrobeTripsControllerProvider, (_, _) {});
      final controller = container.read(
        wardrobeTripsControllerProvider.notifier,
      );
      await controller.load();

      expect(await controller.deleteTrip('t-1'), isTrue);
      expect(
        container.read(wardrobeTripsControllerProvider).status,
        WardrobeTripsListStatus.empty,
      );
    });

    test('a failed pull-to-refresh keeps the list', () async {
      var fail = false;
      when(
        () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        if (fail) throw const NetworkException(message: 'offline');
        return WardrobeTripsListResponse(trips: [_trip()]);
      });
      container.listen(wardrobeTripsControllerProvider, (_, _) {});
      final controller = container.read(
        wardrobeTripsControllerProvider.notifier,
      );
      await controller.load();
      fail = true;

      await controller.refresh();

      final state = container.read(wardrobeTripsControllerProvider);
      expect(state.status, WardrobeTripsListStatus.loaded);
      expect(state.trips, hasLength(1));
      expect(state.error, isA<NetworkException>());
    });

    test('switching collection reloads the trips', () async {
      when(
        () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => WardrobeTripsListResponse(trips: [_trip()]));
      container.listen(wardrobeTripsControllerProvider, (_, _) {});
      await Future<void>.delayed(Duration.zero);

      container.read(activeGroupIdProvider.notifier).state = 'g-2';
      container.read(wardrobeTripsControllerProvider);
      await Future<void>.delayed(Duration.zero);

      verify(
        () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).called(2);
    });
  });

  group('Wishlist controllers', () {
    late _MockWishlistRepository repo;
    late ProviderContainer container;

    setUp(() {
      repo = _MockWishlistRepository();
      container = ProviderContainer(
        overrides: [wardrobeWishlistRepositoryProvider.overrideWithValue(repo)],
      );
      when(
        () => repo.fetchWishlist(
          includeFulfilled: any(named: 'includeFulfilled'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            WardrobeWishlistListResponse(items: [_wish('w-1'), _wish('w-2')]),
      );
      when(
        () => repo.fetchWishlistItem(
          'w-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeWishlistDetailResponse(item: _wish('w-1')),
      );
      when(
        () => repo.fetchAdvice('w-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
    });

    tearDown(() => container.dispose());

    Future<WardrobeWishlistDetailController> loadBoth() async {
      container.listen(wardrobeWishlistControllerProvider, (_, _) {});
      await container.read(wardrobeWishlistControllerProvider.notifier).load();
      container.listen(
        wardrobeWishlistDetailControllerProvider('w-1'),
        (_, _) {},
      );
      final controller = container.read(
        wardrobeWishlistDetailControllerProvider('w-1').notifier,
      );
      await controller.load();
      return controller;
    }

    test('updateItem sends the full item and updates the list', () async {
      final controller = await loadBoth();
      when(
        () => repo.updateWishlistItem(
          'w-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _wish('w-1').copyWith(product: 'Trench'));

      final ok = await controller.updateItem(
        const WardrobeWishlistWriteRequest(
          product: 'Trench',
          targetPriceMinor: 4990,
          currency: 'GBP',
          priority: WardrobeWishlistPriority.high,
        ),
      );

      expect(ok, isTrue);
      final sent =
          verify(
                () => repo.updateWishlistItem(
                  'w-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeWishlistWriteRequest;
      final json = sent.toJson();
      expect(json['target_price_minor'], 4990);
      expect(json['currency'], 'GBP');
      expect(json['priority'], 'high');
      expect(json['availability'], 'in_stock');
      final list = container.read(wardrobeWishlistControllerProvider);
      expect(list.items.firstWhere((i) => i.id == 'w-1').product, 'Trench');
    });

    test(
      'fulfilling drops the item from a list without fulfilled items',
      () async {
        final controller = await loadBoth();
        when(
          () => repo.markFulfilled(
            'w-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => _wish('w-1', fulfilledAt: DateTime.utc(2026, 6, 1)),
        );

        expect(await controller.fulfillItem('item-1'), isTrue);

        final list = container.read(wardrobeWishlistControllerProvider);
        expect(list.items.map((i) => i.id), ['w-2']);
        expect(list.status, WardrobeWishlistStatus.loaded);
      },
    );

    test('deleteItem removes the item from the list', () async {
      final controller = await loadBoth();
      when(
        () => repo.deleteWishlistItem(
          'w-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            const WardrobeWishlistDeleteResponse(deleted: true, id: 'w-1'),
      );

      expect(await controller.deleteItem(), isTrue);

      expect(
        container
            .read(wardrobeWishlistControllerProvider)
            .items
            .map((i) => i.id),
        ['w-2'],
      );
    });

    test('upsertItem keeps fulfilled items when they are shown', () async {
      container.listen(wardrobeWishlistControllerProvider, (_, _) {});
      final list = container.read(wardrobeWishlistControllerProvider.notifier);
      await list.setIncludeFulfilled(true);

      list.upsertItem(_wish('w-1', fulfilledAt: DateTime.utc(2026, 6, 1)));

      final state = container.read(wardrobeWishlistControllerProvider);
      expect(state.items.map((i) => i.id), ['w-1', 'w-2']);
      expect(state.items.first.fulfilledAt, isNotNull);
    });

    test('removing the last item switches to the empty state', () async {
      container.listen(wardrobeWishlistControllerProvider, (_, _) {});
      final list = container.read(wardrobeWishlistControllerProvider.notifier);
      await list.load();

      list
        ..removeLocally('w-1')
        ..removeLocally('w-2');

      expect(
        container.read(wardrobeWishlistControllerProvider).status,
        WardrobeWishlistStatus.empty,
      );
    });
  });
}
