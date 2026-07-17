import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/printing/data/printing_printer_detail_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  PrinterOut detailResult;
  DioException? detailError;
  NotFoundException? notFoundError;
  PrinterTestResult testResult = const PrinterTestResult(
    success: true,
    message: 'ok',
  );
  int fetchCalls = 0;
  int updateCalls = 0;
  int deleteCalls = 0;
  int testCalls = 0;

  _FakeRepo()
    : detailResult = PrinterOut(
        id: 'p1',
        name: 'Voron',
        moonrakerUrl: 'http://voron',
      );

  @override
  Future<PrinterOut> fetchPrinter(String id, {CancelToken? cancelToken}) async {
    fetchCalls += 1;
    if (notFoundError != null) throw notFoundError!;
    if (detailError != null) throw detailError!;
    return detailResult;
  }

  @override
  Future<PrinterOut> updatePrinter(
    String id,
    PrinterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    return PrinterOut(
      id: id,
      name: request.name,
      moonrakerUrl: request.moonrakerUrl,
    );
  }

  @override
  Future<void> deletePrinter(String id, {CancelToken? cancelToken}) async {
    deleteCalls += 1;
  }

  @override
  Future<PrinterTestResult> testSavedPrinterConnection(
    String id, {
    CancelToken? cancelToken,
  }) async {
    testCalls += 1;
    return testResult;
  }

  @override
  Future<PrinterOut> togglePrinter(
    String id, {
    required bool enabled,
    CancelToken? cancelToken,
  }) async {
    return PrinterOut(
      id: id,
      name: 'toggled',
      moonrakerUrl: 'http://voron',
      enabled: enabled,
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingPrinterDetailController _controller(_FakeRepo repo) {
  return PrintingPrinterDetailController(
    printerId: 'p1',
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() reaches loaded status with printer', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrinterDetailStatus.loaded);
    expect(controller.state.printer?.name, 'Voron');
  });

  test('load() sets notFound on NotFoundException', () async {
    final repo = _FakeRepo()
      ..notFoundError = const NotFoundException(message: 'missing');
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrinterDetailStatus.notFound);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..detailError = DioException(
        requestOptions: RequestOptions(path: '/printers/p1'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrinterDetailStatus.failure);
  });

  test('update() replaces printer and sets mutationStatus success', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    await controller.update(
      PrinterUpdate(name: 'Voron2', moonrakerUrl: 'http://new'),
    );

    expect(repo.updateCalls, 1);
    expect(controller.state.printer?.name, 'Voron2');
    expect(
      controller.state.mutationStatus,
      PrintingPrinterMutationStatus.success,
    );
  });

  test(
    'testConnection() returns result without changing mutation status to success',
    () async {
      final repo = _FakeRepo()
        ..testResult = const PrinterTestResult(
          success: true,
          message: 'all good',
        );
      final controller = _controller(repo);
      await controller.load();
      final result = await controller.testConnection();

      expect(result.success, true);
      expect(
        controller.state.mutationStatus,
        PrintingPrinterMutationStatus.idle,
      );
    },
  );

  test('toggleEnabled updates printer and resets mutation', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    await controller.toggleEnabled(false);

    expect(controller.state.printer?.enabled, false);
    expect(controller.state.mutationStatus, PrintingPrinterMutationStatus.idle);
  });

  test('delete() sets mutationStatus success and calls repository', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    await controller.delete();

    expect(repo.deleteCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingPrinterMutationStatus.success,
    );
  });
}
