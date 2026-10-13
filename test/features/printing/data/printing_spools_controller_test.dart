import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';

SpoolOut _spool({
  String id = 'spool-1',
  double weightTotal = 1000,
  double weightRemaining = 500,
  bool archived = false,
  String? filamentType,
  String? filamentName,
}) {
  return SpoolOut(
    id: id,
    weightTotal: weightTotal,
    weightRemaining: weightRemaining,
    percentRemaining: weightRemaining / weightTotal * 100,
    archived: archived,
    filament: (filamentType != null || filamentName != null)
        ? FilamentOut(
            id: '$id-filament',
            name: filamentName ?? 'Unknown',
            material: 'PLA',
            type: filamentType ?? 'filament',
          )
        : null,
  );
}

class _FakeSpoolsRepo implements PrintingRepository {
  List<SpoolOut> spoolsResult = const [];
  List<SpoolOut> lowStockResult = const [];
  Object? lowStockError;
  int deleteSpoolCalls = 0;
  final List<String> deleteSpoolIds = [];

  /// Per-`archived` responses held back until the test completes them.
  final Map<bool?, Completer<List<SpoolOut>>> pending = {};

  @override
  Future<List<SpoolOut>> fetchSpools({
    bool? archived,
    CancelToken? cancelToken,
  }) async {
    final hold = pending[archived];
    if (hold != null) return hold.future;
    return spoolsResult;
  }

  @override
  Future<List<SpoolOut>> fetchLowStockSpools({CancelToken? cancelToken}) async {
    if (lowStockError != null) throw lowStockError!;
    return lowStockResult;
  }

  @override
  Future<void> deleteSpool(String id, {CancelToken? cancelToken}) async {
    deleteSpoolCalls += 1;
    deleteSpoolIds.add(id);
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ProviderContainer _container(_FakeSpoolsRepo repo) {
  final container = ProviderContainer(
    overrides: [printingRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('load() fetches spools and reaches loaded status', () async {
    final repo = _FakeSpoolsRepo()
      ..spoolsResult = [_spool(id: 'spool-1'), _spool(id: 'spool-2')];
    final container = _container(repo);
    await container.read(printingSpoolsControllerProvider.notifier).load();

    final state = container.read(printingSpoolsControllerProvider);
    expect(state.status, PrintingSpoolsStatus.loaded);
    expect(state.allSpools, repo.spoolsResult);
    expect(state.filteredSpools, repo.spoolsResult);
  });

  test('load() transitions to empty when repository returns []', () async {
    final repo = _FakeSpoolsRepo()..spoolsResult = const [];
    final container = _container(repo);
    await container.read(printingSpoolsControllerProvider.notifier).load();

    final state = container.read(printingSpoolsControllerProvider);
    expect(state.status, PrintingSpoolsStatus.empty);
    expect(state.allSpools, isEmpty);
  });

  test('a slower older load cannot overwrite the newer filter', () async {
    final repo = _FakeSpoolsRepo();
    final container = _container(repo);
    final notifier = container.read(printingSpoolsControllerProvider.notifier);
    await Future<void>.delayed(Duration.zero);
    repo.pending[true] = Completer<List<SpoolOut>>();

    final slow = notifier.setArchivedFilter(true);
    repo.spoolsResult = [_spool(id: 'active')];
    await notifier.setArchivedFilter(false);
    repo.pending[true]!.complete([_spool(id: 'archived', archived: true)]);
    await slow;

    final state = container.read(printingSpoolsControllerProvider);
    expect(state.archivedFilter, false);
    expect(state.allSpools.map((s) => s.id), ['active']);
  });

  test('a collection switch rebuilds the controller', () async {
    final repo = _FakeSpoolsRepo();
    final container = _container(repo);
    final before = container.read(printingSpoolsControllerProvider.notifier);
    container.read(activeGroupIdProvider.notifier).state = 'group-2';
    final after = container.read(printingSpoolsControllerProvider.notifier);
    expect(identical(before, after), isFalse);
  });

  test('setArchivedFilter updates filter state and reloads', () async {
    final repo = _FakeSpoolsRepo()..spoolsResult = [_spool()];
    final container = _container(repo);
    await container
        .read(printingSpoolsControllerProvider.notifier)
        .setArchivedFilter(false);

    expect(
      container.read(printingSpoolsControllerProvider).archivedFilter,
      false,
    );
  });

  test(
    'refreshLowStock falls back to local calc on repository failure',
    () async {
      final repo = _FakeSpoolsRepo()
        ..spoolsResult = [_spool(weightTotal: 1000, weightRemaining: 50)]
        ..lowStockError = DioException(
          requestOptions: RequestOptions(path: '/low'),
          type: DioExceptionType.badResponse,
        );
      final container = _container(repo);
      await container.read(printingSpoolsControllerProvider.notifier).load();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final state = container.read(printingSpoolsControllerProvider);
      expect(state.lowStockSource, LowStockSource.local);
      expect(state.lowStockSpools, isNotEmpty);
      expect(state.lowStockError, isA<DioException>());
    },
  );

  test('deleteSpool calls repository and reloads the list', () async {
    final repo = _FakeSpoolsRepo()..spoolsResult = [_spool(id: 'spool-1')];
    final container = _container(repo);
    await container.read(printingSpoolsControllerProvider.notifier).load();

    await container
        .read(printingSpoolsControllerProvider.notifier)
        .deleteSpool('spool-1');

    expect(repo.deleteSpoolCalls, 1);
    expect(repo.deleteSpoolIds, ['spool-1']);
  });

  test(
    'setTypeFilter narrows filteredSpools to the matching filament type',
    () async {
      final repo = _FakeSpoolsRepo()
        ..spoolsResult = [
          _spool(id: 'a', filamentType: 'filament'),
          _spool(id: 'b', filamentType: 'bottle'),
          _spool(id: 'c', filamentType: 'filament'),
        ];
      final container = _container(repo);
      await container.read(printingSpoolsControllerProvider.notifier).load();

      container
          .read(printingSpoolsControllerProvider.notifier)
          .setTypeFilter('bottle');

      final state = container.read(printingSpoolsControllerProvider);
      expect(state.typeFilter, 'bottle');
      expect(state.filteredSpools.map((s) => s.id), ['b']);
      expect(state.allSpools.length, 3, reason: 'underlying cache intact');
    },
  );

  test(
    'setTypeFilter(null) clears the filter and restores filteredSpools',
    () async {
      final repo = _FakeSpoolsRepo()
        ..spoolsResult = [
          _spool(id: 'a', filamentType: 'filament'),
          _spool(id: 'b', filamentType: 'bottle'),
        ];
      final container = _container(repo);
      await container.read(printingSpoolsControllerProvider.notifier).load();
      final notifier = container.read(
        printingSpoolsControllerProvider.notifier,
      );

      notifier.setTypeFilter('bottle');
      expect(
        container.read(printingSpoolsControllerProvider).filteredSpools.length,
        1,
      );

      notifier.setTypeFilter(null);
      final state = container.read(printingSpoolsControllerProvider);
      expect(state.typeFilter, isNull);
      expect(state.filteredSpools.length, 2);
    },
  );

  test('search + type filters compose (AND)', () async {
    final repo = _FakeSpoolsRepo()
      ..spoolsResult = [
        _spool(id: 'a', filamentType: 'filament', filamentName: 'Polymaker'),
        _spool(id: 'b', filamentType: 'bottle', filamentName: 'Poly resin'),
        _spool(id: 'c', filamentType: 'filament', filamentName: 'Generic'),
      ];
    final container = _container(repo);
    await container.read(printingSpoolsControllerProvider.notifier).load();
    final notifier = container.read(printingSpoolsControllerProvider.notifier);

    notifier.setSearchQuery('poly');
    await Future<void>.delayed(const Duration(milliseconds: 500));
    notifier.setTypeFilter('filament');

    final filtered = container
        .read(printingSpoolsControllerProvider)
        .filteredSpools;
    expect(filtered.map((s) => s.id), ['a']);
  });
}
