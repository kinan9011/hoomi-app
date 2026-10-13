import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/import_job_status_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';

/// Phase 22 (v2.3) — polling-controller unit tests.
///
/// Drives the controller with a faked repository that advances through the
/// terminal-state machine and asserts:
///   - terminal `completed`/`failed` auto-stop the loop
///   - exponential backoff respects the min/max bounds
///   - 30-iteration-with-no-update surfaces a `stalled` error
///   - `cancel()` marks the state `cancelled` and stops the loop
///   - `retry()` calls the repository and remounts polling on the same id
void main() {
  late FakeRepo repo;
  late ImportJobStatusController controller;
  late Duration backoffMin;
  late Duration backoffMax;

  setUp(() {
    repo = FakeRepo();
    backoffMin = const Duration(milliseconds: 1);
    backoffMax = const Duration(milliseconds: 5);
    controller = ImportJobStatusController(
      repository: repo,
      backoffMin: backoffMin,
      backoffMax: backoffMax,
      stallThreshold: 3,
      // Use a seeded Random; jitter may vary slightly but stays in-bounds.
      random: Random(42),
    );
  });

  tearDown(() {
    controller.dispose();
  });

  test('start(jobId) marks status polling and fetches job', () async {
    repo.script = List.generate(
      5,
      (i) => _job(
        status: 'processing',
        updatedAtMs: 100 + i, // monotonic so the stall guard never trips
      ),
    );
    controller.start('job-1');
    await _pump();
    expect(controller.state.status, ImportJobPollStatus.polling);
    expect(controller.state.jobId, 'job-1');
    expect(controller.state.job?.status, 'processing');
    expect(controller.state.iterations, greaterThanOrEqualTo(1));
  });

  test('completed status flips state to completed and stops polling', () async {
    repo.script = [
      _job(status: 'processing', updatedAtMs: 100),
      _job(status: 'completed', updatedAtMs: 200),
    ];
    controller.start('job-2');
    await _pump();
    await _pump();
    expect(controller.state.status, ImportJobPollStatus.completed);
    expect(controller.state.job?.status, 'completed');
  });

  test('failed status flips state to failed and stops polling', () async {
    repo.script = [
      _job(status: 'processing', updatedAtMs: 100),
      _job(status: 'failed', updatedAtMs: 200, errorMessage: 'bad CSV header'),
    ];
    controller.start('job-3');
    await _pump();
    await _pump();
    expect(controller.state.status, ImportJobPollStatus.failed);
    expect(controller.state.job?.errorMessage, 'bad CSV header');
  });

  test(
    'stall: no updatedAtMs advance for >= stallThreshold flips to stalled',
    () async {
      repo.script = List.generate(
        10,
        (_) => _job(status: 'processing', updatedAtMs: 100),
      );
      controller.start('job-4');
      for (var i = 0; i < 6; i++) {
        await _pump();
      }
      expect(controller.state.status, ImportJobPollStatus.stalled);
      expect(controller.state.noProgressCount, greaterThanOrEqualTo(3));
    },
  );

  test('cancel() flips state to cancelled and stops polling', () async {
    repo.script = List.generate(
      10,
      (_) => _job(status: 'processing', updatedAtMs: 100),
    );
    controller.start('job-5');
    await _pump();
    controller.cancel();
    expect(controller.state.status, ImportJobPollStatus.cancelled);
  });

  test(
    'retry() calls repository.retryImportJob and remounts polling',
    () async {
      repo.script = [
        _job(status: 'failed', updatedAtMs: 100, errorMessage: 'x'),
        _job(status: 'pending', updatedAtMs: 200),
      ];
      controller.start('job-6');
      await _pump();
      expect(controller.state.status, ImportJobPollStatus.failed);
      await controller.retry();
      await _pump();
      expect(controller.state.status, ImportJobPollStatus.polling);
      expect(controller.state.job?.status, 'pending');
      expect(repo.retryCalls, 1);
    },
  );

  test('persistent poll errors stop as stalled instead of spinning', () async {
    // Empty script → every fetch throws (think 404 / offline). Without the
    // consecutive-error cap the success-path stall guard never fires.
    repo.script = const [];
    controller.start('job-err');
    for (var i = 0; i < 12; i++) {
      await _pump();
    }
    expect(controller.state.status, ImportJobPollStatus.stalled);
    expect(controller.state.lastError, isNotNull);
  });

  test('server-side cancelled status is terminal', () async {
    repo.script = [_job(status: 'cancelled', updatedAtMs: 100)];
    controller.start('job-c');
    await _pump();
    expect(controller.state.status, ImportJobPollStatus.cancelled);
  });

  test(
    'resume() restarts polling after a stall without a server retry',
    () async {
      repo.script = List.generate(
        10,
        (_) => _job(status: 'processing', updatedAtMs: 100),
      );
      controller.start('job-r');
      for (var i = 0; i < 6; i++) {
        await _pump();
      }
      expect(controller.state.status, ImportJobPollStatus.stalled);
      repo.script = [_job(status: 'completed', updatedAtMs: 500)];
      controller.resume();
      expect(controller.state.status, ImportJobPollStatus.polling);
      await _pump();
      expect(controller.state.status, ImportJobPollStatus.completed);
      expect(repo.retryCalls, 0);
    },
  );

  test('provider disposal does not double-dispose the controller', () async {
    final providerRepo = FakeRepo()
      ..script = [_job(status: 'processing', updatedAtMs: 1)];
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(providerRepo)],
    );
    final sub = container.listen(
      importJobStatusControllerProvider('job-p'),
      (_, _) {},
    );
    expect(sub.read().status, ImportJobPollStatus.polling);
    sub.close();
    // Pre-fix, ref.onDispose(controller.dispose) + the provider's own
    // dispose tripped StateNotifier's "already disposed" assertion here.
    expect(container.dispose, returnsNormally);
  });

  test('nextBackoff stays within bounds and never exceeds max', () {
    final dur0 = controller.nextBackoff(0);
    final dur20 = controller.nextBackoff(20);
    expect(
      dur0.inMilliseconds,
      inInclusiveRange(backoffMin.inMilliseconds, backoffMax.inMilliseconds),
    );
    // The cap kicks in at iteration 12 (1 << 12 = 4096ms with 1ms base).
    expect(dur20.inMilliseconds, lessThanOrEqualTo(backoffMax.inMilliseconds));
  });
}

Future<void> _pump() => Future<void>.delayed(const Duration(milliseconds: 8));

ImportJobOut _job({
  required String status,
  required int updatedAtMs,
  String errorMessage = '',
  int rowsProcessed = 0,
  int totalRows = 100,
  int inserted = 0,
  int skipped = 0,
  int failed = 0,
}) {
  return ImportJobOut(
    jobId: 'job-test',
    jobType: 'import.transactions',
    status: status,
    retryCount: 0,
    errorMessage: errorMessage,
    rowsProcessed: rowsProcessed,
    totalRows: totalRows,
    inserted: inserted,
    skipped: skipped,
    failed: failed,
    createdAtMs: 100,
    updatedAtMs: updatedAtMs,
  );
}

class FakeRepo extends ExpensesRepository {
  FakeRepo() : super(_stubDio());

  static Dio _stubDio() {
    return Dio(BaseOptions(baseUrl: 'https://test.local'));
  }

  List<ImportJobOut> script = const [];
  int _idx = 0;
  int retryCalls = 0;

  @override
  Future<ImportJobOut> fetchImportJob(
    String id, {
    CancelToken? cancelToken,
  }) async {
    if (_idx >= script.length) {
      return script.isEmpty
          ? throw StateError('script exhausted')
          : script.last;
    }
    return script[_idx++];
  }

  @override
  Future<ImportJobOut> retryImportJob(
    String id, {
    CancelToken? cancelToken,
  }) async {
    retryCalls += 1;
    return ImportJobOut(
      jobId: id,
      jobType: 'import.transactions',
      status: 'pending',
      retryCount: 0,
      errorMessage: '',
      rowsProcessed: 0,
      totalRows: 0,
      inserted: 0,
      skipped: 0,
      failed: 0,
      createdAtMs: 200,
      updatedAtMs: 200,
    );
  }
}
