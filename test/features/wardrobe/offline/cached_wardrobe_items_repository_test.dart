// Wave 7 offline: cached reads + queued writes on
// `CachedWardrobeItemsRepository`. See
// `test/features/wardrobe/fixtures/contracts/outbox.md` for why only a
// connection that never reached the server is queued (a send/receive
// timeout is ambiguous — the request may have already landed, and no
// Wardrobe mutation endpoint is idempotent server-side).

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/wardrobe/data/cached_wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_offline_exceptions.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeItemsRepository extends Mock
    implements WardrobeItemsRepository {}

WardrobeItem _item(String id) => WardrobeItem(
  id: id,
  groupId: 'g',
  name: 'Navy blazer',
  attributes: const WardrobeItemAttributes(wardrobeType: 'clothing'),
);

NetworkException _networkFailure(DioExceptionType type) => NetworkException(
  message: 'Unable to connect. Please try again.',
  details: DioException(
    requestOptions: RequestOptions(path: '/wardrobe/items'),
    type: type,
  ),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
    registerFallbackValue(const WardrobeMoveRequest(pseudoLocation: 'none'));
    registerFallbackValue(
      const WardrobeStatusChangeRequest(newStatus: 'in_use'),
    );
    registerFallbackValue(const WardrobeWearRequest());
  });

  late _MockWardrobeItemsRepository inner;
  late AppDatabase db;
  late OutboxController outbox;
  late PendingSyncRegistry registry;
  late int? groupId;
  late CachedWardrobeItemsRepository repo;

  setUp(() {
    inner = _MockWardrobeItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    outbox = OutboxController(db: db, activeGroupId: () => groupId);
    registry = PendingSyncRegistry();
    groupId = 1;
    repo = CachedWardrobeItemsRepository(
      inner: inner,
      dio: Dio(),
      db: db,
      activeGroupId: () => groupId,
      outbox: outbox,
      pendingSyncRegistry: registry,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('cached reads', () {
    test('fetchItems falls back to cache on a connection failure', () async {
      when(
        () => inner.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_item('item-1')]);
      final first = await repo.fetchItems();
      expect(first, hasLength(1));

      when(
        () => inner.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      final second = await repo.fetchItems();
      expect(second.single.id, 'item-1');
    });

    test('fetchItems rethrows when no cache exists yet', () async {
      when(
        () => inner.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      expect(() => repo.fetchItems(), throwsA(isA<NetworkException>()));
    });

    test('cache is group-isolated', () async {
      when(
        () => inner.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_item('item-1')]);
      await repo.fetchItems();

      groupId = 2;
      when(
        () => inner.fetchItems(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      expect(() => repo.fetchItems(), throwsA(isA<NetworkException>()));
    });

    test('fetchItem falls back to cache on a connection failure', () async {
      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _item('item-1'));
      await repo.fetchItem('item-1');

      when(
        () => inner.fetchItem('item-1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      final cached = await repo.fetchItem('item-1');
      expect(cached.id, 'item-1');
    });
  });

  group('queued writes', () {
    test(
      'logWear queues to the outbox and throws WardrobeQueuedOfflineException '
      'when the connection never reached the server',
      () async {
        when(
          () => inner.logWear(
            'item-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(_networkFailure(DioExceptionType.connectionError));

        await expectLater(
          repo.logWear('item-1', const WardrobeWearRequest()),
          throwsA(isA<WardrobeQueuedOfflineException>()),
        );

        final pending = await outbox.pendingForActiveGroup();
        expect(pending, hasLength(1));
        expect(pending.single.entityType, 'wardrobe_item');
        expect(pending.single.payload['kind'], 'wear');
        expect(pending.single.payload['id'], 'item-1');
        expect(registry.isPending('item-1'), isTrue);
      },
    );

    test(
      'logWear does NOT queue an ambiguous send/receive timeout — it '
      'rethrows the plain NetworkException unchanged',
      () async {
        when(
          () => inner.logWear(
            'item-1',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(_networkFailure(DioExceptionType.receiveTimeout));

        await expectLater(
          repo.logWear('item-1', const WardrobeWearRequest()),
          throwsA(
            allOf(isA<NetworkException>(), isNot(isA<WardrobeQueuedOfflineException>())),
          ),
        );

        expect(await outbox.pendingForActiveGroup(), isEmpty);
        expect(registry.isPending('item-1'), isFalse);
      },
    );

    test('moveItem queues with kind "move"', () async {
      when(
        () => inner.moveItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_networkFailure(DioExceptionType.connectionTimeout));

      await expectLater(
        repo.moveItem(
          'item-1',
          const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
        ),
        throwsA(isA<WardrobeQueuedOfflineException>()),
      );

      final pending = await outbox.pendingForActiveGroup();
      expect(pending.single.payload['kind'], 'move');
    });

    test('changeStatus queues with kind "status"', () async {
      when(
        () => inner.changeStatus(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      await expectLater(
        repo.changeStatus(
          'item-1',
          const WardrobeStatusChangeRequest(newStatus: 'in_laundry'),
        ),
        throwsA(isA<WardrobeQueuedOfflineException>()),
      );

      final pending = await outbox.pendingForActiveGroup();
      expect(pending.single.payload['kind'], 'status');
    });

    test('updateItem queues with kind "update"', () async {
      when(
        () => inner.updateItem(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_networkFailure(DioExceptionType.connectionError));

      await expectLater(
        repo.updateItem(
          'item-1',
          const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
        ),
        throwsA(isA<WardrobeQueuedOfflineException>()),
      );

      final pending = await outbox.pendingForActiveGroup();
      expect(pending.single.payload['kind'], 'update');
    });

    test('a mutation that succeeds is never queued', () async {
      when(
        () => inner.logWear(
          'item-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const WardrobeLogWearResult(idempotent: false));

      await repo.logWear('item-1', const WardrobeWearRequest());

      expect(await outbox.pendingForActiveGroup(), isEmpty);
    });
  });
}
