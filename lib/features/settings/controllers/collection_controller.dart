import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class CollectionState {
  const CollectionState({
    required this.groupInfo,
    required this.isSaving,
    this.sectionError,
  });

  const CollectionState.initial()
    : groupInfo = const AsyncLoading(),
      isSaving = false,
      sectionError = null;

  final AsyncValue<GroupInfo> groupInfo;
  final bool isSaving;
  final String? sectionError;

  CollectionState copyWith({
    AsyncValue<GroupInfo>? groupInfo,
    bool? isSaving,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return CollectionState(
      groupInfo: groupInfo ?? this.groupInfo,
      isSaving: isSaving ?? this.isSaving,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final collectionControllerProvider =
    StateNotifierProvider<CollectionController, CollectionState>((ref) {
      return CollectionController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });

class CollectionController extends StateNotifier<CollectionState> {
  CollectionController({required SettingsRepository repository})
    : _repository = repository,
      super(const CollectionState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(groupInfo: const AsyncLoading());
    try {
      final data = await _repository.fetchGroup();
      state = state.copyWith(groupInfo: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[CollectionController] load failed');
      state = state.copyWith(groupInfo: AsyncError(error, stack));
    }
  }

  Future<void> save({
    required String name,
    required String currency,
    required int warrantyAlertDays,
  }) async {
    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      await _repository.updateGroup(
        name: name,
        currency: currency,
        warrantyAlertDays: warrantyAlertDays,
      );
      await load();
      state = state.copyWith(isSaving: false);
    } catch (error) {
      printError(error, null, '[CollectionController] save failed');
      state = state.copyWith(isSaving: false, sectionError: error.toString());
    }
  }
}
