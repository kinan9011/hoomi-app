import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../auth/auth_controller.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// Which users the admin list shows.
enum AdminUserFilter { all, blocked, superusers }

/// How the admin user list is ordered.
enum AdminUserSort { name, email, newest }

class UsersState {
  const UsersState({
    required this.users,
    this.searchQuery = '',
    this.filter = AdminUserFilter.all,
    this.sort = AdminUserSort.name,
    this.actionUserId,
  });

  const UsersState.initial()
    : users = const AsyncLoading(),
      searchQuery = '',
      filter = AdminUserFilter.all,
      sort = AdminUserSort.name,
      actionUserId = null;

  /// Every user the backend returned, folded one per user.
  final AsyncValue<List<AdminUser>> users;
  final String searchQuery;
  final AdminUserFilter filter;
  final AdminUserSort sort;

  /// The user a block/unblock/delete is running for; one at a time.
  final String? actionUserId;

  /// [users] after search, filter and sort. The backend has no query
  /// parameters for any of these, so they run here.
  List<AdminUser> get visibleUsers {
    final all = users.valueOrNull ?? const <AdminUser>[];
    final q = searchQuery.trim().toLowerCase();
    final list = all.where((u) {
      switch (filter) {
        case AdminUserFilter.blocked:
          if (!u.isBlocked) return false;
        case AdminUserFilter.superusers:
          if (!u.isSuperuser) return false;
        case AdminUserFilter.all:
          break;
      }
      if (q.isEmpty) return true;
      return u.name.toLowerCase().contains(q) ||
          u.email.toLowerCase().contains(q) ||
          u.memberships.any(
            (m) =>
                m.groupName.toLowerCase().contains(q) ||
                m.roleName.toLowerCase().contains(q),
          );
    }).toList();
    int byName(AdminUser a, AdminUser b) =>
        _displayName(a).toLowerCase().compareTo(_displayName(b).toLowerCase());
    switch (sort) {
      case AdminUserSort.name:
        list.sort(byName);
      case AdminUserSort.email:
        list.sort(
          (a, b) => a.email.toLowerCase().compareTo(b.email.toLowerCase()),
        );
      case AdminUserSort.newest:
        list.sort((a, b) {
          final aj = a.joinedAt;
          final bj = b.joinedAt;
          if (aj == null && bj == null) return byName(a, b);
          if (aj == null) return 1;
          if (bj == null) return -1;
          return bj.compareTo(aj);
        });
    }
    return list;
  }

  static String _displayName(AdminUser u) =>
      u.name.trim().isEmpty ? u.email : u.name;

  UsersState copyWith({
    AsyncValue<List<AdminUser>>? users,
    String? searchQuery,
    AdminUserFilter? filter,
    AdminUserSort? sort,
    String? actionUserId,
    bool clearActionUserId = false,
  }) {
    return UsersState(
      users: users ?? this.users,
      searchQuery: searchQuery ?? this.searchQuery,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
      actionUserId: clearActionUserId
          ? null
          : (actionUserId ?? this.actionUserId),
    );
  }
}

/// The signed-in admin's user id. The backend refuses to block or delete
/// it, so the user list hides those actions for this row.
final adminCurrentUserIdProvider = Provider.autoDispose<String?>(
  (ref) => ref.watch(authControllerProvider.select((s) => s.user?.id)),
);

final usersControllerProvider =
    StateNotifierProvider.autoDispose<UsersController, UsersState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return UsersController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class UsersController extends StateNotifier<UsersState> {
  UsersController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const UsersState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads every user. A refresh keeps the current list on screen.
  Future<void> load() async {
    if (!state.users.hasValue) {
      state = state.copyWith(users: const AsyncLoading());
    }
    try {
      final users = await _repository.fetchUsers(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(users: AsyncData(users));
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[UsersController] load failed');
      if (mounted) state = state.copyWith(users: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[UsersController] load failed');
      if (mounted) state = state.copyWith(users: AsyncError(e, st));
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setFilter(AdminUserFilter filter) {
    state = state.copyWith(filter: filter);
  }

  void setSort(AdminUserSort sort) {
    state = state.copyWith(sort: sort);
  }

  /// Returns true when the backend accepted the change.
  Future<bool> blockUser(String userId) => _act(
    userId,
    'blockUser',
    () => _repository.blockUser(userId, cancelToken: _cancelToken),
    (users) => [
      for (final u in users) u.id == userId ? u.copyWith(isBlocked: true) : u,
    ],
  );

  /// Returns true when the backend accepted the change.
  Future<bool> unblockUser(String userId) => _act(
    userId,
    'unblockUser',
    () => _repository.unblockUser(userId, cancelToken: _cancelToken),
    (users) => [
      for (final u in users) u.id == userId ? u.copyWith(isBlocked: false) : u,
    ],
  );

  /// Returns true when the backend accepted the change.
  Future<bool> deleteUser(String userId) => _act(
    userId,
    'deleteUser',
    () => _repository.deleteUser(userId, cancelToken: _cancelToken),
    (users) => users.where((u) => u.id != userId).toList(),
  );

  /// Runs one user mutation, guarded against double submits, then applies
  /// [update] locally so the list keeps its scroll position.
  Future<bool> _act(
    String userId,
    String name,
    Future<void> Function() request,
    List<AdminUser> Function(List<AdminUser>) update,
  ) async {
    if (state.actionUserId != null) return false;
    state = state.copyWith(actionUserId: userId);
    try {
      await request();
    } on DioException catch (e, st) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, st, '[UsersController] $name failed');
      }
      if (mounted) state = state.copyWith(clearActionUserId: true);
      return false;
    } catch (e, st) {
      printError(e, st, '[UsersController] $name failed');
      if (mounted) state = state.copyWith(clearActionUserId: true);
      return false;
    }
    if (!mounted) return true;
    final current = state.users.valueOrNull;
    state = state.copyWith(
      users: current == null ? null : AsyncData(update(current)),
      clearActionUserId: true,
    );
    return true;
  }
}
