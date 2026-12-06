import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_analytics_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  AnalyticsSummary summary = const AnalyticsSummary();
  ConsumptionResponse consumption = const ConsumptionResponse();
  BreakdownResponse breakdown = const BreakdownResponse();
  TimeBreakdownResponse time = const TimeBreakdownResponse();
  CostBreakdownResponse cost = const CostBreakdownResponse();
  DioException? error;
  int summaryCalls = 0;
  int consumptionCalls = 0;
  int breakdownCalls = 0;
  int timeCalls = 0;
  int costCalls = 0;

  @override
  Future<AnalyticsSummary> fetchAnalyticsSummary({
    CancelToken? cancelToken,
  }) async {
    summaryCalls += 1;
    if (error != null) throw error!;
    return summary;
  }

  @override
  Future<ConsumptionResponse> fetchConsumption({
    int months = 6,
    CancelToken? cancelToken,
  }) async {
    consumptionCalls += 1;
    if (error != null) throw error!;
    return consumption;
  }

  @override
  Future<BreakdownResponse> fetchBreakdown({CancelToken? cancelToken}) async {
    breakdownCalls += 1;
    if (error != null) throw error!;
    return breakdown;
  }

  @override
  Future<TimeBreakdownResponse> fetchTimeBreakdown({
    CancelToken? cancelToken,
  }) async {
    timeCalls += 1;
    if (error != null) throw error!;
    return time;
  }

  @override
  Future<CostBreakdownResponse> fetchCostBreakdown({
    CancelToken? cancelToken,
  }) async {
    costCalls += 1;
    if (error != null) throw error!;
    return cost;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingAnalyticsController _controller(_FakeRepo repo) {
  return PrintingAnalyticsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() reaches loaded status with all 5 endpoints', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingAnalyticsStatus.loaded);
    expect(repo.summaryCalls, 1);
    expect(repo.consumptionCalls, 1);
    expect(repo.breakdownCalls, 1);
    expect(repo.timeCalls, 1);
    expect(repo.costCalls, 1);
  });

  test('load() sets failure when any endpoint throws', () async {
    final repo = _FakeRepo()
      ..error = DioException(
        requestOptions: RequestOptions(path: '/analytics/summary'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingAnalyticsStatus.failure);
  });

  test('setConsumptionMonths re-fetches with new range', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    final callsBefore = repo.consumptionCalls;
    await controller.setConsumptionMonths(12);

    expect(controller.state.consumptionMonths, 12);
    expect(repo.consumptionCalls, callsBefore + 1);
  });

  test('refresh() re-runs load without changing months', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    final summaryBefore = repo.summaryCalls;
    await controller.refresh();

    expect(controller.state.consumptionMonths, 6);
    expect(repo.summaryCalls, summaryBefore + 1);
  });

  test('load() stores all 5 endpoint responses in state', () async {
    final repo = _FakeRepo()
      ..summary = const AnalyticsSummary(totalSpools: 5)
      ..consumption = const ConsumptionResponse(
        months: [ConsumptionMonth(month: '2026-01', weightUsedG: 50)],
      )
      ..breakdown = const BreakdownResponse(
        byMaterial: [MaterialBreakdown(material: 'PLA', spoolCount: 3)],
      )
      ..time = const TimeBreakdownResponse(hasPrinters: true)
      ..cost = const CostBreakdownResponse(
        byMaterial: [CostBreakdownItem(material: 'PLA', totalSpend: 12.5)],
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.summary?.totalSpools, 5);
    expect(controller.state.consumption?.months, hasLength(1));
    expect(controller.state.breakdown?.byMaterial, hasLength(1));
    expect(controller.state.time?.hasPrinters, true);
    expect(controller.state.cost?.byMaterial, hasLength(1));
  });
}
