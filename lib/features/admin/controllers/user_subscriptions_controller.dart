// ignore_for_file: unused_import

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class UserSubscriptionsState {
  const UserSubscriptionsState({
    required this.users,
    required this.tiers,
    required this.selectedUserIds,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    this.sectionError,
  });

  const UserSubscriptionsState.initial()
    : users = const AsyncLoading(),
      tiers = const [],
      selectedUserIds = const {},
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      sectionError = null;

  final AsyncValue<List<UserSubscription>> users;
  final List<SubscriptionTier> tiers;
  final Set<String> selectedUserIds;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? sectionError;

  UserSubscriptionsState copyWith({
    AsyncValue<List<UserSubscription>>? users,
    List<SubscriptionTier>? tiers,
    Set<String>? selectedUserIds,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return UserSubscriptionsState(
      users: users ?? this.users,
      tiers: tiers ?? this.tiers,
      selectedUserIds: selectedUserIds ?? this.selectedUserIds,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final userSubscriptionsControllerProvider =
    StateNotifierProvider<UserSubscriptionsController, UserSubscriptionsState>((
      ref,
    ) {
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
  static const _pageSize = 20;

  Future<void> load() async {
    state = state.copyWith(
      users: const AsyncLoading(),
      currentPage: 1,
      hasMore: true,
    );
    try {
      final result = await _repository.fetchUserSubscriptions(
        page: 1,
        pageSize: _pageSize,
        cancelToken: _cancelToken,
      );
      final tiers = await _repository.fetchTiers(cancelToken: _cancelToken);
      state = state.copyWith(
        users: AsyncData(result.items),
        tiers: tiers,
        currentPage: 1,
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[UserSubscriptionsController] load failed');
      state = state.copyWith(users: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[UserSubscriptionsController] load failed');
      state = state.copyWith(users: AsyncError(e, st));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    final existingData = state.users;
    if (existingData is! AsyncData<List<UserSubscription>>) return;
    final existingItems = existingData.value;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.currentPage + 1;
      final result = await _repository.fetchUserSubscriptions(
        page: nextPage,
        pageSize: _pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        users: AsyncData([...existingItems, ...result.items]),
        currentPage: nextPage,
        hasMore: (existingItems.length + result.items.length) < result.total,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UserSubscriptionsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    } catch (e) {
      printError(e, null, '[UserSubscriptionsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    }
  }

  Future<void> assignTier(String userId, String tierId) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.assignUserTier(
        userId,
        tierId,
        cancelToken: _cancelToken,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UserSubscriptionsController] assignTier failed');
      state = state.copyWith(sectionError: e.toString());
    } catch (error) {
      printError(
        error,
        null,
        '[UserSubscriptionsController] assignTier failed',
      );
      state = state.copyWith(sectionError: error.toString());
    }
  }

  Future<void> bulkAssign(List<String> userIds, String tierId) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.bulkAssignTier(
        userIds,
        tierId,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(selectedUserIds: {});
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[UserSubscriptionsController] bulkAssign failed');
      state = state.copyWith(sectionError: e.toString());
    } catch (error) {
      printError(
        error,
        null,
        '[UserSubscriptionsController] bulkAssign failed',
      );
      state = state.copyWith(sectionError: error.toString());
    }
  }

  void toggleSelect(String userId) {
    final updated = Set<String>.from(state.selectedUserIds);
    if (updated.contains(userId)) {
      updated.remove(userId);
    } else {
      updated.add(userId);
    }
    state = state.copyWith(selectedUserIds: updated);
  }

  void clearSelection() {
    state = state.copyWith(selectedUserIds: {});
  }
}
