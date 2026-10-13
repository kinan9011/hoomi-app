import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class MembersState {
  const MembersState({
    required this.members,
    required this.searchQuery,
    required this.isRemoving,
    this.removingId,
    this.sectionError,
  });

  const MembersState.initial()
    : members = const AsyncLoading(),
      searchQuery = '',
      isRemoving = false,
      removingId = null,
      sectionError = null;

  final AsyncValue<List<GroupMember>> members;
  final String searchQuery;
  final bool isRemoving;
  final String? removingId;
  final Object? sectionError;

  MembersState copyWith({
    AsyncValue<List<GroupMember>>? members,
    String? searchQuery,
    bool? isRemoving,
    String? removingId,
    bool clearRemovingId = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return MembersState(
      members: members ?? this.members,
      searchQuery: searchQuery ?? this.searchQuery,
      isRemoving: isRemoving ?? this.isRemoving,
      removingId: clearRemovingId ? null : (removingId ?? this.removingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final membersControllerProvider =
    StateNotifierProvider<MembersController, MembersState>((ref) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return MembersController(
        repository: ref.read(settingsRepositoryProvider),
        currentUserId: ref.read(authControllerProvider).user?.id ?? '',
        cancelToken: cancelToken,
      )..load();
    });

class MembersController extends StateNotifier<MembersState> {
  MembersController({
    required SettingsRepository repository,
    required String currentUserId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _currentUserId = currentUserId,
       _cancelToken = cancelToken,
       super(const MembersState.initial());

  final SettingsRepository _repository;
  final String _currentUserId;
  final CancelToken _cancelToken;

  List<GroupMember> get filteredMembers {
    final list = state.members.valueOrNull ?? [];
    final q = state.searchQuery.toLowerCase();
    if (q.isEmpty) return list;
    return list
        .where(
          (m) =>
              m.name.toLowerCase().contains(q) ||
              m.email.toLowerCase().contains(q),
        )
        .toList();
  }

  Future<void> load() async {
    state = state.copyWith(
      members: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final data = await _repository.fetchMembers(cancelToken: _cancelToken);
      state = state.copyWith(members: AsyncData(data));
    } catch (error, stack) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, stack, '[MembersController] load failed');
      state = state.copyWith(members: AsyncError(error, stack));
    }
  }

  Future<void> removeMember(String memberId) async {
    if (memberId == _currentUserId) return;
    state = state.copyWith(
      isRemoving: true,
      removingId: memberId,
      clearSectionError: true,
    );
    try {
      await _repository.removeMember(memberId, cancelToken: _cancelToken);
      final current = state.members;
      if (current is AsyncData<List<GroupMember>>) {
        final updated = current.value.where((m) => m.id != memberId).toList();
        state = state.copyWith(members: AsyncData(updated));
      }
      state = state.copyWith(isRemoving: false, clearRemovingId: true);
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[MembersController] removeMember failed');
      state = state.copyWith(
        isRemoving: false,
        clearRemovingId: true,
        sectionError: error,
      );
    }
  }

  /// Assigns the collection role [roleId] (named [roleName]) to a member.
  Future<void> updateMemberRole(
    String memberId,
    String roleId, {
    String? roleName,
  }) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.updateMemberRole(
        memberId,
        roleId,
        cancelToken: _cancelToken,
      );
      final current = state.members.valueOrNull;
      if (current != null) {
        state = state.copyWith(
          members: AsyncData([
            for (final m in current)
              m.id == memberId ? m.copyWith(roleId: roleId, role: roleName) : m,
          ]),
        );
      }
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[MembersController] updateMemberRole failed');
      state = state.copyWith(sectionError: error);
    }
  }

  void setSearchQuery(String q) {
    state = state.copyWith(searchQuery: q);
  }
}
