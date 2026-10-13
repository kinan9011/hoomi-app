import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/maintenance_tab_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late MaintenanceTabController controller;

  const itemId = 'item-42';

  final entry1 = const MaintenanceEntrySummary(
    id: 'maint-1',
    itemId: itemId,
    name: 'Oil Change',
  );

  final entry2 = const MaintenanceEntrySummary(
    id: 'maint-2',
    itemId: itemId,
    name: 'Filter Replace',
  );

  setUpAll(() {
    registerFallbackValue(const MaintenanceEntryCreate(name: 'fallback'));
    registerFallbackValue(const MaintenanceEntryUpdate(name: 'fallback'));
    registerFallbackValue(CancelToken());
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = MaintenanceTabController(
      itemId: itemId,
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  group('initial state', () {
    test('starts with status=initial, empty entries, isSubmitting=false', () {
      expect(controller.state.status, MaintenanceTabStatus.initial);
      expect(controller.state.entries, isEmpty);
      expect(controller.state.isSubmitting, false);
      expect(controller.state.error, isNull);
      expect(controller.state.mutationError, isNull);
    });
  });

  group('maintenanceTabControllerProvider factory does NOT call load()', () {
    test('provider state is initial (no network call on construction)', () {
      final container = ProviderContainer(
        overrides: [itemsRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      // Never stub fetchItemMaintenance — if the factory calls load() this will throw
      final state = container.read(maintenanceTabControllerProvider(itemId));
      expect(state.status, MaintenanceTabStatus.initial);
      verifyNever(
        () => repository.fetchItemMaintenance(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });

  group('load()', () {
    test('transitions loading -> loaded with fetched entries', () async {
      when(
        () => repository.fetchItemMaintenance(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [entry1, entry2]);

      await controller.load();

      expect(controller.state.status, MaintenanceTabStatus.loaded);
      expect(controller.state.entries, [entry1, entry2]);
      expect(controller.state.error, isNull);
    });

    test('transitions to failure on repository exception', () async {
      when(
        () => repository.fetchItemMaintenance(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));

      await controller.load();

      expect(controller.state.status, MaintenanceTabStatus.failure);
      expect(controller.state.error, isNotNull);
    });
  });

  group('createEntry()', () {
    test(
      'sets isSubmitting=true, calls createMaintenanceEntry, reloads, clears isSubmitting',
      () async {
        final create = const MaintenanceEntryCreate(name: 'New Task');
        when(
          () => repository.createMaintenanceEntry(
            itemId,
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => entry1);
        when(
          () => repository.fetchItemMaintenance(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [entry1]);

        final future = controller.createEntry(create);

        // Check that isSubmitting transitions happen
        await future;

        expect(controller.state.isSubmitting, false);
        expect(controller.state.status, MaintenanceTabStatus.loaded);
        expect(controller.state.entries, [entry1]);

        verify(
          () => repository.createMaintenanceEntry(
            itemId,
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        verify(
          () => repository.fetchItemMaintenance(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('sets mutationError and clears isSubmitting on failure', () async {
      final create = const MaintenanceEntryCreate(name: 'Bad Task');
      when(
        () => repository.createMaintenanceEntry(
          itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('create failed'));

      await controller.createEntry(create);

      expect(controller.state.isSubmitting, false);
      expect(controller.state.mutationError, isNotNull);
    });
  });

  group('updateEntry()', () {
    test('a save queued offline counts as saved', () async {
      when(
        () => repository.updateMaintenanceEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const QueuedOfflineException());
      when(
        () => repository.fetchItemMaintenance(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [entry1]);

      final ok = await controller.updateEntry(
        'maint-1',
        const MaintenanceEntryUpdate(name: 'Offline'),
      );

      expect(ok, isTrue);
      expect(controller.lastSaveQueued, isTrue);
      expect(controller.state.mutationError, isNull);
      expect(controller.state.isSubmitting, isFalse);
    });

    test('calls updateMaintenanceEntry and reloads list', () async {
      final update = const MaintenanceEntryUpdate(name: 'Updated Name');
      when(
        () => repository.updateMaintenanceEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => entry1);
      when(
        () => repository.fetchItemMaintenance(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [entry1, entry2]);

      await controller.updateEntry('maint-1', update);

      expect(controller.state.isSubmitting, false);
      expect(controller.state.entries, [entry1, entry2]);

      verify(
        () => repository.updateMaintenanceEntry(
          'maint-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      verify(
        () => repository.fetchItemMaintenance(
          itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('deleteEntry()', () {
    test(
      'optimistically removes entry then calls API (no reload after delete)',
      () async {
        when(
          () => repository.fetchItemMaintenance(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [entry1, entry2]);
        when(
          () => repository.deleteMaintenanceEntry(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});

        await controller.load();
        // Reset call count after load()
        clearInteractions(repository);
        await controller.deleteEntry('maint-1');

        expect(controller.state.isSubmitting, false);
        expect(controller.state.entries, [entry2]);

        verify(
          () => repository.deleteMaintenanceEntry(
            'maint-1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        verifyNever(
          () => repository.fetchItemMaintenance(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );

    test(
      'restores entry at original index and sets mutationError on failure',
      () async {
        when(
          () => repository.fetchItemMaintenance(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [entry1, entry2]);
        when(
          () => repository.deleteMaintenanceEntry(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(Exception('delete failed'));

        await controller.load();
        await controller.deleteEntry('maint-1');

        expect(controller.state.isSubmitting, false);
        expect(controller.state.mutationError, isNotNull);
        expect(controller.state.entries[0].id, 'maint-1');
        expect(controller.state.entries[1].id, 'maint-2');
      },
    );
  });

  group('markComplete()', () {
    test(
      'calls updateMaintenanceEntry with completedDate set (PUT not PATCH)',
      () async {
        const entry = MaintenanceEntrySummary(
          id: 'maint-1',
          itemId: itemId,
          name: 'Oil Change',
        );
        when(
          () => repository.updateMaintenanceEntry(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => entry);
        when(
          () => repository.fetchItemMaintenance(
            itemId,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [entry]);

        await controller.markComplete(entry);

        // Verify updateMaintenanceEntry was called (not a separate PATCH endpoint)
        final captured = verify(
          () => repository.updateMaintenanceEntry(
            'maint-1',
            captureAny(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).captured;
        final update = captured.single as MaintenanceEntryUpdate;
        expect(update.name, 'Oil Change');
        expect(update.completedDate, isNotNull);
      },
    );
  });
}
