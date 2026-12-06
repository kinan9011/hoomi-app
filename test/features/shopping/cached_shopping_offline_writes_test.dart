import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/client_id_generator.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/features/shopping/data/cached_shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

NetworkException _offline() => NetworkException(
  message: 'offline',
  details: DioException.connectionError(
    requestOptions: RequestOptions(path: '/x'),
    reason: 'offline',
  ),
);

ShoppingItemOut _item(
  String id, {
  bool checked = false,
  String name = 'Milk',
}) => ShoppingItemOut(
  id: id,
  name: name,
  quantity: 1,
  unit: 'pcs',
  checked: checked,
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const ShoppingItemCreate(name: 'fb', quantity: 1, unit: 'pcs'),
    );
    registerFallbackValue(const ShoppingItemUpdate());
  });

  late _MockShoppingRepository inner;
  late AppDatabase db;
  late OutboxController outbox;
  late CachedShoppingRepository repo;

  setUp(() async {
    inner = _MockShoppingRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(db: db, activeGroupId: () => 1);
    repo = CachedShoppingRepository(
      inner: inner,
      db: db,
      activeGroupId: () => 1,
      outbox: outbox,
      clock: () => DateTime(2026, 11, 15, 12),
    );
    // Prime the cache the way opening the list online does.
    when(
      () => inner.fetchItems(
        'L',
        storeId: any(named: 'storeId'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_item('a'), _item('b', name: 'Eggs')]);
    await repo.fetchItems('L');
    // From here on the server is unreachable.
    when(
      () => inner.fetchItems(
        'L',
        storeId: any(named: 'storeId'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(_offline());
  });

  Future<List<ShoppingItemOut>> offlineItems() => repo.fetchItems('L');

  test('offline check-off is queued, shown, and survives a reload', () async {
    when(
      () => inner.toggleItem(
        'L',
        'a',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(_offline());

    final result = await repo.toggleItem('L', 'a', checked: true);

    expect(result.checked, isTrue);
    expect((await offlineItems()).firstWhere((i) => i.id == 'a').checked, true);
    final pending = await outbox.pendingForActiveGroup();
    expect(pending, hasLength(1));
    expect(pending.single.entityType, 'shopping_item');
    expect(pending.single.payload['checked'], true);
    expect(pending.single.payload['kind'], 'toggle');
  });

  test('a blind toggle becomes an explicit target', () async {
    when(
      () => inner.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(_offline());

    await repo.toggleItem('L', 'a');

    final pending = await outbox.pendingForActiveGroup();
    expect(pending.single.payload['checked'], true);
  });

  test('online toggle keeps the rest of the cache (no wipe)', () async {
    when(
      () => inner.toggleItem(
        'L',
        'a',
        checked: true,
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _item('a', checked: true));

    await repo.toggleItem('L', 'a', checked: true);

    final items = await offlineItems();
    expect(items.map((i) => i.id), ['a', 'b']);
    expect(items.first.checked, isTrue);
    expect(await outbox.pendingForActiveGroup(), isEmpty);
  });

  test(
    'offline add shows a client-id placeholder and queues a create',
    () async {
      when(
        () => inner.addItem('L', any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_offline());

      final created = await repo.addItem(
        'L',
        const ShoppingItemCreate(name: 'Bread', quantity: 2, unit: 'pcs'),
      );

      expect(ClientIdGenerator.isClientId(created.id), isTrue);
      expect((await offlineItems()).map((i) => i.name), contains('Bread'));
      final pending = await outbox.pendingForActiveGroup();
      expect(pending.single.entityId, created.id);
      expect(pending.single.payload['listId'], 'L');
    },
  );

  test(
    'offline delete hides the item; deleting a never-synced add drops it',
    () async {
      when(
        () => inner.deleteItem(
          'L',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_offline());
      when(
        () => inner.addItem('L', any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(_offline());

      await repo.deleteItem('L', 'b');
      expect((await offlineItems()).map((i) => i.id), ['a']);
      expect(
        (await outbox.pendingForActiveGroup()).single.operation.value,
        'delete',
      );

      final created = await repo.addItem(
        'L',
        const ShoppingItemCreate(name: 'Bread', quantity: 1, unit: 'pcs'),
      );
      await repo.deleteItem('L', created.id);
      // Only the earlier delete of 'b' is left; the add + its delete cancelled.
      final pending = await outbox.pendingForActiveGroup();
      expect(pending, hasLength(1));
      expect(pending.single.entityId, 'b');
    },
  );

  test(
    'offline edit patches the cached row and queues a partial PUT',
    () async {
      when(
        () => inner.updateItem(
          'L',
          'a',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_offline());

      final updated = await repo.updateItem(
        'L',
        'a',
        const ShoppingItemUpdate(name: 'Oat milk', quantity: 3),
      );

      expect(updated.name, 'Oat milk');
      final cached = (await offlineItems()).firstWhere((i) => i.id == 'a');
      expect(cached.quantity, 3);
      expect(cached.unit, 'pcs'); // untouched fields stay
      final payload = (await outbox.pendingForActiveGroup()).single.payload;
      expect(payload['kind'], 'put');
    },
  );

  test('a server rejection rolls the optimistic edit back', () async {
    when(
      () => inner.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const NotFoundException(message: 'gone'));

    await expectLater(
      repo.toggleItem('L', 'a', checked: true),
      throwsA(isA<NotFoundException>()),
    );
    expect(await outbox.pendingForActiveGroup(), isEmpty);
    expect((await offlineItems()).first.checked, isFalse);
  });

  test(
    'an empty cache fallback surfaces the error, not a fake empty list',
    () async {
      when(
        () => inner.fetchItems(
          'other',
          storeId: any(named: 'storeId'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(_offline());

      await expectLater(
        repo.fetchItems('other'),
        throwsA(isA<NetworkException>()),
      );
    },
  );

  test('back online, a toggle queues behind older queued writes', () async {
    var calls = 0;
    when(
      () => inner.toggleItem(
        'L',
        'a',
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      if (calls++ == 0) throw _offline();
      return _item('a');
    });

    await repo.toggleItem('L', 'a', checked: true); // offline: queued
    final result = await repo.toggleItem('L', 'a', checked: false); // online

    // No direct call: it would land before the queued "checked" replays.
    expect(calls, 1);
    expect(result.checked, isFalse);
    final pending = await outbox.pendingForActiveGroup();
    expect(pending.map((r) => r.payload['checked']), [true, false]);
  });

  test('editing an offline placeholder never sends its client id', () async {
    when(
      () => inner.addItem('L', any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(_offline());
    final placeholder = await repo.addItem(
      'L',
      const ShoppingItemCreate(name: 'Tea', quantity: 1, unit: 'pcs'),
    );

    final toggled = await repo.toggleItem('L', placeholder.id, checked: true);

    expect(toggled.checked, isTrue);
    verifyNever(
      () => inner.toggleItem(
        any(),
        any(),
        checked: any(named: 'checked'),
        actualQuantity: any(named: 'actualQuantity'),
        actualPrice: any(named: 'actualPrice'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    expect(await outbox.pendingForActiveGroup(), hasLength(2));
  });
}
