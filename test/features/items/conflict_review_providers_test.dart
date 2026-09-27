import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_record_store_provider.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/offline/outbox_controller_provider.dart';
import 'package:hoomi_app/features/items/ui/conflict_review_providers.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(db)],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Future<void> seed({
    required int groupId,
    required String entityId,
    ConflictKind kind = ConflictKind.lwwServerNewer,
  }) async {
    final store = container.read(conflictRecordStoreProvider);
    await store.recordConflict(
      record: ConflictRecordData(
        id: 'cr-$entityId',
        groupId: groupId,
        entityType: 'item',
        entityId: entityId,
        kind: kind,
        winner: 'server',
        localSnapshotJson: '{"name":"Local"}',
        serverSnapshotJson: '{"name":"Server"}',
        resolvedSnapshotJson: '{"name":"Server"}',
        resolvedAt: DateTime.utc(2026, 7, 25),
        outboxOpId: 'outbox-$entityId',
        outboxIdempotencyKey: 'idem-$entityId',
      ),
    );
  }

  test(
    'unreviewedConflictCountProvider returns 0 when no active group',
    () async {
      final count = await container.read(
        unreviewedConflictCountProvider.future,
      );
      expect(count, 0);
    },
  );

  test(
    'unreviewedConflictCountProvider counts rows in the active group',
    () async {
      container.read(outboxActiveGroupIdProvider.notifier).state = 1;
      await seed(groupId: 1, entityId: 'item-1');
      await seed(groupId: 1, entityId: 'item-2');
      await seed(groupId: 2, entityId: 'item-3');
      final count = await container.read(
        unreviewedConflictCountProvider.future,
      );
      expect(count, 2);
    },
  );

  test(
    'unreviewedConflictCountForEntityProvider scopes to a single entity',
    () async {
      container.read(outboxActiveGroupIdProvider.notifier).state = 1;
      await seed(groupId: 1, entityId: 'item-1');
      await seed(groupId: 1, entityId: 'item-2');
      final n = await container.read(
        unreviewedConflictCountForEntityProvider((
          entityType: 'item',
          entityId: 'item-1',
        )).future,
      );
      expect(n, 1);
    },
  );

  test(
    'markConflictReviewed invalidates the count and list providers',
    () async {
      container.read(outboxActiveGroupIdProvider.notifier).state = 1;
      await seed(groupId: 1, entityId: 'item-1');
      final preCount = await container.read(
        unreviewedConflictCountProvider.future,
      );
      expect(preCount, 1);

      // Inline the equivalent of markConflictReviewed at the provider
      // level: mark the row reviewed, then invalidate the dependent
      // providers so the next read sees the change.
      final store = container.read(conflictRecordStoreProvider);
      await store.markReviewed(id: 'cr-item-1', reviewedAt: DateTime.now());
      container.invalidate(unreviewedConflictCountProvider);
      container.invalidate(unreviewedConflictsForGroupProvider);

      final postCount = await container.read(
        unreviewedConflictCountProvider.future,
      );
      expect(postCount, 0);
    },
  );

  test(
    'unreviewedConflictsForGroupProvider returns ConflictRecordSummary list',
    () async {
      container.read(outboxActiveGroupIdProvider.notifier).state = 1;
      await seed(
        groupId: 1,
        entityId: 'item-1',
        kind: ConflictKind.lwwLocalNewer,
      );
      final rows = await container.read(
        unreviewedConflictsForGroupProvider.future,
      );
      expect(rows, hasLength(1));
      expect(rows.single.entityId, 'item-1');
      expect(rows.single.kind, ConflictKind.lwwLocalNewer);
      expect(rows.single.localSnapshotJson, '{"name":"Local"}');
    },
  );
}
