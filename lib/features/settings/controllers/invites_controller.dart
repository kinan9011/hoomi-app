import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class InvitesState {
  const InvitesState({
    required this.invitations,
    required this.isCreating,
    this.deletingId,
    this.sectionError,
  });

  const InvitesState.initial()
    : invitations = const AsyncLoading(),
      isCreating = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupInvitation>> invitations;
  final bool isCreating;
  final String? deletingId;
  final String? sectionError;

  InvitesState copyWith({
    AsyncValue<List<GroupInvitation>>? invitations,
    bool? isCreating,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return InvitesState(
      invitations: invitations ?? this.invitations,
      isCreating: isCreating ?? this.isCreating,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final invitesControllerProvider =
    StateNotifierProvider<InvitesController, InvitesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return InvitesController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class InvitesController extends StateNotifier<InvitesState> {
  InvitesController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const InvitesState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(invitations: const AsyncLoading());
    try {
      final data = await _repository.fetchInvitations(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(invitations: AsyncData(data));
    } catch (error, stack) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, stack, '[InvitesController] load failed');
      state = state.copyWith(invitations: AsyncError(error, stack));
    }
  }

  Future<void> createInvitation({String? role}) async {
    state = state.copyWith(isCreating: true, clearSectionError: true);
    try {
      final newInvite = await _repository.createInvitation(
        role: role,
        cancelToken: _cancelToken,
      );
      final current = state.invitations.valueOrNull ?? [];
      state = state.copyWith(
        invitations: AsyncData([newInvite, ...current]),
        isCreating: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[InvitesController] createInvitation failed');
      state = state.copyWith(isCreating: false, sectionError: error.toString());
    }
  }

  Future<void> deleteInvitation(String invitationId) async {
    state = state.copyWith(deletingId: invitationId, clearSectionError: true);
    try {
      await _repository.deleteInvitation(
        invitationId,
        cancelToken: _cancelToken,
      );
      final current = state.invitations;
      if (current is AsyncData<List<GroupInvitation>>) {
        final updated = current.value
            .where((i) => i.id != invitationId)
            .toList();
        state = state.copyWith(
          invitations: AsyncData(updated),
          clearDeletingId: true,
        );
      }
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[InvitesController] deleteInvitation failed');
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: error.toString(),
      );
    }
  }
}
