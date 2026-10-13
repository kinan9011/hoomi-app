// Controller unit tests for Phase 5:
// Trips, Wishlist, Resale, and Dedup.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_dedup_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_resale_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trip_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trips_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_wishlist_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_wishlist_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_dedup_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:mocktail/mocktail.dart';

class MockTripsRepository extends Mock implements WardrobeTripsRepository {}

class MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

class MockResaleRepository extends Mock implements WardrobeResaleRepository {}

class MockDedupRepository extends Mock implements WardrobeDedupRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      WardrobeTripWriteRequest(
        destination: 'Fallback',
        startDate: DateTime.utc(2026, 1, 1),
        endDate: DateTime.utc(2026, 1, 2),
      ),
    );
    registerFallbackValue(const WardrobeAddPackItemRequest(itemId: 'fallback'));
    registerFallbackValue(
      const WardrobeUpdatePackItemStateRequest(state: 'planned'),
    );
    registerFallbackValue(
      const WardrobeWishlistWriteRequest(product: 'fallback'),
    );
    registerFallbackValue(
      const WardrobeWishlistFulfillRequest(sourceItemId: 'fallback'),
    );
    registerFallbackValue(
      const WardrobeAddPriceEventRequest(
        priceMinor: 1000,
        currency: 'EUR',
        source: 'manual',
      ),
    );
    registerFallbackValue(
      const WardrobeResaleCreateListingRequest(
        title: 'fallback',
        initialAskingPriceMinor: 1000,
      ),
    );
    registerFallbackValue(const WardrobeResaleUpdateListingRequest());
    registerFallbackValue(
      const WardrobeResaleAddPhotoRequest(photoMetaId: 'fallback'),
    );
    registerFallbackValue(
      const WardrobeResaleReducePriceRequest(
        newAskingPriceMinor: 1000,
        reason: 'drop',
      ),
    );
    registerFallbackValue(
      const WardrobeResaleMarkSoldRequest(salePriceMinor: 1000),
    );
    registerFallbackValue(
      const WardrobeDedupCompareRequest(itemId: 'fallback'),
    );
    registerFallbackValue(
      const WardrobeDedupDismissRequest(
        sourceItemId: 'fallback',
        candidateItemId: 'candidate',
      ),
    );
  });

  group('WardrobeTripsController', () {
    late MockTripsRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockTripsRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeTripsRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('loads trips successfully', () async {
      when(
        () => mockRepo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripsListResponse(
          trips: [
            WardrobeTrip(
              id: 't-1',
              groupId: 'g-1',
              destination: 'Berlin',
              startDate: DateTime.utc(2026, 6, 1),
              endDate: DateTime.utc(2026, 6, 5),
              createdAt: DateTime.utc(2026, 6, 1),
              updatedAt: DateTime.utc(2026, 6, 1),
            ),
          ],
        ),
      );

      final controller = container.read(
        wardrobeTripsControllerProvider.notifier,
      );
      await controller.refresh();

      final state = container.read(wardrobeTripsControllerProvider);
      expect(state.status, WardrobeTripsListStatus.loaded);
      expect(state.trips.length, 1);
      expect(state.trips.first.destination, 'Berlin');
    });

    test('createTrip sets createStatus and adds to list', () async {
      when(
        () => mockRepo.fetchTrips(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const WardrobeTripsListResponse(trips: []));
      when(
        () =>
            mockRepo.createTrip(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTrip(
          id: 't-2',
          groupId: 'g-1',
          destination: 'Paris',
          startDate: DateTime.utc(2026, 7, 1),
          endDate: DateTime.utc(2026, 7, 5),
          createdAt: DateTime.utc(2026, 7, 1),
          updatedAt: DateTime.utc(2026, 7, 1),
        ),
      );

      final controller = container.read(
        wardrobeTripsControllerProvider.notifier,
      );
      final id = await controller.createTrip(
        WardrobeTripWriteRequest(
          destination: 'Paris',
          startDate: DateTime.utc(2026, 7, 1),
          endDate: DateTime.utc(2026, 7, 5),
        ),
      );

      expect(id, 't-2');
      final state = container.read(wardrobeTripsControllerProvider);
      expect(state.createStatus, WardrobeMutationStatus.success);
    });
  });

  group('WardrobeTripDetailController', () {
    late MockTripsRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockTripsRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeTripsRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('addPackItem updates items in state', () async {
      final initialTrip = WardrobeTrip(
        id: 't-1',
        groupId: 'g-1',
        destination: 'Vienna',
        startDate: DateTime.utc(2026, 8, 1),
        endDate: DateTime.utc(2026, 8, 5),
        createdAt: DateTime.utc(2026, 8, 1),
        updatedAt: DateTime.utc(2026, 8, 1),
      );

      when(
        () => mockRepo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripDetailResponse(
          trip: initialTrip,
          items: const [],
          findings: const [],
        ),
      );
      when(
        () => mockRepo.addPackItem(
          't-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobePackListItem(
          id: 'p-1',
          tripId: 't-1',
          itemId: 'item-9',
          state: 'planned',
          source: 'manual',
        ),
      );

      final controller = container.read(
        wardrobeTripDetailControllerProvider('t-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.addPackItem(
        const WardrobeAddPackItemRequest(itemId: 'item-9'),
      );
      expect(ok, isTrue);

      final state = container.read(wardrobeTripDetailControllerProvider('t-1'));
      expect(state.items.length, 1);
      expect(state.items.first.itemId, 'item-9');
    });

    test('evaluateWarnings updates findings in state', () async {
      final initialTrip = WardrobeTrip(
        id: 't-1',
        groupId: 'g-1',
        destination: 'Vienna',
        startDate: DateTime.utc(2026, 8, 1),
        endDate: DateTime.utc(2026, 8, 5),
        createdAt: DateTime.utc(2026, 8, 1),
        updatedAt: DateTime.utc(2026, 8, 1),
      );

      when(
        () => mockRepo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTripDetailResponse(
          trip: initialTrip,
          items: const [],
          findings: const [],
        ),
      );
      when(
        () => mockRepo.evaluateWarnings(
          't-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeEvaluateTripResponse(
          findings: [
            WardrobeRuleFinding(
              severity: 'warning',
              ruleId: 'weather_mismatch',
              subjectSummary: 'Walking shoes recommended',
            ),
          ],
        ),
      );

      final controller = container.read(
        wardrobeTripDetailControllerProvider('t-1').notifier,
      );
      await controller.refresh();

      final count = await controller.evaluateWarnings();
      expect(count, 1);
    });
  });

  group('WardrobeWishlistController', () {
    late MockWishlistRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockWishlistRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeWishlistRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('loads wishlist items and filters', () async {
      when(
        () => mockRepo.fetchWishlist(
          includeFulfilled: false,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeWishlistListResponse(
          items: [
            WardrobeWishlistItem(
              id: 'w-1',
              groupId: 'g-1',
              product: 'Silk Tie',
              priority: 'low',
              createdAt: DateTime.utc(2026, 5, 1),
              updatedAt: DateTime.utc(2026, 5, 1),
            ),
          ],
        ),
      );

      final controller = container.read(
        wardrobeWishlistControllerProvider.notifier,
      );
      await controller.refresh();

      final state = container.read(wardrobeWishlistControllerProvider);
      expect(state.status, WardrobeWishlistStatus.loaded);
      expect(state.items.length, 1);
      expect(state.items.first.product, 'Silk Tie');
    });
  });

  group('WardrobeWishlistDetailController', () {
    late MockWishlistRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockWishlistRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeWishlistRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('fulfillItem marks item fulfilled', () async {
      final initialItem = WardrobeWishlistItem(
        id: 'w-1',
        groupId: 'g-1',
        product: 'Overcoat',
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
      );

      when(
        () => mockRepo.fetchWishlistItem(
          'w-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeWishlistDetailResponse(
          item: initialItem,
          priceLog: const [],
          advice: const [],
        ),
      );
      when(
        () => mockRepo.markFulfilled(
          'w-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => initialItem.copyWith(
          fulfilledAt: DateTime.utc(2026, 5, 2),
          sourceFulfillmentItemId: 'item-88',
        ),
      );

      final controller = container.read(
        wardrobeWishlistDetailControllerProvider('w-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.fulfillItem('item-88');
      expect(ok, isTrue);

      final state = container.read(
        wardrobeWishlistDetailControllerProvider('w-1'),
      );
      expect(state.item?.fulfilledAt, isNotNull);
      expect(state.item?.sourceFulfillmentItemId, 'item-88');
    });

    test(
      'addPriceEvent keeps the price log oldest-first and refetches advice',
      () async {
        final initialItem = WardrobeWishlistItem(
          id: 'w-1',
          groupId: 'g-1',
          product: 'Overcoat',
          createdAt: DateTime.utc(2026, 5, 1),
          updatedAt: DateTime.utc(2026, 5, 1),
        );
        final oldEvent = WardrobePriceEvent(
          id: 'pe-1',
          wishlistItemId: 'w-1',
          priceMinor: 12000,
          currency: 'EUR',
          source: 'manual',
          observedAt: DateTime.utc(2026, 5, 1),
        );
        final newEvent = WardrobePriceEvent(
          id: 'pe-2',
          wishlistItemId: 'w-1',
          priceMinor: 9000,
          currency: 'EUR',
          source: 'manual',
          observedAt: DateTime.utc(2026, 5, 10),
        );

        when(
          () => mockRepo.fetchWishlistItem(
            'w-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => WardrobeWishlistDetailResponse(
            item: initialItem,
            priceLog: [oldEvent],
            advice: const [],
          ),
        );
        when(
          () => mockRepo.addPriceEvent(
            'w-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => newEvent);
        when(
          () => mockRepo.fetchAdvice(
            'w-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeWishlistAdviceResponse(
            advice: [
              WardrobeRuleFinding(
                severity: 'warning',
                subjectSummary: 'Price dropped below target',
              ),
            ],
          ),
        );

        // autoDispose tears the controller down as soon as nothing is
        // listening — the `await Future.delayed` below (for the
        // fire-and-forget _refetchAdvice call) is enough of a gap for that
        // to happen, so hold a keep-alive listener for the test's duration.
        container.listen(
          wardrobeWishlistDetailControllerProvider('w-1'),
          (_, _) {},
        );
        final controller = container.read(
          wardrobeWishlistDetailControllerProvider('w-1').notifier,
        );
        await controller.refresh();

        final ok = await controller.addPriceEvent(
          const WardrobeAddPriceEventRequest(
            priceMinor: 9000,
            currency: 'EUR',
            source: 'manual',
          ),
        );
        expect(ok, isTrue);

        // _refetchAdvice is fire-and-forget (unawaited) — let it settle.
        await Future<void>.delayed(Duration.zero);

        // Read via the held controller, not another container.read() — the
        // provider is autoDispose and the extra await above is enough of a
        // gap for it to tear down and recreate between reads otherwise.
        final state = controller.state;
        expect(
          state.priceEvents.map((e) => e.id),
          ['pe-1', 'pe-2'],
          reason: 'oldest (May 1) before newest (May 10)',
        );
        expect(
          state.advice.single.subjectSummary,
          'Price dropped below target',
        );
      },
    );
  });

  group('WardrobeResaleController', () {
    late MockResaleRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockResaleRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeResaleRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('markSold surfaces below-floor warning when not forced', () async {
      final listing = WardrobeResaleListing(
        id: 'r-1',
        itemId: 'item-1',
        groupId: 'g-1',
        title: 'Leather Jacket',
        status: 'listed',
        minPriceMinor: 10000,
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
      );

      when(
        () => mockRepo.fetchListing(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeResaleGetListingResponse(
          listing: listing,
          priceHistory: const [],
        ),
      );
      when(
        () => mockRepo.markSold(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeResaleMarkSoldResponse(
          listing: listing,
          warnings: const [
            WardrobeResaleWarning(
              code: 'below_floor',
              message: 'Net proceeds below floor',
              netMinor: 8000,
              minMinor: 10000,
            ),
          ],
        ),
      );

      final controller = container.read(
        wardrobeResaleControllerProvider('item-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.markSold(
        const WardrobeResaleMarkSoldRequest(
          salePriceMinor: 9000,
          feesMinor: 1000,
          forceSell: false,
        ),
      );

      expect(ok, isFalse);
      final state = container.read(wardrobeResaleControllerProvider('item-1'));
      expect(state.pendingWarning, isNotNull);
      expect(state.pendingWarning?.code, 'below_floor');
    });

    test('markSold succeeds with forceSell true', () async {
      final listing = WardrobeResaleListing(
        id: 'r-1',
        itemId: 'item-1',
        groupId: 'g-1',
        title: 'Leather Jacket',
        status: 'listed',
        minPriceMinor: 10000,
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
      );

      when(
        () => mockRepo.fetchListing(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeResaleGetListingResponse(
          listing: listing,
          priceHistory: const [],
        ),
      );
      when(
        () => mockRepo.markSold(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeResaleMarkSoldResponse(
          listing: listing.copyWith(status: 'sold'),
          warnings: const [],
        ),
      );

      final controller = container.read(
        wardrobeResaleControllerProvider('item-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.markSold(
        const WardrobeResaleMarkSoldRequest(
          salePriceMinor: 9000,
          feesMinor: 1000,
          forceSell: true,
        ),
      );

      expect(ok, isTrue);
      final state = container.read(wardrobeResaleControllerProvider('item-1'));
      expect(state.listing?.status, 'sold');
      expect(state.pendingWarning, isNull);
    });

    test('addPhoto posts photoMetaId and reports success', () async {
      when(
        () => mockRepo.fetchListing(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeResaleGetListingResponse(priceHistory: []),
      );
      when(
        () => mockRepo.addPhoto(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => true);

      final controller = container.read(
        wardrobeResaleControllerProvider('item-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.addPhoto('photo-1');

      expect(ok, isTrue);
      final sent =
          verify(
                () => mockRepo.addPhoto(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeResaleAddPhotoRequest;
      expect(sent.photoMetaId, 'photo-1');
      expect(
        container
            .read(wardrobeResaleControllerProvider('item-1'))
            .addPhotoStatus,
        WardrobeMutationStatus.success,
      );
    });

    test('removePhoto reports failure without throwing', () async {
      when(
        () => mockRepo.fetchListing(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeResaleGetListingResponse(priceHistory: []),
      );
      when(
        () => mockRepo.removePhoto(
          'item-1',
          'photo-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      final controller = container.read(
        wardrobeResaleControllerProvider('item-1').notifier,
      );
      await controller.refresh();

      final ok = await controller.removePhoto('photo-1');

      expect(ok, isFalse);
      expect(
        container
            .read(wardrobeResaleControllerProvider('item-1'))
            .removePhotoStatus,
        WardrobeMutationStatus.failure,
      );
    });
  });

  group('WardrobeDedupController', () {
    late MockDedupRepository mockRepo;
    late ProviderContainer container;

    setUp(() {
      mockRepo = MockDedupRepository();
      container = ProviderContainer(
        overrides: [
          wardrobeDedupRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );
    });

    tearDown(() => container.dispose());

    test('compare loads duplicate matches', () async {
      when(
        () => mockRepo.compare(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          WardrobeDedupMatch(
            candidateId: 'item-2',
            candidateName: 'Navy Blazer',
            signalKind: 'exact',
            detectedAt: DateTime.utc(2026, 5, 1),
          ),
        ],
      );

      final controller = container.read(
        wardrobeDedupCompareControllerProvider('item-1').notifier,
      );
      await controller.compare();

      final state = container.read(
        wardrobeDedupCompareControllerProvider('item-1'),
      );
      expect(state.status, WardrobeDedupCompareStatus.loaded);
      expect(state.matches.length, 1);
      expect(state.matches.first.candidateName, 'Navy Blazer');
    });

    test('dismissMatch marks candidate dismissed in state', () async {
      when(
        () => mockRepo.compare(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          WardrobeDedupMatch(
            candidateId: 'item-2',
            candidateName: 'Navy Blazer',
            signalKind: 'exact',
            isDismissed: false,
            detectedAt: DateTime.utc(2026, 5, 1),
          ),
        ],
      );
      when(
        () => mockRepo.dismiss(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => true);

      final controller = container.read(
        wardrobeDedupCompareControllerProvider('item-1').notifier,
      );
      await controller.compare();

      final ok = await controller.dismissMatch(candidateItemId: 'item-2');
      expect(ok, isTrue);

      final state = container.read(
        wardrobeDedupCompareControllerProvider('item-1'),
      );
      expect(state.matches.first.isDismissed, isTrue);
    });
  });
}
