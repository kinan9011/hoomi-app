import 'package:flutter_riverpod/flutter_riverpod.dart';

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
      ),
    );

class UnblockRequestsController extends StateNotifier<UnblockRequestsState> {
  UnblockRequestsController({required AdminRepository repository})
    : _repository = repository,
      super(const UnblockRequestsState.initial());

  final AdminRepository _repository;

  Future<void> load() async => throw UnimplementedError();

  Future<void> approveRequest(String requestId) async =>
      throw UnimplementedError();

  Future<void> denyRequest(String requestId, String reason) async =>
      throw UnimplementedError();
}
