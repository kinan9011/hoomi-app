import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class CollectionsState {
  const CollectionsState({
    required this.collections,
    this.searchQuery = '',
    this.deletingId,
  });

  const CollectionsState.initial()
    : collections = const AsyncLoading(),
      searchQuery = '',
      deletingId = null;

  final AsyncValue<List<AdminCollection>> collections;
  final String searchQuery;
  final String? deletingId;

  /// [collections] whose name or an owner matches [searchQuery].
  List<AdminCollection> get visibleCollections {
    final all = collections.valueOrNull ?? const <AdminCollection>[];
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return all;
    return all
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.owners.any((o) => o.toLowerCase().contains(q)),
        )
        .toList();
  }

  CollectionsState copyWith({
    AsyncValue<List<AdminCollection>>? collections,
    String? searchQuery,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return CollectionsState(
      collections: collections ?? this.collections,
      searchQuery: searchQuery ?? this.searchQuery,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final collectionsControllerProvider =
    StateNotifierProvider.autoDispose<CollectionsController, CollectionsState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return CollectionsController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class CollectionsController extends StateNotifier<CollectionsState> {
  CollectionsController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const CollectionsState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads every collection. A refresh keeps the current list on screen so
  /// expanded member lists stay open.
  Future<void> load() async {
    if (!state.collections.hasValue) {
      state = state.copyWith(collections: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchCollections(
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(collections: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[CollectionsController] load failed');
      if (mounted) state = state.copyWith(collections: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[CollectionsController] load failed');
      if (mounted) {
        state = state.copyWith(collections: AsyncError(error, stack));
      }
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  /// Deletes a collection and all its data. Returns true on success.
  Future<bool> deleteCollection(String collectionId) async {
    if (state.deletingId != null) return false;
    state = state.copyWith(deletingId: collectionId);
    try {
      await _repository.deleteCollection(
        collectionId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (e, st) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, st, '[CollectionsController] deleteCollection failed');
      }
      if (mounted) state = state.copyWith(clearDeletingId: true);
      return false;
    } catch (e, st) {
      printError(e, st, '[CollectionsController] deleteCollection failed');
      if (mounted) state = state.copyWith(clearDeletingId: true);
      return false;
    }
    if (!mounted) return true;
    final current = state.collections.valueOrNull;
    state = state.copyWith(
      collections: current == null
          ? null
          : AsyncData(current.where((c) => c.id != collectionId).toList()),
      clearDeletingId: true,
    );
    return true;
  }
}
