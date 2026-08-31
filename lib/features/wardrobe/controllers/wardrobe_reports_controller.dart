// Wardrobe decision-reports controller (Phase 4) — `/wardrobe/reports`.
// Family keyed by verb (`keep`, `repair`, `sell`, `donate`, `replace`,
// `buy` — the exact closed set confirmed in reports.md, never owner-gated,
// read-only/informational). No mutation surface at all: reports are never
// turned into destructive actions here (per the plan's anti-pattern guard).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';

/// Exact closed set validated server-side — see reports.md.
const List<String> kWardrobeReportVerbs = <String>[
  'keep',
  'repair',
  'sell',
  'donate',
  'replace',
  'buy',
];

enum WardrobeReportStatus { initial, loading, loaded, failure }

class WardrobeReportState {
  const WardrobeReportState({
    required this.verb,
    required this.status,
    this.report,
    this.error,
    required this.isRefreshing,
  });

  WardrobeReportState.initial(this.verb)
    : status = WardrobeReportStatus.initial,
      report = null,
      error = null,
      isRefreshing = false;

  final String verb;
  final WardrobeReportStatus status;
  final WardrobeReport? report;
  final Object? error;
  final bool isRefreshing;

  WardrobeReportState copyWith({
    WardrobeReportStatus? status,
    WardrobeReport? report,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
  }) {
    return WardrobeReportState(
      verb: verb,
      status: status ?? this.status,
      report: report ?? this.report,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

final wardrobeReportControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeReportController, WardrobeReportState, String>((ref, verb) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeReportController(
        verb: verb,
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class WardrobeReportController extends StateNotifier<WardrobeReportState> {
  WardrobeReportController({
    required String verb,
    required WardrobePlanningRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(WardrobeReportState.initial(verb));

  final WardrobePlanningRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.report == null
          ? WardrobeReportStatus.loading
          : state.status,
      clearError: true,
    );
    await _fetch();
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _fetch() async {
    try {
      final report = await _repository.fetchReport(
        state.verb,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeReportStatus.loaded,
        report: report,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeReportController] load failed');
      state = state.copyWith(status: WardrobeReportStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeReportController] load failed');
      state = state.copyWith(
        status: WardrobeReportStatus.failure,
        error: error,
      );
    }
  }
}
