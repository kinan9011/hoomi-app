// ignore_for_file: unused_import

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class CollectionsState {
  const CollectionsState({
    required this.collections,
    this.sectionError,
    this.deletingId,
  });

  const CollectionsState.initial()
    : collections = const AsyncLoading(),
      sectionError = null,
      deletingId = null;

  final AsyncValue<List<AdminCollection>> collections;
  final String? sectionError;
  final String? deletingId;

  CollectionsState copyWith({
    AsyncValue<List<AdminCollection>>? collections,
    String? sectionError,
    bool clearSectionError = false,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return CollectionsState(
      collections: collections ?? this.collections,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final collectionsControllerProvider =
    StateNotifierProvider<CollectionsController, CollectionsState>((ref) {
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

  Future<void> load() async {
    state = state.copyWith(collections: const AsyncLoading());
    try {
      final data = await _repository.fetchCollections(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(collections: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[CollectionsController] load failed');
      state = state.copyWith(collections: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[CollectionsController] load failed');
      state = state.copyWith(collections: AsyncError(error, stack));
    }
  }

  Future<void> deleteCollection(String collectionId) async {
    state = state.copyWith(deletingId: collectionId, clearSectionError: true);
    try {
      await _repository.deleteCollection(
        collectionId,
        cancelToken: _cancelToken,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[CollectionsController] deleteCollection failed');
      state = state.copyWith(clearDeletingId: true, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[CollectionsController] deleteCollection failed',
      );
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearDeletingId: true);
  }
}
