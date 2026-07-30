import 'package:dio/dio.dart';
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
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final collectionControllerProvider =
    StateNotifierProvider<CollectionController, CollectionState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return CollectionController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class CollectionController extends StateNotifier<CollectionState> {
  CollectionController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const CollectionState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(groupInfo: const AsyncLoading());
    try {
      final data = await _repository.fetchGroup(cancelToken: _cancelToken);
      state = state.copyWith(groupInfo: AsyncData(data));
    } catch (error, stack) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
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
        cancelToken: _cancelToken,
      );
      await load();
      state = state.copyWith(isSaving: false);
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, null, '[CollectionController] save failed');
      state = state.copyWith(isSaving: false, sectionError: error.toString());
    }
  }
}
