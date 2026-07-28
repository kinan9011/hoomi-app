import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class UsersState {
  const UsersState({
    required this.users,
    required this.searchQuery,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    this.actionUserId,
    this.sectionError,
  });

  const UsersState.initial()
    : users = const AsyncLoading(),
      searchQuery = '',
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      actionUserId = null,
      sectionError = null;

  final AsyncValue<List<AdminUser>> users;
  final String searchQuery;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? actionUserId;
  final String? sectionError;

  UsersState copyWith({
    AsyncValue<List<AdminUser>>? users,
    String? searchQuery,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    String? actionUserId,
    bool clearActionUserId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return UsersState(
      users: users ?? this.users,
      searchQuery: searchQuery ?? this.searchQuery,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      actionUserId: clearActionUserId
          ? null
          : (actionUserId ?? this.actionUserId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final usersControllerProvider =
    StateNotifierProvider<UsersController, UsersState>((ref) {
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
  static const _pageSize = 20;

  Future<void> load() async {
    state = state.copyWith(
      users: const AsyncLoading(),
      currentPage: 1,
      hasMore: true,
    );
    try {
      final result = await _repository.fetchUsers(
        page: 1,
        pageSize: _pageSize,
        query: state.searchQuery,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(users: AsyncData(result.items), currentPage: 1);
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[UsersController] load failed');
      state = state.copyWith(users: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[UsersController] load failed');
      state = state.copyWith(users: AsyncError(e, st));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    final existingItems = (state.users as AsyncData<List<AdminUser>>).value;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.currentPage + 1;
      final result = await _repository.fetchUsers(
        page: nextPage,
        pageSize: _pageSize,
        query: state.searchQuery,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        users: AsyncData([...existingItems, ...result.items]),
        currentPage: nextPage,
        hasMore: result.items.length == _pageSize,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UsersController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    } catch (e) {
      printError(e, null, '[UsersController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    }
  }

  Future<void> setSearchQuery(String query) async {
    state = state.copyWith(searchQuery: query, currentPage: 1);
    await load();
  }

  Future<void> blockUser(String userId) async {
    if (state.actionUserId != null) return;
    state = state.copyWith(actionUserId: userId, clearSectionError: true);
    try {
      await _repository.blockUser(userId, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UsersController] blockUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (e) {
      printError(e, null, '[UsersController] blockUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionUserId: true);
  }

  Future<void> unblockUser(String userId) async {
    if (state.actionUserId != null) return;
    state = state.copyWith(actionUserId: userId, clearSectionError: true);
    try {
      await _repository.unblockUser(userId, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UsersController] unblockUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (e) {
      printError(e, null, '[UsersController] unblockUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionUserId: true);
  }

  Future<void> deleteUser(String userId) async {
    if (state.actionUserId != null) return;
    state = state.copyWith(actionUserId: userId, clearSectionError: true);
    try {
      await _repository.deleteUser(userId, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UsersController] deleteUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (e) {
      printError(e, null, '[UsersController] deleteUser failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionUserId: true);
  }

  Future<void> assignRole(String userId, String role) async {
    if (state.actionUserId != null) return;
    state = state.copyWith(actionUserId: userId, clearSectionError: true);
    try {
      await _repository.assignRole(userId, role, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UsersController] assignRole failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    } catch (e) {
      printError(e, null, '[UsersController] assignRole failed');
      state = state.copyWith(
        clearActionUserId: true,
        sectionError: e.toString(),
      );
      return;
    }
    state = state.copyWith(clearActionUserId: true);
  }
}
