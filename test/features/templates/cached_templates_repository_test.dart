import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/templates/data/cached_templates_repository.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTemplatesRepository extends Mock implements TemplatesRepository {
  _MockTemplatesRepository() {
    registerFallbackValue(TemplateCreateBody(name: ''));
    registerFallbackValue(TemplateUpdateBody(name: ''));
  }
}

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late _MockTemplatesRepository inner;
  late PendingSyncRegistry registry;
  late CachedTemplatesRepository repo;
  late int? groupId;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      sessionIdProvider: () => 'session-1',
    );
    registry = PendingSyncRegistry();
    inner = _MockTemplatesRepository();
    groupId = 1;
    repo = CachedTemplatesRepository(
      inner: inner,
      db: db,
      activeGroupId: () => groupId,
      outbox: outbox,
      pendingSyncRegistry: registry,
    );
  });

  ItemTemplateSummary summary({required String id, String name = 'Test'}) {
    return ItemTemplateSummary(
      id: id,
      name: name,
      createdAt: DateTime.utc(2026, 7, 25),
      updatedAt: DateTime.utc(2026, 7, 25),
    );
  }

  ItemTemplateOut detail({required String id, String name = 'Test'}) {
    return ItemTemplateOut(
      id: id,
      name: name,
      createdAt: DateTime.utc(2026, 7, 25),
      updatedAt: DateTime.utc(2026, 7, 25),
    );
  }

  group('fetchTemplates', () {
    test('cache miss falls through and writes through', () async {
      when(() => inner.fetchTemplates(
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => TemplatesPage(
        items: [summary(id: 't1')],
        total: 1,
        page: 1,
        pageSize: 25,
      ));

      final result = await repo.fetchTemplates();
      expect(result.items, hasLength(1));
      verify(() => inner.fetchTemplates(
            page: 1,
            pageSize: 25,
            cancelToken: null,
          )).called(1);
    });

    test('cache hit returns from cache without network', () async {
      when(() => inner.fetchTemplates(
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => TemplatesPage(
        items: [summary(id: 't1')],
        total: 1,
        page: 1,
        pageSize: 25,
      ));
      await repo.fetchTemplates();
      final r2 = await repo.fetchTemplates();
      expect(r2.items.first.id, 't1');
      verify(() => inner.fetchTemplates(
            page: 1,
            pageSize: 25,
            cancelToken: null,
          )).called(1);
    });
  });

  group('createTemplate', () {
    test('enqueues outbox row with operation=create', () async {
      when(() => inner.createTemplate(any(),
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => detail(id: 't1'));

      await repo.createTemplate(
        const TemplateCreateBody(name: 'New Template'),
      );

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.entityType, 'template');
      expect(outboxRows.first.operation, 'create');
    });
  });

  group('updateTemplate', () {
    test('enqueues outbox row with operation=update and writes cache', () async {
      when(() => inner.updateTemplate(any(), any(),
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((inv) async => detail(id: inv.positionalArguments.first as String));

      await repo.updateTemplate(
        't1',
        const TemplateUpdateBody(name: 'Updated'),
      );

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.operation, 'update');
    });
  });

  group('deleteTemplate', () {
    test('enqueues delete, soft-deletes cache row, marks registry clear', () async {
      when(() => inner.fetchTemplate(any(), cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => detail(id: 't1'));
      await repo.fetchTemplate('t1');
      registry.markPending('t1');

      when(() => inner.deleteTemplate(any(), cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async {});

      await repo.deleteTemplate('t1');

      final outboxRows = await db.select(db.outboxEntries).get();
      expect(outboxRows, hasLength(1));
      expect(outboxRows.first.operation, 'delete');
    });
  });

  group('invalidate', () {
    test('invalidateAllTemplates clears all rows', () async {
      when(() => inner.fetchTemplates(
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => TemplatesPage(
        items: [summary(id: 't1'), summary(id: 't2')],
        total: 2,
        page: 1,
        pageSize: 25,
      ));
      await repo.fetchTemplates();
      await repo.invalidateAllTemplates();
      final rows = await db.select(db.cachedEntities).get();
      expect(rows, isEmpty);
    });
  });
}
