import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeDetailRepo implements PrintingRepository {
  SpoolOut spoolResult;
  List<PrintJobOut> jobsResult = const [];
  DioException? spoolError;
  NotFoundException? notFoundError;
  SpoolOut? adjustResult;
  SpoolOut? useResult;
  SpoolOut? measureResult;
  SpoolOut? updateResult;
  PrintJobOut? addJobResult;
  PrintJobOut? updateJobResult;
  SpoolUpdate? lastUpdate;
  Object? updateError;

  int fetchSpoolCalls = 0;
  int fetchSpoolJobsCalls = 0;
  int adjustCalls = 0;
  int useCalls = 0;
  int measureCalls = 0;
  int updateSpoolCalls = 0;
  int addJobCalls = 0;
  int deleteJobCalls = 0;

  _FakeDetailRepo({SpoolOut? spool})
    : spoolResult =
          spool ??
          SpoolOut(
            id: 'spool-1',
            weightTotal: 1000,
            weightRemaining: 500,
            percentRemaining: 50,
          );

  @override
  Future<SpoolOut> fetchSpool(String id, {CancelToken? cancelToken}) async {
    fetchSpoolCalls += 1;
    if (notFoundError != null) throw notFoundError!;
    if (spoolError != null) throw spoolError!;
    return spoolResult;
  }

  @override
  Future<List<PrintJobOut>> fetchSpoolJobs(
    String spoolId, {
    int? limit = 100,
    CancelToken? cancelToken,
  }) async {
    fetchSpoolJobsCalls += 1;
    return jobsResult;
  }

  @override
  Future<SpoolOut> adjustSpoolWeight(
    String id,
    WeightAdjustment request, {
    CancelToken? cancelToken,
  }) async {
    adjustCalls += 1;
    return adjustResult ?? spoolResult;
  }

  @override
  Future<SpoolOut> useSpool(
    String id,
    SpoolUseRequest request, {
    CancelToken? cancelToken,
  }) async {
    useCalls += 1;
    return useResult ?? spoolResult;
  }

  @override
  Future<SpoolOut> measureSpool(
    String id,
    SpoolMeasureRequest request, {
    CancelToken? cancelToken,
  }) async {
    measureCalls += 1;
    return measureResult ?? spoolResult;
  }

  @override
  Future<SpoolOut> updateSpool(
    String id,
    SpoolUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateSpoolCalls += 1;
    lastUpdate = request;
    if (updateError != null) throw updateError!;
    return updateResult ?? spoolResult;
  }

  @override
  Future<PrintJobOut> createPrintJob(
    String spoolId,
    PrintJobCreate request, {
    CancelToken? cancelToken,
  }) async {
    addJobCalls += 1;
    return addJobResult ??
        PrintJobOut(
          id: 'job-new',
          spoolId: spoolId,
          printedAt: DateTime.now(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<PrintJobOut> updatePrintJob(
    String id,
    PrintJobUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateJobResult ??= PrintJobOut(
      id: id,
      spoolId: 'spool-1',
      printedAt: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return updateJobResult!;
  }

  @override
  Future<void> deletePrintJob(String id, {CancelToken? cancelToken}) async {
    deleteJobCalls += 1;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingSpoolDetailController _controller(
  _FakeDetailRepo repo, {
  void Function()? onSpoolChanged,
}) {
  return PrintingSpoolDetailController(
    spoolId: 'spool-1',
    repository: repo,
    cancelToken: CancelToken(),
    onSpoolChanged: onSpoolChanged,
  );
}

void main() {
  test('load() reaches loaded status with both spool and jobs', () async {
    final repo = _FakeDetailRepo();
    repo.jobsResult = [
      PrintJobOut(
        id: 'job-1',
        spoolId: 'spool-1',
        printedAt: DateTime(2026, 1, 1),
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      ),
    ];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingSpoolDetailStatus.loaded);
    expect(controller.state.spool?.id, 'spool-1');
    expect(controller.state.jobs, hasLength(1));
    expect(repo.fetchSpoolCalls, 1);
    expect(repo.fetchSpoolJobsCalls, 1);
  });

  test(
    'load() sets notFound when repository throws NotFoundException',
    () async {
      final repo = _FakeDetailRepo()
        ..notFoundError = const NotFoundException(message: 'missing');
      final controller = _controller(repo);
      await controller.load();

      expect(controller.state.status, PrintingSpoolDetailStatus.notFound);
    },
  );

  test(
    'load() sets failure when repository throws non-NotFound error',
    () async {
      final repo = _FakeDetailRepo()
        ..spoolError = DioException(
          requestOptions: RequestOptions(path: '/spool/1'),
          type: DioExceptionType.badResponse,
        );
      final controller = _controller(repo);
      await controller.load();

      expect(controller.state.status, PrintingSpoolDetailStatus.failure);
    },
  );

  test('adjustWeight routes through useSpool with computed delta', () async {
    final repo = _FakeDetailRepo()
      ..spoolResult = SpoolOut(
        id: 'spool-1',
        weightTotal: 1000,
        weightUsed: 500,
        weightRemaining: 500,
        percentRemaining: 50,
      )
      ..useResult = SpoolOut(
        id: 'spool-1',
        weightTotal: 1000,
        weightUsed: 600,
        weightRemaining: 400,
        percentRemaining: 40,
      );
    final controller = _controller(repo);
    await controller.load();
    // Loaded spool weightUsed=500. Adjust to weightUsed=600 → delta=+100.
    await controller.adjustWeight(const WeightAdjustment(weightUsed: 600));

    expect(repo.useCalls, 1);
    expect(repo.adjustCalls, 0);
    expect(controller.state.mutationStatus, PrintingMutationStatus.success);
    expect(controller.state.spool?.weightUsed, 600);
  });

  test('adjustWeight no-op when value matches current', () async {
    final repo = _FakeDetailRepo()
      ..spoolResult = SpoolOut(
        id: 'spool-1',
        weightTotal: 1000,
        weightUsed: 500,
        weightRemaining: 500,
        percentRemaining: 50,
      );
    final controller = _controller(repo);
    await controller.load();
    await controller.adjustWeight(const WeightAdjustment(weightUsed: 500));

    expect(repo.useCalls, 0);
    expect(repo.adjustCalls, 0);
  });

  test(
    'adjustWeight restores (negative delta) via PATCH adjust-weight',
    () async {
      final repo = _FakeDetailRepo()
        ..spoolResult = SpoolOut(
          id: 'spool-1',
          weightTotal: 1000,
          weightUsed: 500,
          weightRemaining: 500,
          percentRemaining: 50,
        );
      final controller = _controller(repo);
      await controller.load();
      // Restore from 500 to 400: /use rejects negatives, the absolute PATCH
      // (server ApplyDelta) accepts it.
      await controller.adjustWeight(const WeightAdjustment(weightUsed: 400));

      expect(repo.useCalls, 0);
      expect(repo.adjustCalls, 1);
      expect(controller.state.mutationStatus, PrintingMutationStatus.success);
    },
  );

  test('updateSpool leaves locationId out when omitted (PRT3)', () async {
    // Backend PUT now leaves an omitted locationId untouched.
    final repo = _FakeDetailRepo(
      spool: const SpoolOut(id: 'spool-1', locationId: 'loc-1'),
    );
    final controller = _controller(repo);
    await controller.load();

    await controller.updateSpool(const SpoolUpdate(archived: true));

    expect(
      spoolUpdateToJson(repo.lastUpdate!).containsKey('locationId'),
      isFalse,
    );
  });

  test('updateSpool keeps an explicit location clear', () async {
    final repo = _FakeDetailRepo(
      spool: const SpoolOut(id: 'spool-1', locationId: 'loc-1'),
    );
    final controller = _controller(repo);
    await controller.load();

    await controller.updateSpool(const SpoolUpdate(clearLocationId: true));

    final json = spoolUpdateToJson(repo.lastUpdate!);
    expect(json.containsKey('locationId'), isTrue);
    expect(json['locationId'], isNull);
  });

  test('updateSpool rethrows so the form does not report success', () async {
    final repo = _FakeDetailRepo()
      ..updateError = const ValidationException(message: 'bad');
    final controller = _controller(repo);
    await controller.load();

    await expectLater(
      controller.updateSpool(const SpoolUpdate(notes: 'x')),
      throwsA(isA<ValidationException>()),
    );
    expect(controller.state.mutationStatus, PrintingMutationStatus.failure);
  });

  test('addJob re-reads the spool and notifies the list', () async {
    // A completed job deducts weight server-side.
    final repo = _FakeDetailRepo();
    var notified = 0;
    final controller = _controller(repo, onSpoolChanged: () => notified++);
    await controller.load();
    repo.spoolResult = const SpoolOut(id: 'spool-1', weightUsed: 42);

    await controller.addJob(
      PrintJobCreate(name: 'Benchy', weightUsed: 42, printedAt: DateTime.now()),
    );

    expect(repo.fetchSpoolCalls, 2);
    expect(controller.state.spool?.weightUsed, 42);
    expect(notified, 1);
  });

  test('addJob prepends new job and sets mutationStatus success', () async {
    final repo = _FakeDetailRepo();
    repo.jobsResult = [
      PrintJobOut(
        id: 'job-1',
        spoolId: 'spool-1',
        printedAt: DateTime(2026, 1, 1),
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      ),
    ];
    final controller = _controller(repo);
    await controller.load();

    await controller.addJob(
      PrintJobCreate(name: 'Benchy', weightUsed: 5, printedAt: DateTime.now()),
    );

    expect(repo.addJobCalls, 1);
    expect(controller.state.mutationStatus, PrintingMutationStatus.success);
    expect(controller.state.jobs.first.id, 'job-new');
  });

  test('deleteJob removes job from local state', () async {
    final repo = _FakeDetailRepo();
    repo.jobsResult = [
      PrintJobOut(
        id: 'job-1',
        spoolId: 'spool-1',
        printedAt: DateTime(2026, 1, 1),
        createdAt: DateTime(2026, 1, 1),
        updatedAt: DateTime(2026, 1, 1),
      ),
      PrintJobOut(
        id: 'job-2',
        spoolId: 'spool-1',
        printedAt: DateTime(2026, 1, 2),
        createdAt: DateTime(2026, 1, 2),
        updatedAt: DateTime(2026, 1, 2),
      ),
    ];
    final controller = _controller(repo);
    await controller.load();

    await controller.deleteJob('job-1');

    expect(repo.deleteJobCalls, 1);
    expect(controller.state.jobs.map((j) => j.id), ['job-2']);
  });
}
