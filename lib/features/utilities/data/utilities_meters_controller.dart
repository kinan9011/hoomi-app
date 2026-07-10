import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum UtilitiesMetersStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class UtilitiesMetersState {
  const UtilitiesMetersState({
    required this.status,
    required this.meters,
    required this.meterStatsById,
    required this.isLoadingStats,
    this.error,
    this.backgroundError = false,
  });

  const UtilitiesMetersState.initial()
    : status = UtilitiesMetersStatus.initial,
      meters = const <MeterOut>[],
      meterStatsById = const <String, MeterStatsOut>{},
      isLoadingStats = false,
      error = null,
      backgroundError = false;

  final UtilitiesMetersStatus status;
  final List<MeterOut> meters;
  final Map<String, MeterStatsOut> meterStatsById;
  final bool isLoadingStats;
  final Object? error;
  final bool backgroundError;

  UtilitiesMetersState copyWith({
    UtilitiesMetersStatus? status,
    List<MeterOut>? meters,
    Map<String, MeterStatsOut>? meterStatsById,
    bool? isLoadingStats,
    Object? error,
    bool? backgroundError,
    bool clearError = false,
    bool clearBackgroundError = false,
  }) {
    return UtilitiesMetersState(
      status: status ?? this.status,
      meters: meters ?? this.meters,
      meterStatsById: meterStatsById ?? this.meterStatsById,
      isLoadingStats: isLoadingStats ?? this.isLoadingStats,
      error: clearError ? null : (error ?? this.error),
      backgroundError: clearBackgroundError
          ? false
          : (backgroundError ?? this.backgroundError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final utilitiesMetersControllerProvider =
    StateNotifierProvider<UtilitiesMetersController, UtilitiesMetersState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return UtilitiesMetersController(
        repository: ref.read(utilitiesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class UtilitiesMetersController extends StateNotifier<UtilitiesMetersState> {
  UtilitiesMetersController({
    required UtilitiesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const UtilitiesMetersState.initial());

  final UtilitiesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.meters.isEmpty
          ? UtilitiesMetersStatus.loading
          : state.status,
      clearError: true,
      clearBackgroundError: true,
    );

    try {
      final meters = await _repository.fetchMeters(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: meters.isEmpty
            ? UtilitiesMetersStatus.empty
            : UtilitiesMetersStatus.loaded,
        meters: meters,
        meterStatsById: const <String, MeterStatsOut>{},
        isLoadingStats: meters.isNotEmpty,
        clearError: true,
      );

      if (meters.isEmpty) return;

      final results = await Future.wait<MeterStatsOut>(
        meters.map(
          (m) => _repository
              .fetchMeterStats(m.id, cancelToken: _cancelToken)
              .onError<MeterStatsOut>((_, __) => _placeholderStats(m.id)),
        ),
      );
      if (!mounted) return;
      state = state.copyWith(
        meterStatsById: <String, MeterStatsOut>{
          for (final stats in results) stats.meterId: stats,
        },
        isLoadingStats: false,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[UtilitiesMetersController] load failed');
      if (state.meters.isEmpty) {
        state = state.copyWith(
          status: UtilitiesMetersStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[UtilitiesMetersController] load failed');
      if (state.meters.isEmpty) {
        state = state.copyWith(
          status: UtilitiesMetersStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    }
  }

  Future<void> refresh() => load();

  void clearBackgroundError() {
    state = state.copyWith(clearBackgroundError: true);
  }

  static MeterStatsOut _placeholderStats(String meterId) {
    return MeterStatsOut(
      meterId: meterId,
      periodStart: DateTime.fromMillisecondsSinceEpoch(0),
      periodEnd: DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
