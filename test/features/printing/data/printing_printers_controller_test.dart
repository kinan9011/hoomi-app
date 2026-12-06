import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  List<PrinterOut> printersResult = const [];
  PrinterOut? createResult;
  PrinterOut? updateResult;
  DioException? listError;

  int fetchCalls = 0;
  int createCalls = 0;
  int toggleCalls = 0;
  int deleteCalls = 0;

  @override
  Future<List<PrinterOut>> fetchPrinters({CancelToken? cancelToken}) async {
    fetchCalls += 1;
    if (listError != null) throw listError!;
    return printersResult;
  }

  @override
  Future<PrinterOut> createPrinter(
    PrinterCreate request, {
    CancelToken? cancelToken,
  }) async {
    createCalls += 1;
    return createResult ??
        PrinterOut(
          id: 'printer-new',
          name: request.name,
          moonrakerUrl: request.moonrakerUrl,
        );
  }

  @override
  Future<PrinterOut> updatePrinter(
    String id,
    PrinterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    return updateResult ??
        PrinterOut(
          id: id,
          name: request.name,
          moonrakerUrl: request.moonrakerUrl,
        );
  }

  @override
  Future<PrinterOut> togglePrinter(
    String id, {
    required bool enabled,
    CancelToken? cancelToken,
  }) async {
    toggleCalls += 1;
    return PrinterOut(
      id: id,
      name: 'toggled',
      moonrakerUrl: 'http://x',
      enabled: enabled,
    );
  }

  @override
  Future<void> deletePrinter(String id, {CancelToken? cancelToken}) async {
    deleteCalls += 1;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingPrintersController _controller(_FakeRepo repo) {
  return PrintingPrintersController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() fetches printers and reaches loaded status', () async {
    final repo = _FakeRepo()
      ..printersResult = [
        PrinterOut(id: 'p1', name: 'Voron', moonrakerUrl: 'http://voron'),
      ];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrintersStatus.loaded);
    expect(controller.state.printers, repo.printersResult);
    expect(repo.fetchCalls, 1);
  });

  test('load() transitions to empty when repository returns []', () async {
    final repo = _FakeRepo()..printersResult = const [];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrintersStatus.empty);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..listError = DioException(
        requestOptions: RequestOptions(path: '/printers'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingPrintersStatus.failure);
  });

  test(
    'createPrinter adds new printer and sets mutationStatus success',
    () async {
      final repo = _FakeRepo()
        ..printersResult = [
          PrinterOut(id: 'p1', name: 'Voron', moonrakerUrl: 'http://voron'),
        ];
      final controller = _controller(repo);
      await controller.load();
      await controller.createPrinter(
        PrinterCreate(name: 'Bambu', moonrakerUrl: 'http://bambu'),
      );

      expect(repo.createCalls, 1);
      expect(
        controller.state.mutationStatus,
        PrintingPrintersMutationStatus.success,
      );
      // After mutation, the controller re-loads so the list count grows.
      expect(repo.fetchCalls, greaterThanOrEqualTo(2));
    },
  );

  test(
    'toggleEnabled patches the printer in the list and resets mutation',
    () async {
      final repo = _FakeRepo()
        ..printersResult = [
          PrinterOut(
            id: 'p1',
            name: 'Voron',
            moonrakerUrl: 'http://voron',
            enabled: true,
          ),
        ];
      final controller = _controller(repo);
      await controller.load();
      await controller.toggleEnabled('p1', false);

      expect(repo.toggleCalls, 1);
      expect(controller.state.printers.first.enabled, false);
      expect(
        controller.state.mutationStatus,
        PrintingPrintersMutationStatus.idle,
      );
    },
  );

  test('Polling tick simulation: repeated load() updates the list', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);

    repo.printersResult = [
      PrinterOut(id: 'p1', name: 'Voron', moonrakerUrl: 'http://voron'),
    ];
    await controller.load();
    expect(controller.state.printers, hasLength(1));

    repo.printersResult = [
      ...repo.printersResult,
      PrinterOut(id: 'p2', name: 'Bambu', moonrakerUrl: 'http://bambu'),
    ];
    await controller.load();

    expect(controller.state.printers, hasLength(2));
    expect(repo.fetchCalls, 2);
  });
}
