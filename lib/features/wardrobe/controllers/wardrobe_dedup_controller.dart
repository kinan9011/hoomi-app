// Wardrobe dedup controller (Phase 5).
//
// Manages exact & perceptual duplicate candidate comparisons for items,
// signal-level dismissals, and perceptual similarity feature flag status.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_dedup_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeDedupCompareStatus { initial, loading, loaded, empty, failure }

class WardrobeDedupState {
  const WardrobeDedupState({
    required this.status,
    required this.matches,
    required this.isRefreshing,
    this.error,
    required this.dismissStatus,
    this.dismissError,
  });

  const WardrobeDedupState.initial()
    : status = WardrobeDedupCompareStatus.initial,
      matches = const <WardrobeDedupMatch>[],
      isRefreshing = false,
      error = null,
      dismissStatus = WardrobeMutationStatus.idle,
      dismissError = null;

  final WardrobeDedupCompareStatus status;
  final List<WardrobeDedupMatch> matches;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus dismissStatus;
  final Object? dismissError;

  WardrobeDedupState copyWith({
    WardrobeDedupCompareStatus? status,
    List<WardrobeDedupMatch>? matches,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? dismissStatus,
    Object? dismissError,
    bool clearDismissError = false,
  }) {
    return WardrobeDedupState(
      status: status ?? this.status,
      matches: matches ?? this.matches,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      dismissStatus: dismissStatus ?? this.dismissStatus,
      dismissError: clearDismissError
          ? null
          : (dismissError ?? this.dismissError),
    );
  }
}

final wardrobeDedupCompareControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeDedupController, WardrobeDedupState, String>((ref, itemId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeDedupController(
        itemId: itemId,
        repository: ref.watch(wardrobeDedupRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class WardrobeDedupController extends StateNotifier<WardrobeDedupState> {
  WardrobeDedupController({
    required this.itemId,
    required WardrobeDedupRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeDedupState.initial());

  final String itemId;
  final WardrobeDedupRepository _repository;
  final CancelToken _cancelToken;

  Future<void> compare({
    String url = '',
    String productCode = '',
    String barcode = '',
  }) async {
    state = state.copyWith(
      status: WardrobeDedupCompareStatus.loading,
      clearError: true,
    );
    try {
      final matches = await _repository.compare(
        WardrobeDedupCompareRequest(
          itemId: itemId,
          url: url,
          productCode: productCode,
          barcode: barcode,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: matches.isEmpty
            ? WardrobeDedupCompareStatus.empty
            : WardrobeDedupCompareStatus.loaded,
        matches: matches,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeDedupController] compare failed');
      state = state.copyWith(
        status: WardrobeDedupCompareStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeDedupController] compare failed');
      state = state.copyWith(
        status: WardrobeDedupCompareStatus.failure,
        error: error,
      );
    }
  }

  Future<bool> dismissMatch({
    required String candidateItemId,
    String signalKind = WardrobeDedupSignalKind.exact,
  }) async {
    state = state.copyWith(
      dismissStatus: WardrobeMutationStatus.submitting,
      clearDismissError: true,
    );
    try {
      await _repository.dismiss(
        WardrobeDedupDismissRequest(
          sourceItemId: itemId,
          candidateItemId: candidateItemId,
          signalKind: signalKind,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        dismissStatus: WardrobeMutationStatus.success,
        matches: state.matches
            .map(
              (m) =>
                  m.candidateId == candidateItemId && m.signalKind == signalKind
                  ? m.copyWith(isDismissed: true, dismissedAt: DateTime.now())
                  : m,
            )
            .toList(growable: false),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeDedupController] dismissMatch failed');
      state = state.copyWith(
        dismissStatus: WardrobeMutationStatus.failure,
        dismissError: error,
      );
      return false;
    }
  }

  void clearDismissFeedback() {
    state = state.copyWith(
      dismissStatus: WardrobeMutationStatus.idle,
      clearDismissError: true,
    );
  }
}

final wardrobeDedupFlagStatusProvider =
    FutureProvider.autoDispose<WardrobeDedupFlagStatus>((ref) {
      final repository = ref.watch(wardrobeDedupRepositoryProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return repository.fetchFlagStatus(cancelToken: cancelToken);
    });
