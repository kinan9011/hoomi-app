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
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final unblockRequestsControllerProvider =
    StateNotifierProvider<UnblockRequestsController, UnblockRequestsState>(
      (ref) => UnblockRequestsController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class UnblockRequestsController extends StateNotifier<UnblockRequestsState> {
  UnblockRequestsController({required AdminRepository repository})
    : _repository = repository,
      super(const UnblockRequestsState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(requests: const AsyncLoading());
    try {
      final data = await _repository.fetchUnblockRequests();
      state = state.copyWith(requests: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[UnblockRequestsController] load failed');
      state = state.copyWith(requests: AsyncError(error, stack));
    }
  }

  Future<void> approveRequest(String requestId) async {
    state = state.copyWith(
      actionRequestId: requestId,
      clearSectionError: true,
    );
    try {
      await _repository.approveUnblockRequest(requestId);
      await load();
    } catch (error) {
      printError(error, null, '[UnblockRequestsController] approveRequest failed');
      state = state.copyWith(
        clearActionRequestId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionRequestId: true);
  }

  Future<void> denyRequest(String requestId, String reason) async {
    state = state.copyWith(
      actionRequestId: requestId,
      clearSectionError: true,
    );
    try {
      await _repository.denyUnblockRequest(requestId, reason);
      await load();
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
