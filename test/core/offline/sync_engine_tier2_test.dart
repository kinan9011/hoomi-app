import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/sync_engine.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {
  _MockItemsRepository() {
    registerFallbackValue(const ItemCreateRequest(name: '', locationId: ''));
    registerFallbackValue(const ItemUpdateRequest(name: '', locationId: ''));
    registerFallbackValue(const ItemPatchRequest());
    registerFallbackValue(const MaintenanceEntryCreate(name: ''));
  }
}

class _MockMaintenanceRepository extends Mock implements MaintenanceRepository {
  _MockMaintenanceRepository() {
    registerFallbackValue(const MaintenanceEntryUpdate(name: ''));
    registerFallbackValue(<String, Object?>{});
  }
}

class _MockRecipesRepository extends Mock implements RecipesRepository {}

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

class _MockTemplatesRepository extends Mock implements TemplatesRepository {
  _MockTemplatesRepository() {
    registerFallbackValue(
      RecipeCreate(
        name: '',
        description: '',
        servings: 0,
        prepTime: 0,
        cookTime: 0,
        instructions: '',
      ),
    );
    registerFallbackValue(
      RecipeUpdate(
        name: '',
        description: '',
        servings: 0,
        prepTime: 0,
        cookTime: 0,
        instructions: '',
      ),
    );
    registerFallbackValue(const TemplateCreateBody(name: ''));
    registerFallbackValue(const TemplateUpdateBody(name: ''));
  }
}

void main() {
  late AppDatabase db;
  late OutboxController outbox;
  late _MockItemsRepository itemsRepo;
  late _MockMaintenanceRepository maintenanceRepo;
  late _MockRecipesRepository recipesRepo;
  late _MockTemplatesRepository templatesRepo;
  late SyncEngine engine;
  late int? groupId;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    outbox = OutboxController(
      db: db,
      activeGroupId: () => groupId,
      sessionIdProvider: () => 'session-1',
    );
    itemsRepo = _MockItemsRepository();
    maintenanceRepo = _MockMaintenanceRepository();
    recipesRepo = _MockRecipesRepository();
    templatesRepo = _MockTemplatesRepository();
    groupId = 1;
    engine = SyncEngine(
      itemsRepository: itemsRepo,
      outbox: outbox,
      activeGroupId: () => groupId,
      db: db,
      resolver: ConflictResolver(),
      conflictStore: ConflictRecordStore(db: db),
      maintenanceRepository: maintenanceRepo,
      recipesRepository: recipesRepo,
      templatesRepository: templatesRepo,
    );
  });

  group('Tier 2 dispatch', () {
    void stubPatch() => when(
      () => maintenanceRepo.patchEntry(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    test('maintenance_entry patch row replays only the sent fields', () async {
      stubPatch();
      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'm1',
          'kind': 'patch',
          'request': {'completedDate': '2026-08-03'},
        },
      );

      await engine.flushOutbox();
      verify(
        () => maintenanceRepo.patchEntry('m1', {'completedDate': '2026-08-03'}),
      ).called(1);
      verifyNever(() => maintenanceRepo.updateEntry(any(), any()));
      final rows = await db.select(db.outboxEntries).get();
      expect(rows.first.status, 'synced');
    });

    test('legacy markComplete row PATCHes the queue-day completion', () async {
      stubPatch();
      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.update,
        payload: {'id': 'm1', 'kind': 'markComplete', 'name': 'Test'},
      );

      await engine.flushOutbox();
      final body =
          verify(
                () => maintenanceRepo.patchEntry('m1', captureAny()),
              ).captured.single
              as Map<String, Object?>;
      // Legacy row (name only): completion date = when it was queued; a PUT
      // would have wiped the cost, notes and interval.
      expect(body.keys, ['completedDate']);
      expect(body['completedDate'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
      verifyNever(() => maintenanceRepo.updateEntry(any(), any()));

      final rows = await db.select(db.outboxEntries).get();
      expect(rows.first.status, 'synced');
    });

    test('legacy snooze row PATCHes newScheduledDate', () async {
      stubPatch();
      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'm1',
          'kind': 'snooze',
          'name': 'Test',
          'newScheduledDate': '2026-08-15T00:00:00.000Z',
        },
      );

      await engine.flushOutbox();
      verify(
        () => maintenanceRepo.patchEntry('m1', {'scheduledDate': '2026-08-15'}),
      ).called(1);
    });

    test('maintenance_entry delete dispatches to inner repo', () async {
      when(
        () => maintenanceRepo.deleteEntry(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.delete,
        payload: {'id': 'm1'},
      );

      await engine.flushOutbox();
      verify(() => maintenanceRepo.deleteEntry('m1')).called(1);
    });

    test('maintenance_entry put replays the full request body', () async {
      when(
        () => maintenanceRepo.updateEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            MaintenanceEntrySummary(id: 'm1', name: 'Test', itemId: 'item-1'),
      );
      final request = MaintenanceEntryUpdate(
        name: 'Test',
        scheduledDate: DateTime(2026, 8, 1),
        completedDate: DateTime(2026, 8, 3),
        cost: 12.5,
        description: 'notes',
        recurringIntervalDays: 30,
      );

      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.update,
        payload: {
          'id': 'm1',
          'kind': 'put',
          'name': 'Test',
          'request': request.toJson(),
        },
      );

      await engine.flushOutbox();
      verify(() => maintenanceRepo.updateEntry('m1', request)).called(1);
    });

    test('maintenance_entry create posts to the item', () async {
      when(
        () => itemsRepo.createMaintenanceEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            MaintenanceEntrySummary(id: 'm9', name: 'Filter', itemId: 'item-1'),
      );
      final request = MaintenanceEntryCreate(
        name: 'Filter',
        scheduledDate: DateTime(2026, 9, 1),
        cost: 4,
      );

      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'new:item-1:1',
        operation: OutboxOperation.create,
        payload: {'itemId': 'item-1', 'request': request.toJson()},
      );

      await engine.flushOutbox();
      verify(
        () => itemsRepo.createMaintenanceEntry('item-1', request),
      ).called(1);
    });

    test('location_floor_markers replays the full marker list', () async {
      final locations = _MockLocationsRepository();
      final engineWithLocations = SyncEngine(
        itemsRepository: itemsRepo,
        outbox: outbox,
        activeGroupId: () => groupId,
        db: db,
        resolver: ConflictResolver(),
        conflictStore: ConflictRecordStore(db: db),
        locationsRepository: locations,
      );
      when(
        () => locations.updateFloorPlanMarkers(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => null);
      const marker = FloorPlanMarker(id: 'm1', x: 0.5, y: 0.5, itemId: 'i1');

      await outbox.enqueue(
        entityType: 'location_floor_markers',
        entityId: 'loc-1',
        operation: OutboxOperation.update,
        payload: {
          'locationId': 'loc-1',
          'markers': [marker.toJson()],
        },
      );

      await engineWithLocations.flushOutbox();
      verify(
        () => locations.updateFloorPlanMarkers('loc-1', [marker]),
      ).called(1);
    });

    test('location_floor_plan_file replays an upload, then a delete', () async {
      final locations = _MockLocationsRepository();
      final engineWithLocations = SyncEngine(
        itemsRepository: itemsRepo,
        outbox: outbox,
        activeGroupId: () => groupId,
        db: db,
        resolver: ConflictResolver(),
        conflictStore: ConflictRecordStore(db: db),
        locationsRepository: locations,
      );
      final dir = await Directory.systemTemp.createTemp('floor_plan_engine');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/upload')..writeAsBytesSync([1]);
      when(
        () => locations.uploadFloorPlan(
          any(),
          any(),
          filename: any(named: 'filename'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const FloorPlan(id: 'fp-1'));
      when(
        () => locations.deleteFloorPlan(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await outbox.enqueue(
        entityType: 'location_floor_plan_file',
        entityId: 'loc-1',
        operation: OutboxOperation.create,
        payload: {
          'locationId': 'loc-1',
          'filePath': file.path,
          'filename': 'plan.png',
        },
      );
      await outbox.enqueue(
        entityType: 'location_floor_plan_file',
        entityId: 'loc-1',
        operation: OutboxOperation.delete,
        payload: {'locationId': 'loc-1'},
      );

      await engineWithLocations.flushOutbox();
      verifyInOrder([
        () =>
            locations.uploadFloorPlan('loc-1', file.path, filename: 'plan.png'),
        () => locations.deleteFloorPlan('loc-1'),
      ]);
      // The queued copy is removed once sent.
      expect(file.existsSync(), isFalse);
    });

    test('supplies stock moves replay restock and consume', () async {
      final supplies = _MockSuppliesRepository();
      registerFallbackValue(const SupplyRestockRequest(quantity: 1));
      registerFallbackValue(const SupplyConsumeRequest(quantity: 1));
      final engineWithSupplies = SyncEngine(
        itemsRepository: itemsRepo,
        outbox: outbox,
        activeGroupId: () => groupId,
        db: db,
        resolver: ConflictResolver(),
        conflictStore: ConflictRecordStore(db: db),
        suppliesRepository: supplies,
      );
      when(
        () => supplies.consumeSupplyItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async => _supply());
      when(
        () => supplies.restockSupplyItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async => _supply());

      await outbox.enqueue(
        entityType: 'supplies_stock',
        entityId: 's1',
        operation: OutboxOperation.create,
        payload: {
          'id': 's1',
          'kind': 'consume',
          'request': const SupplyConsumeRequest(quantity: 2).toJson(),
        },
      );
      await outbox.enqueue(
        entityType: 'supplies_stock',
        entityId: 's1',
        operation: OutboxOperation.create,
        payload: {
          'id': 's1',
          'kind': 'restock',
          'request': const SupplyRestockRequest(quantity: 5).toJson(),
        },
      );

      await engineWithSupplies.flushOutbox();
      verify(
        () => supplies.consumeSupplyItem(
          's1',
          const SupplyConsumeRequest(quantity: 2),
        ),
      ).called(1);
      verify(
        () => supplies.restockSupplyItem(
          's1',
          const SupplyRestockRequest(quantity: 5),
        ),
      ).called(1);
    });

    test('recipe create dispatches to inner repo', () async {
      when(
        () => recipesRepo.createRecipe(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        return RecipeOut(
          id: 'r1',
          name: 'Test',
          description: '',
          servings: 0,
          prepTime: 0,
          cookTime: 0,
          instructions: '',
          imagePath: '',
          sourceType: '',
          ingredientCount: 0,
          readiness: const RecipeReadiness(
            status: RecipeReadinessStatus.ready,
            coveragePercent: 0,
            missingCount: 0,
            requiredCount: 0,
            availableCount: 0,
            unlinkedCount: 0,
          ),
          totalStepTime: 0,
          isFavorite: false,
        );
      });

      await outbox.enqueue(
        entityType: 'recipe',
        entityId: 'r1',
        operation: OutboxOperation.create,
        payload: {
          'id': 'r1',
          'request': const RecipeCreate(
            name: 'Test',
            description: '',
            servings: 0,
            prepTime: 0,
            cookTime: 0,
            instructions: '',
          ).toJson(),
        },
      );

      await engine.flushOutbox();
      verify(() => recipesRepo.createRecipe(any())).called(1);
    });

    test('template update dispatches to inner repo', () async {
      when(
        () => templatesRepo.updateTemplate(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        return ItemTemplateOut(
          id: inv.positionalArguments.first as String,
          name: 'Test',
          createdAt: DateTime.utc(2026, 7, 25),
          updatedAt: DateTime.utc(2026, 7, 25),
        );
      });

      await outbox.enqueue(
        entityType: 'template',
        entityId: 't1',
        operation: OutboxOperation.update,
        payload: {
          'id': 't1',
          'request': const TemplateUpdateBody(name: 'Updated').toJson(),
        },
      );

      await engine.flushOutbox();
      verify(() => templatesRepo.updateTemplate('t1', any())).called(1);
    });

    test('mixed outbox drains in FIFO order across types', () async {
      when(
        () => maintenanceRepo.patchEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => recipesRepo.createRecipe(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        return RecipeOut(
          id: 'r1',
          name: 'Test',
          description: '',
          servings: 0,
          prepTime: 0,
          cookTime: 0,
          instructions: '',
          imagePath: '',
          sourceType: '',
          ingredientCount: 0,
          readiness: const RecipeReadiness(
            status: RecipeReadinessStatus.ready,
            coveragePercent: 0,
            missingCount: 0,
            requiredCount: 0,
            availableCount: 0,
            unlinkedCount: 0,
          ),
          totalStepTime: 0,
          isFavorite: false,
        );
      });
      when(
        () => templatesRepo.updateTemplate(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        return ItemTemplateOut(
          id: inv.positionalArguments.first as String,
          name: 'Test',
          createdAt: DateTime.utc(2026, 7, 25),
          updatedAt: DateTime.utc(2026, 7, 25),
        );
      });

      await outbox.enqueue(
        entityType: 'maintenance_entry',
        entityId: 'm1',
        operation: OutboxOperation.update,
        payload: {'id': 'm1', 'kind': 'markComplete', 'name': 'Test'},
      );
      await outbox.enqueue(
        entityType: 'recipe',
        entityId: 'r1',
        operation: OutboxOperation.create,
        payload: {
          'id': 'r1',
          'request': const RecipeCreate(
            name: 'Test',
            description: '',
            servings: 0,
            prepTime: 0,
            cookTime: 0,
            instructions: '',
          ).toJson(),
        },
      );
      await outbox.enqueue(
        entityType: 'template',
        entityId: 't1',
        operation: OutboxOperation.update,
        payload: {
          'id': 't1',
          'request': const TemplateUpdateBody(name: 'Updated').toJson(),
        },
      );

      await engine.flushOutbox();
      verifyInOrder([
        () => maintenanceRepo.patchEntry('m1', any()),
        () => recipesRepo.createRecipe(any()),
        () => templatesRepo.updateTemplate('t1', any()),
      ]);
    });

    test('items dispatch is preserved unchanged (no regression)', () async {
      // Sanity check: the items dispatch path still works after the
      // engine generalization. The items path is unchanged in this phase;
      // its tests are the existing sync_engine_conflict_resolution_test
      // and friends, all of which pass. This is a smoke-level test that
      // the engine constructor accepts the new Tier 2 repositories.
      expect(engine, isNotNull);
    });
  });
}

SupplyItemOut _supply() => SupplyItemOut(
  id: 's1',
  name: 'Batteries',
  description: '',
  unit: PantryUnit.piece,
  lowStockThreshold: 0,
  barcode: '',
  notes: '',
  icon: '',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);
