import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  List<FilamentOut> result = const [];
  FilamentOut? createResult;
  FilamentOut? updateResult;
  DioException? error;
  int fetchCalls = 0;
  int createCalls = 0;
  int updateCalls = 0;
  int deleteCalls = 0;
  FilamentUpdate? lastUpdate;

  @override
  Future<List<FilamentOut>> fetchFilaments({CancelToken? cancelToken}) async {
    fetchCalls += 1;
    if (error != null) throw error!;
    return result;
  }

  @override
  Future<FilamentOut> createFilament(
    FilamentCreate request, {
    CancelToken? cancelToken,
  }) async {
    createCalls += 1;
    return createResult ??
        FilamentOut(
          id: 'mat-new',
          name: request.name,
          material: request.material,
        );
  }

  @override
  Future<FilamentOut> updateFilament(
    String id,
    FilamentUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    lastUpdate = request;
    return updateResult ??
        FilamentOut(id: id, name: 'updated', material: 'PLA');
  }

  Object? deleteError;

  @override
  Future<void> deleteFilament(String id, {CancelToken? cancelToken}) async {
    deleteCalls += 1;
    if (deleteError != null) throw deleteError!;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingFilamentsController _controller(_FakeRepo repo) {
  return PrintingFilamentsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

FilamentOut _filament(String id, String name) {
  return FilamentOut(id: id, name: name, material: 'PLA');
}

void main() {
  test('load() reaches loaded status with list', () async {
    final repo = _FakeRepo()
      ..result = [_filament('mat-1', 'Polymaker'), _filament('mat-2', 'eSun')];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingFilamentsStatus.loaded);
    expect(controller.state.filaments, hasLength(2));
  });

  test('load() transitions to empty when []', () async {
    final repo = _FakeRepo()..result = const [];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingFilamentsStatus.empty);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..error = DioException(
        requestOptions: RequestOptions(path: '/materials'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingFilamentsStatus.failure);
  });

  test('createFilament triggers reload and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_filament('mat-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.createFilament(
      FilamentCreate(name: 'Hatchbox', material: 'PETG'),
    );

    expect(repo.createCalls, 1);
    expect(repo.fetchCalls, 2);
    expect(
      controller.state.mutationStatus,
      PrintingFilamentMutationStatus.success,
    );
  });

  test('updateFilament triggers reload and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_filament('mat-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.updateFilament(
      'mat-1',
      FilamentUpdate(name: 'Polymaker2', material: 'PLA'),
    );

    expect(repo.updateCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingFilamentMutationStatus.success,
    );
  });

  test('deleteFilament triggers reload and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_filament('mat-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.deleteFilament('mat-1');

    expect(repo.deleteCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingFilamentMutationStatus.success,
    );
  });

  test('deleteFilament rethrows after recording the failure', () async {
    final repo = _FakeRepo()
      ..result = [_filament('mat-1', 'Polymaker')]
      ..deleteError = const FilamentHasSpoolsException(message: 'linked');
    final controller = _controller(repo);
    await controller.load();

    await expectLater(
      controller.deleteFilament('mat-1'),
      throwsA(isA<FilamentHasSpoolsException>()),
    );
    expect(
      controller.state.mutationStatus,
      PrintingFilamentMutationStatus.failure,
    );
  });

  test('updateFilament no longer echoes stored extraFields (PRT6)', () async {
    // The PUT leaves omitted keys alone; the repository drops the empty map.
    final repo = _FakeRepo()
      ..result = [
        const FilamentOut(
          id: 'mat-1',
          name: 'PLA',
          material: 'PLA',
          extraFields: {'vendorSku': 'X1'},
        ),
      ];
    final controller = _controller(repo);
    await controller.load();

    await controller.updateFilament(
      'mat-1',
      const FilamentUpdate(name: 'PLA+', material: 'PLA'),
    );

    expect(repo.lastUpdate!.extraFields, isEmpty);
  });
}
