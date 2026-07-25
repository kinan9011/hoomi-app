import 'dart:convert';
import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const ItemCreateRequest(name: 'fallback', locationId: 'fallback'),
    );
    registerFallbackValue(
      const ItemUpdateRequest(name: 'fallback', locationId: 'fallback'),
    );
    registerFallbackValue(const ItemPatchRequest());
  });

  late _MockItemsRepository itemsRepository;
  late AppDatabase db;
  late OutboxController outbox;
  late int? activeGroupId;
  late SyncEngine engine;

  ItemSummary sampleSummary(String id) {
    return ItemSummary(
      id: id,
      assetId: 'A-$id',
      name: 'Item $id',
      quantity: 1,
      createdAt: DateTime(2026, 7, 25),
      updatedAt: DateTime(2026, 7, 25),
    );
  }

  ItemDetail sampleDetail(String id) {
    return ItemDetail(
      id: id,
      assetId: 'A-$id',
      name: 'Item $id',
      quantity: 1,
      createdAt: DateTime(2026, 7, 25),
      updatedAt: DateTime(2026, 7, 25),
    );
  }

  setUp(() {
    itemsRepository = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    outbox = OutboxController(
      db: db,
      activeGroupId: () => activeGroupId,
      random: Random(7),
    );
    engine = SyncEngine(
      itemsRepository: itemsRepository,
      outbox: outbox,
      activeGroupId: () => activeGroupId,
      db: db,
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test(
    'flushOutbox processes 3 pending entries strictly one at a time',
    () async {
      final starts = <String, DateTime>{};
      final completions = <String, DateTime>{};

      when(
        () => itemsRepository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final request =
            invocation.positionalArguments.first as ItemCreateRequest;
        final key = request.name;
        starts[key] = DateTime.now();
        await Future<void>.delayed(const Duration(milliseconds: 20));
        completions[key] = DateTime.now();
        return sampleSummary(key);
      });

      for (final name in ['entry-1', 'entry-2', 'entry-3']) {
        final request = ItemCreateRequest(name: name, locationId: 'loc-1');
        await outbox.enqueue(
          entityType: 'item',
          entityId: 'client-$name',
          operation: OutboxOperation.create,
          payload: {'id': 'client-$name', 'request': request.toJson()},
        );
      }

      await engine.flushOutbox();

      verify(
        () => itemsRepository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(3);

      expect(starts.keys.toSet(), {'entry-1', 'entry-2', 'entry-3'});
      expect(
        starts['entry-2']!.isAfter(completions['entry-1']!) ||
            starts['entry-2']!.isAtSameMomentAs(completions['entry-1']!),
        isTrue,
      );
      expect(
        starts['entry-3']!.isAfter(completions['entry-2']!) ||
            starts['entry-3']!.isAtSameMomentAs(completions['entry-2']!),
        isTrue,
      );

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.map((r) => r.status).toSet(), {'synced'});
    },
  );

  test('two concurrent flushOutbox() calls result in exactly 3 network calls, '
      'not 6, for 3 pending entries', () async {
    when(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async {
      final request = invocation.positionalArguments.first as ItemCreateRequest;
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return sampleSummary(request.name);
    });

    for (final name in ['entry-1', 'entry-2', 'entry-3']) {
      final request = ItemCreateRequest(name: name, locationId: 'loc-1');
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'client-$name',
        operation: OutboxOperation.create,
        payload: {'id': 'client-$name', 'request': request.toJson()},
      );
    }

    await Future.wait([engine.flushOutbox(), engine.flushOutbox()]);

    verify(
      () => itemsRepository.createItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(3);

    final rows = await db.select(db.outboxEntries).get();
    expect(rows.map((r) => r.status).toSet(), {'synced'});
  });

  test(
    "an updateItem-shaped entry (kind 'put') dispatches via updateItem and a "
    "patchItem-shaped entry (kind 'patch') dispatches via patchItem",
    () async {
      when(
        () => itemsRepository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail('put-id'));
      when(
        () => itemsRepository.patchItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleDetail('patch-id'));

      const updateRequest = ItemUpdateRequest(
        name: 'Full replace',
        locationId: 'loc-1',
      );
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'put-id',
        operation: OutboxOperation.update,
        payload: {
          'id': 'put-id',
          'kind': 'put',
          'request': updateRequest.toJson(),
        },
      );

      const patchRequest = ItemPatchRequest(quantity: 5);
      await outbox.enqueue(
        entityType: 'item',
        entityId: 'patch-id',
        operation: OutboxOperation.update,
        payload: {
          'id': 'patch-id',
          'kind': 'patch',
          'request': patchRequest.toJson(),
        },
      );

      await engine.flushOutbox();

      verify(
        () => itemsRepository.updateItem(
          'put-id',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => itemsRepository.patchItem(
          'patch-id',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.map((r) => r.status).toSet(), {'synced'});
    },
  );

  test("a pending row with no 'kind' key in its payload (pre-existing row) "
      'defaults to the updateItem (put) behavior', () async {
    when(
      () => itemsRepository.updateItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => sampleDetail('legacy-id'));

    const updateRequest = ItemUpdateRequest(
      name: 'Legacy row',
      locationId: 'loc-1',
    );
    final payload = <String, dynamic>{
      'id': 'legacy-id',
      'request': updateRequest.toJson(),
    };

    // Insert directly, bypassing CachedItemsRepository/OutboxController's
    // enqueue helper, so the payload genuinely lacks the 'kind' key —
    // simulating a row enqueued before this plan shipped.
    await db
        .into(db.outboxEntries)
        .insert(
          OutboxEntriesCompanion.insert(
            id: 'legacy-row',
            groupId: 1,
            entityType: 'item',
            operation: OutboxOperation.update.value,
            payloadJson: jsonEncode(payload),
            createdAt: 1,
          ),
        );

    await engine.flushOutbox();

    verify(
      () => itemsRepository.updateItem(
        'legacy-id',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verifyNever(
      () => itemsRepository.patchItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );

    final row = await db.select(db.outboxEntries).getSingle();
    expect(row.status, 'synced');
  });
}
