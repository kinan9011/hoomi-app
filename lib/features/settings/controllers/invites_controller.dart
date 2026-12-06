import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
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
  final Object? sectionError;

  InvitesState copyWith({
    AsyncValue<List<GroupInvitation>>? invitations,
    bool? isCreating,
    String? deletingId,
    bool clearDeletingId = false,
    Object? sectionError,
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
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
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
    state = state.copyWith(
      invitations: const AsyncLoading(),
      clearSectionError: true,
    );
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

  /// Creates an invitation and returns it with its one-time `token` (the
  /// list never shows the token again), or null on error.
  ///
  /// Joiners always get the Member role; the backend has no role option.
  Future<GroupInvitation?> createInvitation({
    int uses = 1,
    Duration validFor = const Duration(days: 7),
  }) async {
    if (state.isCreating) return null;
    state = state.copyWith(isCreating: true, clearSectionError: true);
    try {
      final newInvite = await _repository.createInvitation(
        uses: uses,
        validFor: validFor,
        cancelToken: _cancelToken,
      );
      final current = state.invitations.valueOrNull ?? [];
      state = state.copyWith(
        invitations: AsyncData([newInvite, ...current]),
        isCreating: false,
      );
      return newInvite;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return null;
      }
      printError(error, null, '[InvitesController] createInvitation failed');
      state = state.copyWith(isCreating: false, sectionError: error);
      return null;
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
        state = state.copyWith(invitations: AsyncData(updated));
      }
      state = state.copyWith(clearDeletingId: true);
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[InvitesController] deleteInvitation failed');
      state = state.copyWith(clearDeletingId: true, sectionError: error);
    }
  }
}
