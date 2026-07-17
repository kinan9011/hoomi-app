import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const MaintenanceEntrySummary(id: '', itemId: '', name: ''),
    );
    registerFallbackValue(CancelToken());
  });

  late _MockMaintenanceRepository repository;
  late CancelToken cancelToken;
  late MaintenanceController controller;

  final entry1 = const MaintenanceEntrySummary(
    id: 'maint-1',
    itemId: 'item-1',
    name: 'Oil Change',
  );

  final entry2 = const MaintenanceEntrySummary(
    id: 'maint-2',
    itemId: 'item-2',
    name: 'Filter Replace',
  );

  final page1 = MaintenancePage(
    items: [entry1, entry2],
    total: 2,
    page: 1,
    pageSize: 25,
  );

  final emptyPage = const MaintenancePage(
    items: [],
    total: 0,
    page: 1,
    pageSize: 25,
  );

  setUp(() {
    cancelToken = CancelToken();
    repository = _MockMaintenanceRepository();
    controller = MaintenanceController(
      repository: repository,
      cancelToken: cancelToken,
    );
  });

  group('initial state', () {
    test('starts with status=initial, empty entries, isSubmitting=false', () {
      expect(controller.state.status, MaintenanceLoadStatus.initial);
      expect(controller.state.entries, isEmpty);
      expect(controller.state.isSubmitting, false);
      expect(controller.state.activeTab, MaintenanceFilterStatus.scheduled);
      expect(controller.state.currentPage, 1);
      expect(controller.state.hasMore, true);
      expect(controller.state.error, isNull);
      expect(controller.state.mutationError, isNull);
    });
  });

  group('maintenanceControllerProvider factory does NOT call load()', () {
    test('provider state is initial (no network call on construction)', () {
      final container = ProviderContainer(
        overrides: [
          maintenanceRepositoryProvider.overrideWithValue(repository),
        ],
      );
      addTearDown(container.dispose);

      // Never stub fetchMaintenance — if factory calls load() this will throw
      final state = container.read(maintenanceControllerProvider);
      expect(state.status, MaintenanceLoadStatus.initial);
      verifyNever(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });
  });

  group('load()', () {
    test('transitions loading -> loaded with fetched entries', () async {
      when(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => page1);

      await controller.load();

      expect(controller.state.status, MaintenanceLoadStatus.loaded);
      expect(controller.state.entries, [entry1, entry2]);
      expect(controller.state.error, isNull);
    });

    test('passes activeTab.name as status param', () async {
      when(
        () => repository.fetchMaintenance(
          status: 'scheduled',
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => emptyPage);

      await controller.load();

      verify(
        () => repository.fetchMaintenance(
          status: 'scheduled',
          page: 1,
          pageSize: 25,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('transitions to failure on repository exception', () async {
      when(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network error'));

      await controller.load();

      expect(controller.state.status, MaintenanceLoadStatus.failure);
      expect(controller.state.error, isNotNull);
    });
  });

  group('switchTab()', () {
    test('resets entries and page, sets new activeTab, calls load()', () async {
      // Prime with some state
      when(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => emptyPage);

      await controller.load();

      // Now switch tab
      controller.switchTab(MaintenanceFilterStatus.completed);
      // Give the async load a chance to complete
      await Future<void>.microtask(() {});
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.activeTab, MaintenanceFilterStatus.completed);
      expect(controller.state.currentPage, 1);

      // Should have called fetchMaintenance with completed
      verify(
        () => repository.fetchMaintenance(
          status: 'completed',
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(greaterThanOrEqualTo(1));
    });
  });

  group('markComplete()', () {
    test(
      'calls repository.markComplete with correct id then reloads',
      () async {
        when(
          () => repository.markComplete(
            any(),
            name: any(named: 'name'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => entry1);
        when(
          () => repository.fetchMaintenance(
            status: any(named: 'status'),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => emptyPage);

        await controller.markComplete(entry1);

        verify(
          () => repository.markComplete(
            'maint-1',
            name: 'Oil Change',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        expect(controller.state.isSubmitting, false);
      },
    );

    test('sets mutationError and clears isSubmitting on failure', () async {
      when(
        () => repository.markComplete(
          any(),
          name: any(named: 'name'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('mark complete failed'));

      await controller.markComplete(entry1);

      expect(controller.state.isSubmitting, false);
      expect(controller.state.mutationError, isNotNull);
    });
  });

  group('deleteEntry()', () {
    test('calls repository.deleteEntry with correct id then reloads', () async {
      when(
        () => repository.deleteEntry(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repository.fetchMaintenance(
          status: any(named: 'status'),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => emptyPage);

      await controller.deleteEntry('maint-1');

      verify(
        () => repository.deleteEntry(
          'maint-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(controller.state.isSubmitting, false);
    });

    test(
      'sets mutationError and clears isSubmitting on delete failure',
      () async {
        when(
          () => repository.deleteEntry(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(Exception('delete failed'));

        await controller.deleteEntry('maint-1');

        expect(controller.state.isSubmitting, false);
        expect(controller.state.mutationError, isNotNull);
      },
    );
  });
}
