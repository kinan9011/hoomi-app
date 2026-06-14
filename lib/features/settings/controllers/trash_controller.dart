import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class TrashState {
  const TrashState({
    required this.data,
    this.isSubmitting = false,
    this.sectionError,
  });

  const TrashState.initial()
    : data = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null;

  final AsyncValue<List<TrashItem>> data;
  final bool isSubmitting;
  final String? sectionError;

  TrashState copyWith({
    AsyncValue<List<TrashItem>>? data,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return TrashState(
      data: data ?? this.data,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final trashControllerProvider =
    StateNotifierProvider<TrashController, TrashState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TrashController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class TrashController extends StateNotifier<TrashState> {
  TrashController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TrashState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(data: const AsyncLoading(), clearSectionError: true);
    try {
      final items = await _repository.fetchTrash(cancelToken: _cancelToken);
      state = state.copyWith(data: AsyncData(items));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TrashController] load failed');
      state = state.copyWith(
        data: AsyncError(e, StackTrace.current),
        sectionError: e.toString(),
      );
    } catch (error, stack) {
      printError(error, stack, '[TrashController] load failed');
      state = state.copyWith(
        data: AsyncError(error, stack),
        sectionError: error.toString(),
      );
    }
  }

  Future<void> restoreItem(String id) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.restoreTrashItem(id, cancelToken: _cancelToken);
      final current = state.data.valueOrNull ?? [];
      state = state.copyWith(
        isSubmitting: false,
        data: AsyncData(current.where((i) => i.id != id).toList()),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TrashController] restoreItem failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
    } catch (error) {
      printError(error, null, '[TrashController] restoreItem failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
    }
  }

  Future<void> restoreAll() async {
    final items = List<TrashItem>.from(state.data.valueOrNull ?? []);
    for (final item in items) {
      await restoreItem(item.id);
    }
    await load();
  }
}
