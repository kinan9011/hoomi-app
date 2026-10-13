import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class UserSubscriptionsState {
  const UserSubscriptionsState({
    required this.users,
    this.selectedUserIds = const {},
    this.searchQuery = '',
    this.assigningUserId,
    this.isBulkApplying = false,
  });

  const UserSubscriptionsState.initial()
    : users = const AsyncLoading(),
      selectedUserIds = const {},
      searchQuery = '',
      assigningUserId = null,
      isBulkApplying = false;

  final AsyncValue<List<UserSubscription>> users;
  final Set<String> selectedUserIds;
  final String searchQuery;
  final String? assigningUserId;
  final bool isBulkApplying;

  bool get isBusy => assigningUserId != null || isBulkApplying;

  /// [users] matching [searchQuery] by name or email.
  List<UserSubscription> get visibleUsers {
    final all = users.valueOrNull ?? const <UserSubscription>[];
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return all;
    return all
        .where(
          (u) =>
              u.userName.toLowerCase().contains(q) ||
              u.userEmail.toLowerCase().contains(q),
        )
        .toList();
  }

  UserSubscriptionsState copyWith({
    AsyncValue<List<UserSubscription>>? users,
    Set<String>? selectedUserIds,
    String? searchQuery,
    String? assigningUserId,
    bool clearAssigningUserId = false,
    bool? isBulkApplying,
  }) {
    return UserSubscriptionsState(
      users: users ?? this.users,
      selectedUserIds: selectedUserIds ?? this.selectedUserIds,
      searchQuery: searchQuery ?? this.searchQuery,
      assigningUserId: clearAssigningUserId
          ? null
          : (assigningUserId ?? this.assigningUserId),
      isBulkApplying: isBulkApplying ?? this.isBulkApplying,
    );
  }
}

final userSubscriptionsControllerProvider =
    StateNotifierProvider.autoDispose<
      UserSubscriptionsController,
      UserSubscriptionsState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return UserSubscriptionsController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class UserSubscriptionsController
    extends StateNotifier<UserSubscriptionsState> {
  UserSubscriptionsController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const UserSubscriptionsState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads every user with their subscription. A refresh keeps the current
  /// list on screen.
  Future<void> load() async {
    if (!state.users.hasValue) {
      state = state.copyWith(users: const AsyncLoading());
    }
    try {
      final users = await _repository.fetchUserSubscriptions(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final ids = {for (final u in users) u.userId};
      state = state.copyWith(
        users: AsyncData(users),
        selectedUserIds: state.selectedUserIds.intersection(ids),
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[UserSubscriptionsController] load failed');
      if (mounted) state = state.copyWith(users: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[UserSubscriptionsController] load failed');
      if (mounted) state = state.copyWith(users: AsyncError(e, st));
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  /// Gives [userId] the tier. A null [expiresAt] never expires.
  /// Returns true on success.
  Future<bool> assignTier(
    String userId,
    String tierId, {
    DateTime? expiresAt,
    String? notes,
  }) async {
    if (state.isBusy) return false;
    state = state.copyWith(assigningUserId: userId);
    try {
      await _repository.assignUserTier(
        userId,
        tierId,
        expiresAt: expiresAt,
        notes: notes,
        cancelToken: _cancelToken,
      );
    } on DioException catch (e, st) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, st, '[UserSubscriptionsController] assignTier failed');
      }
      if (mounted) state = state.copyWith(clearAssigningUserId: true);
      return false;
    } catch (e, st) {
      printError(e, st, '[UserSubscriptionsController] assignTier failed');
      if (mounted) state = state.copyWith(clearAssigningUserId: true);
      return false;
    }
    if (!mounted) return true;
    state = state.copyWith(clearAssigningUserId: true);
    await load();
    return true;
  }

  /// Gives every selected user [tierId]. Returns how many failed; users that
  /// succeeded leave the selection so a retry only hits the failures.
  /// Returns null when nothing ran (busy or empty selection).
  Future<int?> bulkAssign(String tierId) async {
    final ids = state.selectedUserIds.toList();
    if (state.isBusy || ids.isEmpty) return null;
    state = state.copyWith(isBulkApplying: true);
    List<String> failed;
    try {
      failed = await _repository.bulkAssignTier(
        ids,
        tierId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) rethrow;
      return null;
    } finally {
      if (mounted) state = state.copyWith(isBulkApplying: false);
    }
    if (!mounted) return failed.length;
    state = state.copyWith(selectedUserIds: failed.toSet());
    await load();
    return failed.length;
  }

  void toggleSelect(String userId) {
    final updated = Set<String>.from(state.selectedUserIds);
    if (!updated.remove(userId)) updated.add(userId);
    state = state.copyWith(selectedUserIds: updated);
  }

  /// Selects every user currently visible, or clears them when all are
  /// already selected.
  void toggleSelectVisible() {
    final visible = {for (final u in state.visibleUsers) u.userId};
    final allSelected =
        visible.isNotEmpty && state.selectedUserIds.containsAll(visible);
    state = state.copyWith(
      selectedUserIds: allSelected
          ? state.selectedUserIds.difference(visible)
          : state.selectedUserIds.union(visible),
    );
  }

  void clearSelection() {
    state = state.copyWith(selectedUserIds: const {});
  }
}
