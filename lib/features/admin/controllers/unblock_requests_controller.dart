import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class UnblockRequestsState {
  const UnblockRequestsState({
    required this.requests,
    this.actionRequestId,
    this.sectionError,
  });

  const UnblockRequestsState.initial()
    : requests = const AsyncLoading(),
      actionRequestId = null,
      sectionError = null;

  final AsyncValue<List<UnblockRequest>> requests;
  final String? actionRequestId;
  final String? sectionError;

  UnblockRequestsState copyWith({
    AsyncValue<List<UnblockRequest>>? requests,
    String? actionRequestId,
    bool clearActionRequestId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return UnblockRequestsState(
      requests: requests ?? this.requests,
      actionRequestId: clearActionRequestId
          ? null
          : (actionRequestId ?? this.actionRequestId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final unblockRequestsControllerProvider =
    StateNotifierProvider<UnblockRequestsController, UnblockRequestsState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return UnblockRequestsController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class UnblockRequestsController extends StateNotifier<UnblockRequestsState> {
  UnblockRequestsController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const UnblockRequestsState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(requests: const AsyncLoading());
    try {
      final data = await _repository.fetchUnblockRequests(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(requests: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[UnblockRequestsController] load failed');
      state = state.copyWith(requests: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[UnblockRequestsController] load failed');
      state = state.copyWith(requests: AsyncError(error, stack));
    }
  }

  Future<void> approveRequest(String requestId) async {
    state = state.copyWith(actionRequestId: requestId, clearSectionError: true);
    try {
      await _repository.approveUnblockRequest(
        requestId,
        cancelToken: _cancelToken,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UnblockRequestsController] approveRequest failed');
      state = state.copyWith(
        clearActionRequestId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[UnblockRequestsController] approveRequest failed',
      );
      state = state.copyWith(
        clearActionRequestId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionRequestId: true);
  }

  Future<void> denyRequest(String requestId, String reason) async {
    state = state.copyWith(actionRequestId: requestId, clearSectionError: true);
    try {
      await _repository.denyUnblockRequest(
        requestId,
        reason,
        cancelToken: _cancelToken,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UnblockRequestsController] denyRequest failed');
      state = state.copyWith(
        clearActionRequestId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (error) {
      printError(error, null, '[UnblockRequestsController] denyRequest failed');
      state = state.copyWith(
        clearActionRequestId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionRequestId: true);
  }
}
