import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum PrintingAnalyticsStatus { initial, loading, loaded, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingAnalyticsState {
  const PrintingAnalyticsState({
    required this.status,
    this.summary,
    this.consumption,
    this.breakdown,
    this.time,
    this.cost,
    this.error,
    required this.consumptionMonths,
  });

  const PrintingAnalyticsState.initial()
    : status = PrintingAnalyticsStatus.initial,
      summary = null,
      consumption = null,
      breakdown = null,
      time = null,
      cost = null,
      error = null,
      consumptionMonths = 6;

  final PrintingAnalyticsStatus status;
  final AnalyticsSummary? summary;
  final ConsumptionResponse? consumption;
  final BreakdownResponse? breakdown;
  final TimeBreakdownResponse? time;
  final CostBreakdownResponse? cost;
  final Object? error;
  final int consumptionMonths;

  PrintingAnalyticsState copyWith({
    PrintingAnalyticsStatus? status,
    AnalyticsSummary? summary,
    ConsumptionResponse? consumption,
    BreakdownResponse? breakdown,
    TimeBreakdownResponse? time,
    CostBreakdownResponse? cost,
    Object? error,
    bool clearError = false,
    int? consumptionMonths,
  }) {
    return PrintingAnalyticsState(
      status: status ?? this.status,
      summary: summary ?? this.summary,
      consumption: consumption ?? this.consumption,
      breakdown: breakdown ?? this.breakdown,
      time: time ?? this.time,
      cost: cost ?? this.cost,
      error: clearError ? null : (error ?? this.error),
      consumptionMonths: consumptionMonths ?? this.consumptionMonths,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingAnalyticsControllerProvider =
    StateNotifierProvider<PrintingAnalyticsController, PrintingAnalyticsState>((
      ref,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingAnalyticsController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingAnalyticsController
    extends StateNotifier<PrintingAnalyticsState> {
  PrintingAnalyticsController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingAnalyticsState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.summary == null
          ? PrintingAnalyticsStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final results = await Future.wait([
        _repository.fetchAnalyticsSummary(cancelToken: _cancelToken),
        _repository.fetchConsumption(
          months: state.consumptionMonths,
          cancelToken: _cancelToken,
        ),
        _repository.fetchBreakdown(cancelToken: _cancelToken),
        _repository.fetchTimeBreakdown(cancelToken: _cancelToken),
        _repository.fetchCostBreakdown(cancelToken: _cancelToken),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingAnalyticsStatus.loaded,
        summary: results[0] as AnalyticsSummary,
        consumption: results[1] as ConsumptionResponse,
        breakdown: results[2] as BreakdownResponse,
        time: results[3] as TimeBreakdownResponse,
        cost: results[4] as CostBreakdownResponse,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingAnalyticsController] load failed');
      state = state.copyWith(
        status: state.summary == null
            ? PrintingAnalyticsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingAnalyticsController] load failed');
      state = state.copyWith(
        status: state.summary == null
            ? PrintingAnalyticsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  Future<void> setConsumptionMonths(int months) async {
    state = state.copyWith(consumptionMonths: months);
    await load();
  }
}
