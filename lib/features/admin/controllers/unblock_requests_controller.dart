import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// Status filter for the unblock request list. [all] sends no filter.
enum UnblockRequestFilter {
  pending('pending'),
  approved('approved'),
  denied('denied'),
  all(null);

  const UnblockRequestFilter(this.status);

  /// The backend `?status=` value.
  final String? status;
}

/// Pending unblock requests, for the admin navigation badge.
final adminPendingUnblockCountProvider = FutureProvider.autoDispose<int>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return ref
      .read(adminRepositoryProvider)
      .fetchPendingUnblockCount(cancelToken: cancelToken);
});

class UnblockRequestsState {
  const UnblockRequestsState({
    required this.requests,
    this.filter = UnblockRequestFilter.pending,
    this.actionRequestId,
  });

  const UnblockRequestsState.initial()
    : requests = const AsyncLoading(),
      filter = UnblockRequestFilter.pending,
      actionRequestId = null;

  final AsyncValue<List<UnblockRequest>> requests;
  final UnblockRequestFilter filter;

  /// The request an approve/deny is running for; one at a time.
  final String? actionRequestId;

  UnblockRequestsState copyWith({
    AsyncValue<List<UnblockRequest>>? requests,
    UnblockRequestFilter? filter,
    String? actionRequestId,
    bool clearActionRequestId = false,
  }) {
    return UnblockRequestsState(
      requests: requests ?? this.requests,
      filter: filter ?? this.filter,
      actionRequestId: clearActionRequestId
          ? null
          : (actionRequestId ?? this.actionRequestId),
    );
  }
}

final unblockRequestsControllerProvider =
    StateNotifierProvider.autoDispose<
      UnblockRequestsController,
      UnblockRequestsState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return UnblockRequestsController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
        onDecided: () => ref.invalidate(adminPendingUnblockCountProvider),
      )..load();
    });

class UnblockRequestsController extends StateNotifier<UnblockRequestsState> {
  UnblockRequestsController({
    required AdminRepository repository,
    required CancelToken cancelToken,
    void Function()? onDecided,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onDecided = onDecided,
       super(const UnblockRequestsState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;
  final void Function()? _onDecided;

  /// Loads requests for the current filter. A refresh of the same filter
  /// keeps the current list on screen.
  Future<void> load() async {
    final filter = state.filter;
    if (!state.requests.hasValue) {
      state = state.copyWith(requests: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchUnblockRequests(
        status: filter.status,
        cancelToken: _cancelToken,
      );
      // A filter change while this was in flight owns the list now.
      if (!mounted || state.filter != filter) return;
      state = state.copyWith(requests: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[UnblockRequestsController] load failed');
      if (mounted && state.filter == filter) {
        state = state.copyWith(requests: AsyncError(e, stack));
      }
    } catch (error, stack) {
      printError(error, stack, '[UnblockRequestsController] load failed');
      if (mounted && state.filter == filter) {
        state = state.copyWith(requests: AsyncError(error, stack));
      }
    }
  }

  Future<void> setFilter(UnblockRequestFilter filter) async {
    if (filter == state.filter) return;
    state = state.copyWith(filter: filter, requests: const AsyncLoading());
    await load();
  }

  /// Approves the request; the backend also unblocks the user.
  /// Returns true on success.
  Future<bool> approveRequest(String requestId) => _decide(
    requestId,
    'approveRequest',
    () =>
        _repository.approveUnblockRequest(requestId, cancelToken: _cancelToken),
  );

  /// Denies the request with an optional [reason] shown to the user.
  /// Returns true on success.
  Future<bool> denyRequest(String requestId, String reason) => _decide(
    requestId,
    'denyRequest',
    () => _repository.denyUnblockRequest(
      requestId,
      reason.trim(),
      cancelToken: _cancelToken,
    ),
  );

  Future<bool> _decide(
    String requestId,
    String name,
    Future<void> Function() request,
  ) async {
    if (state.actionRequestId != null) return false;
    state = state.copyWith(actionRequestId: requestId);
    try {
      await request();
    } on DioException catch (e, st) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, st, '[UnblockRequestsController] $name failed');
      }
      if (mounted) state = state.copyWith(clearActionRequestId: true);
      return false;
    } catch (e, st) {
      printError(e, st, '[UnblockRequestsController] $name failed');
      if (mounted) state = state.copyWith(clearActionRequestId: true);
      return false;
    }
    if (!mounted) return true;
    state = state.copyWith(clearActionRequestId: true);
    _onDecided?.call();
    await load();
    return true;
  }
}
