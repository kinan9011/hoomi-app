import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

ShoppingItemOut _item(String id, {bool checked = false}) => ShoppingItemOut(
  id: id,
  name: 'Bread',
  quantity: 1,
  unit: 'pcs',
  checked: checked,
);

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late _MockShoppingRepository shopping;
  late SyncEngine engine;

  setUpAll(() {
    registerFallbackValue(
      const ShoppingItemCreate(name: 'fb', quantity: 1, unit: 'pcs'),
    );
    registerFallbackValue(const ShoppingItemUpdate());
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(db: db, activeGroupId: () => 1);
    shopping = _MockShoppingRepository();
    engine = SyncEngine(
      itemsRepository: _MockItemsRepository(),
      outbox: outbox,
      activeGroupId: () => 1,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: ConflictRecordStore(db: db),
      shoppingRepository: shopping,
    );
  });

  test(
    'create replay swaps the placeholder and repoints queued edits',
    () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:shopping_items:items:L:',
              groupId: 1,
              entityType: 'shopping_items',
              entityId: 'items:L:',
              payloadJson: jsonEncode({
                'items': [_item('client-abc').toJson()],
              }),
              updatedAt: 1,
            ),
          );
      await outbox.enqueue(
        entityType: 'shopping_item',
        entityId: 'client-abc',
        operation: OutboxOperation.create,
        payload: {
          'id': 'client-abc',
          'listId': 'L',
          'request': const ShoppingItemCreate(
            name: 'Bread',
            quantity: 1,
            unit: 'pcs',
          ).toJson(),
        },
      );
      await outbox.enqueue(
        entityType: 'shopping_item',
        entityId: 'client-abc',
        operation: OutboxOperation.update,
        payload: {
          'id': 'client-abc',
          'listId': 'L',
          'kind': 'toggle',
          'checked': true,
        },
      );
      when(
        () => shopping.addItem('L', any()),
      ).thenAnswer((_) async => _item('srv-1'));
      when(
        () => shopping.toggleItem(
          'L',
          'srv-1',
          checked: true,
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
        ),
      ).thenAnswer((_) async => _item('srv-1', checked: true));

      await engine.flushOutbox();

      verify(() => shopping.addItem('L', any())).called(1);
      verify(
        () => shopping.toggleItem(
          'L',
          'srv-1',
          checked: true,
          actualQuantity: any(named: 'actualQuantity'),
          actualPrice: any(named: 'actualPrice'),
        ),
      ).called(1);
      expect(await outbox.pendingForActiveGroup(), isEmpty);
      final row = await db.select(db.cachedEntities).getSingle();
      expect(row.payloadJson, contains('srv-1'));
      expect(row.payloadJson, isNot(contains('client-abc')));
    },
  );

  test('a delete of an already-deleted item counts as done', () async {
    await outbox.enqueue(
      entityType: 'shopping_item',
      entityId: 'gone',
      operation: OutboxOperation.delete,
      payload: {'id': 'gone', 'listId': 'L'},
    );
    when(
      () => shopping.deleteItem('L', 'gone'),
    ).thenThrow(const NotFoundException(message: 'gone'));

    await engine.flushOutbox();

    expect(await outbox.pendingForActiveGroup(), isEmpty);
    final rows = await db.select(db.outboxEntries).get();
    expect(rows.single.status, 'synced');
  });
}
