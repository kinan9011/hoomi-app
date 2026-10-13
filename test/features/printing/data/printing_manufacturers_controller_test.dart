import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  List<ManufacturerOut> result = const [];
  ManufacturerOut? createResult;
  ManufacturerOut? updateResult;
  DioException? error;
  int fetchCalls = 0;
  int createCalls = 0;
  int updateCalls = 0;
  int deleteCalls = 0;
  ManufacturerUpdate? lastUpdate;

  @override
  Future<List<ManufacturerOut>> fetchManufacturers({
    CancelToken? cancelToken,
  }) async {
    fetchCalls += 1;
    if (error != null) throw error!;
    return result;
  }

  @override
  Future<ManufacturerOut> createManufacturer(
    ManufacturerCreate request, {
    CancelToken? cancelToken,
  }) async {
    createCalls += 1;
    return createResult ??
        ManufacturerOut(
          id: 'mfr-new',
          name: request.name,
          comment: request.comment,
        );
  }

  @override
  Future<ManufacturerOut> updateManufacturer(
    String id,
    ManufacturerUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    lastUpdate = request;
    return updateResult ??
        ManufacturerOut(id: id, name: request.name, comment: request.comment);
  }

  @override
  Future<void> deleteManufacturer(String id, {CancelToken? cancelToken}) async {
    deleteCalls += 1;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingManufacturersController _controller(_FakeRepo repo) {
  return PrintingManufacturersController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

ManufacturerOut _mfr(String id, String name) {
  return ManufacturerOut(id: id, name: name);
}

void main() {
  test('load() reaches loaded status with list', () async {
    final repo = _FakeRepo()
      ..result = [_mfr('mfr-1', 'Polymaker'), _mfr('mfr-2', 'Prusament')];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingManufacturersStatus.loaded);
    expect(controller.state.manufacturers, hasLength(2));
  });

  test('load() transitions to empty when []', () async {
    final repo = _FakeRepo()..result = const [];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingManufacturersStatus.empty);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..error = DioException(
        requestOptions: RequestOptions(path: '/manufacturers'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingManufacturersStatus.failure);
  });

  test('createManufacturer reloads and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_mfr('mfr-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.createManufacturer(const ManufacturerCreate(name: 'eSun'));

    expect(repo.createCalls, 1);
    expect(repo.fetchCalls, 2);
    expect(
      controller.state.mutationStatus,
      PrintingManufacturersMutationStatus.success,
    );
  });

  test('updateManufacturer reloads and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_mfr('mfr-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.updateManufacturer(
      'mfr-1',
      const ManufacturerUpdate(name: 'Polymaker2'),
    );

    expect(repo.updateCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingManufacturersMutationStatus.success,
    );
  });

  test('deleteManufacturer reloads and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_mfr('mfr-1', 'Polymaker')];
    final controller = _controller(repo);
    await controller.load();
    await controller.deleteManufacturer('mfr-1');

    expect(repo.deleteCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingManufacturersMutationStatus.success,
    );
  });

  test(
    'updateManufacturer omits extraFields it does not edit (PRT6)',
    () async {
      // The PUT leaves omitted keys untouched.
      final repo = _FakeRepo()
        ..result = [
          const ManufacturerOut(
            id: 'mfr-1',
            name: 'ACME',
            extraFields: {'country': 'DE'},
          ),
        ];
      final controller = _controller(repo);
      await controller.load();

      await controller.updateManufacturer(
        'mfr-1',
        const ManufacturerUpdate(name: 'ACME 2'),
      );

      expect(
        manufacturerUpdateToJson(repo.lastUpdate!).containsKey('extraFields'),
        isFalse,
      );
    },
  );
}
