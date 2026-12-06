// Unit tests for WardrobeSharesController: load/create/revoke.

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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
      expect(captured.policy.redactInternalNotes, isTrue);
    },
  );

  test('createShare(showDescription: true) clears redact_internal_notes '
      'only (WR54)', () async {
    when(
      () =>
          repository.createShare(any(), cancelToken: any(named: 'cancelToken')),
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
      showDescription: true,
    );

    final captured =
        verify(
              () => repository.createShare(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeShareCreateRequest;
    expect(captured.policy.redactInternalNotes, isFalse);
    expect(captured.policy.redactExactTimestamps, isTrue);
    expect(captured.policy.redactPurchase, isTrue);
  });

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

  group('failures never replace the loaded list', () {
    const share = WardrobeShare(
      id: 'share-1',
      shareToken: 'tok-1',
      recipientLabel: 'Mom',
      createdAt: '2026-09-28T10:00:00Z',
    );

    setUp(() async {
      controller = WardrobeSharesController(
        repository: repository,
        cancelToken: CancelToken(),
      );
      when(
        () => repository.listShares(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const [share]);
      await controller.load();
    });

    test('a failed revoke returns false and keeps error null', () async {
      when(
        () => repository.revokeShare(
          'share-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'boom'));

      final ok = await controller.revokeShare('share-1');

      expect(ok, isFalse);
      expect(controller.state.error, isNull);
      expect(controller.state.shares.single.isRevoked, isFalse);
    });

    test('a 404 on revoke reloads the list (gone on another device)', () async {
      when(
        () => repository.revokeShare(
          'share-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NotFoundException(message: 'gone'));

      await controller.revokeShare('share-1');

      verify(
        () => repository.listShares(cancelToken: any(named: 'cancelToken')),
      ).called(2);
    });

    test('a failed create keeps error null and returns null', () async {
      when(
        () => repository.createShare(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ValidationException(message: 'bad'));

      final token = await controller.createShare(
        itemIds: const ['item-1'],
        recipientLabel: 'Mom',
      );

      expect(token, isNull);
      expect(controller.state.error, isNull);
      expect(controller.state.shares, hasLength(1));
    });

    test('expiresAt is sent as UTC RFC 3339', () async {
      when(
        () => repository.createShare(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => share);
      final local = DateTime(2030, 1, 15, 23, 59, 59);

      await controller.createShare(
        itemIds: const ['item-1'],
        recipientLabel: 'Mom',
        expiresAt: local,
      );

      final captured =
          verify(
                () => repository.createShare(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeShareCreateRequest;
      expect(captured.expiresAt, local.toUtc().toIso8601String());
      expect(captured.expiresAt, endsWith('Z'));
    });
  });
}
