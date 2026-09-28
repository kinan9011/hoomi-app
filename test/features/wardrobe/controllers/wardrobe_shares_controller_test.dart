// Unit tests for WardrobeSharesController: load/create/revoke.

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_shares_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;
  late WardrobeSharesController controller;

  setUpAll(() {
    registerFallbackValue(
      WardrobeShareCreateRequest(
        itemIds: const [],
        recipientLabel: '',
        policy: WardrobeSharePolicy.strict(),
      ),
    );
  });

  setUp(() {
    repository = _MockTransferRepository();
    controller = WardrobeSharesController(
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  test('load populates shares from the repository', () async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );

    await controller.load();

    expect(controller.state.shares.single.recipientLabel, 'Mom');
    expect(controller.state.loading, isFalse);
  });

  test(
    'createShare sends a strict policy except redact_exact_timestamps',
    () async {
      when(
        () => repository.createShare(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      );

      final token = await controller.createShare(
        itemIds: const ['item-1'],
        recipientLabel: 'Mom',
        showDateAdded: true,
      );

      expect(token, 'tok-1');
      final captured =
          verify(
                () => repository.createShare(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeShareCreateRequest;
      expect(captured.itemIds, ['item-1']);
      expect(captured.recipientLabel, 'Mom');
      expect(
        captured.policy.redactExactTimestamps,
        isFalse,
        reason: 'showDateAdded=true',
      );
      expect(captured.policy.redactPurchase, isTrue);
      expect(captured.policy.redactPrivatePhotos, isTrue);
      expect(captured.policy.redactInternalNotes, isTrue);
      expect(captured.policy.redactAiSuggestions, isTrue);
      expect(captured.policy.redactSellData, isTrue);
      expect(captured.policy.redactLendData, isTrue);
    },
  );

  test(
    'createShare defaults redact_exact_timestamps true when showDateAdded is false',
    () async {
      when(
        () => repository.createShare(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      );

      await controller.createShare(
        itemIds: const ['item-1'],
        recipientLabel: 'Mom',
      );

      final captured =
          verify(
                () => repository.createShare(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeShareCreateRequest;
      expect(captured.policy.redactExactTimestamps, isTrue);
    },
  );

  test('revokeShare marks the matching share revoked locally', () async {
    controller = WardrobeSharesController(
      repository: repository,
      cancelToken: CancelToken(),
    );
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );
    await controller.load();
    when(
      () => repository.revokeShare(
        'share-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    final ok = await controller.revokeShare('share-1');

    expect(ok, isTrue);
    expect(controller.state.shares.single.isRevoked, isTrue);
  });
}
