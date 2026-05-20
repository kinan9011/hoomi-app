// ignore_for_file: unused_import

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
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final collectionsControllerProvider =
    StateNotifierProvider<CollectionsController, CollectionsState>(
      (ref) => CollectionsController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class CollectionsController extends StateNotifier<CollectionsState> {
  CollectionsController({required AdminRepository repository})
    : _repository = repository,
      super(const CollectionsState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(collections: const AsyncLoading());
    try {
      final data = await _repository.fetchCollections();
      state = state.copyWith(collections: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[CollectionsController] load failed');
      state = state.copyWith(collections: AsyncError(error, stack));
    }
  }

  Future<void> deleteCollection(String collectionId) async {
    state = state.copyWith(deletingId: collectionId, clearSectionError: true);
    try {
      await _repository.deleteCollection(collectionId);
      await load();
    } catch (error) {
      printError(error, null, '[CollectionsController] deleteCollection failed');
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearDeletingId: true);
  }
}
