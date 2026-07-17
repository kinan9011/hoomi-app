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
  SpoolOut? updateResult;
  PrintJobOut? addJobResult;
  PrintJobOut? updateJobResult;

  int fetchSpoolCalls = 0;
  int fetchSpoolJobsCalls = 0;
  int adjustCalls = 0;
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
  Future<SpoolOut> updateSpool(
    String id,
    SpoolUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateSpoolCalls += 1;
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

PrintingSpoolDetailController _controller(_FakeDetailRepo repo) {
  return PrintingSpoolDetailController(
    spoolId: 'spool-1',
    repository: repo,
    cancelToken: CancelToken(),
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

  test('adjustWeight updates spool and sets mutationStatus success', () async {
    final repo = _FakeDetailRepo()
      ..adjustResult = SpoolOut(
        id: 'spool-1',
        weightTotal: 1000,
        weightRemaining: 200,
        percentRemaining: 20,
      );
    final controller = _controller(repo);
    await controller.load();
    await controller.adjustWeight(const WeightAdjustment(weightUsed: 100));

    expect(repo.adjustCalls, 1);
    expect(controller.state.mutationStatus, PrintingMutationStatus.success);
    expect(controller.state.spool?.weightRemaining, 200);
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
