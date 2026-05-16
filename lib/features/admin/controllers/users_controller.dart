import 'package:flutter_riverpod/flutter_riverpod.dart';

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
      actionUserId: clearActionUserId ? null : (actionUserId ?? this.actionUserId),
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final usersControllerProvider =
    StateNotifierProvider<UsersController, UsersState>((ref) {
      return UsersController(repository: ref.read(adminRepositoryProvider));
    });

class UsersController extends StateNotifier<UsersState> {
  UsersController({required AdminRepository repository})
    : _repository = repository,
      super(const UsersState.initial());

  final AdminRepository _repository;

  Future<void> load() async => throw UnimplementedError();

  Future<void> loadMore() async => throw UnimplementedError();

  Future<void> setSearchQuery(String query) async => throw UnimplementedError();

  Future<void> blockUser(String userId) async => throw UnimplementedError();

  Future<void> unblockUser(String userId) async => throw UnimplementedError();

  Future<void> deleteUser(String userId) async => throw UnimplementedError();

  Future<void> assignRole(String userId, String role) async =>
      throw UnimplementedError();
}
