// Resale backend fixes: a second create is 409 (WR18) and a draft or
// delisted listing can be moved to listed (WR19).

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_resale_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_resale_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockResaleRepository extends Mock implements WardrobeResaleRepository {}

WardrobeResaleListing _listing(String status) => WardrobeResaleListing(
  id: 'r-1',
  itemId: 'item-1',
  groupId: 'g-1',
  title: 'Leather Jacket',
  status: status,
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 1),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeResaleCreateListingRequest(
        title: 'x',
        initialAskingPriceMinor: 1,
      ),
    );
    registerFallbackValue(const WardrobeResaleUpdateListingRequest());
  });

  late _MockResaleRepository repo;
  late ProviderContainer container;

  setUp(() {
    repo = _MockResaleRepository();
    container = ProviderContainer(
      overrides: [wardrobeResaleRepositoryProvider.overrideWithValue(repo)],
    );
  });

  tearDown(() => container.dispose());

  WardrobeResaleController controller() =>
      container.read(wardrobeResaleControllerProvider('item-1').notifier);

  WardrobeResaleState state() =>
      container.read(wardrobeResaleControllerProvider('item-1'));

  test('a 409 on create reloads the existing listing (WR18)', () async {
    // Another device created the listing after this screen loaded.
    var exists = false;
    when(
      () => repo.fetchListing('item-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeResaleGetListingResponse(
        listing: exists ? _listing('listed') : null,
      ),
    );
    when(
      () => repo.createListing(
        'item-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      exists = true;
      throw const ConflictException(message: 'listing exists');
    });

    await controller().refresh();
    expect(state().listing, isNull);

    final ok = await controller().createListing(
      const WardrobeResaleCreateListingRequest(
        title: 'Jacket',
        initialAskingPriceMinor: 5000,
      ),
    );

    expect(ok, isFalse);
    expect(state().createError, isA<ConflictException>());
    expect(state().listing?.status, 'listed');
  });

  test(
    'relist sends status "listed" only and stores the result (WR19)',
    () async {
      when(
        () =>
            repo.fetchListing('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async =>
            WardrobeResaleGetListingResponse(listing: _listing('delisted')),
      );
      when(
        () => repo.updateListing(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _listing('listed'));

      await controller().refresh();
      final ok = await controller().relist();

      expect(ok, isTrue);
      expect(state().listing?.status, 'listed');
      final request =
          verify(
                () => repo.updateListing(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeResaleUpdateListingRequest;
      expect(request.toJson()['status'], 'listed');
    },
  );

  test('an update without a status omits the key (no accidental relist)', () {
    final json = const WardrobeResaleUpdateListingRequest(
      title: 'New',
    ).toJson();
    expect(json.containsKey('status'), isFalse);
  });
}
