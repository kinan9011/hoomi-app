import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/import_batches_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  ImportBatchOut makeBatch({String id = 'b1', int rowCount = 10}) {
    return ImportBatchOut(
      id: id,
      filename: '$id.csv',
      format: 'csv-default',
      rowCount: rowCount,
      importedAtMs: '1700000000000',
      notes: '',
    );
  }

  group('ImportBatchesListState', () {
    test('initial has empty list + initial status', () {
      const s = ImportBatchesListState.initial();
      expect(s.status, ImportBatchesListStatus.initial);
      expect(s.batches, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ImportBatchesListState.initial();
      final next = s.copyWith(status: ImportBatchesListStatus.loading);
      expect(next.status, ImportBatchesListStatus.loading);
      expect(next.batches, s.batches);
    });

    test('copyWith clearError wipes error', () {
      final s = const ImportBatchesListState.initial().copyWith(
        status: ImportBatchesListStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('ImportBatchesListController', () {
    test('load() populates batches from repo', () async {
      final repo = _FakeRepo(
        seedBatches: [
          makeBatch(id: 'b1'),
          makeBatch(id: 'b2'),
        ],
      );
      final controller = ImportBatchesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.status, ImportBatchesListStatus.loaded);
      expect(controller.state.batches, hasLength(2));
    });

    test('rollback() removes batch from state', () async {
      final repo = _FakeRepo(
        seedBatches: [
          makeBatch(id: 'b1'),
          makeBatch(id: 'b2'),
        ],
      );
      final controller = ImportBatchesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      final deleted = await controller.rollback('b1');
      expect(deleted.deleted, 1);
      expect(controller.state.batches.where((b) => b.id == 'b1'), isEmpty);
      expect(controller.state.batches, hasLength(1));
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo({List<ImportBatchOut> seedBatches = const []}) : super(Dio()) {
    _seed.addAll(seedBatches);
  }

  final List<ImportBatchOut> _seed = <ImportBatchOut>[];

  @override
  Future<List<ImportBatchOut>> fetchImportBatches({
    CancelToken? cancelToken,
  }) async {
    return List<ImportBatchOut>.unmodifiable(_seed);
  }

  @override
  Future<DeletedCount> rollbackImportBatch(
    String batchId, {
    CancelToken? cancelToken,
  }) async {
    _seed.removeWhere((b) => b.id == batchId);
    return const DeletedCount(deleted: 1);
  }
}
