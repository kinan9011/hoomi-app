import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

class TrashBinState {
  const TrashBinState({
    required this.data,
    this.isSubmitting = false,
    this.sectionError,
  });

  const TrashBinState.initial()
    : data = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null;

  final AsyncValue<List<ItemTrashOut>> data;
  final bool isSubmitting;
  final String? sectionError;

  TrashBinState copyWith({
    AsyncValue<List<ItemTrashOut>>? data,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return TrashBinState(
      data: data ?? this.data,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final trashBinControllerProvider =
    StateNotifierProvider.autoDispose<TrashBinController, TrashBinState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TrashBinController(
        repository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class TrashBinController extends StateNotifier<TrashBinState> {
  TrashBinController({
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TrashBinState.initial());

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(data: const AsyncLoading(), clearSectionError: true);
    try {
      final result =
          await _repository.fetchTrashItems(cancelToken: _cancelToken);
      state = state.copyWith(data: AsyncData(result.items));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TrashBinController] load failed');
      state = state.copyWith(
        data: AsyncError(e, StackTrace.current),
        sectionError: e.toString(),
      );
    } catch (error, stack) {
      printError(error, stack, '[TrashBinController] load failed');
      state = state.copyWith(
        data: AsyncError(error, stack),
        sectionError: error.toString(),
      );
    }
  }

  Future<bool> restoreItem(String id) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.restoreTrashItem(id, cancelToken: _cancelToken);
      final current = state.data.valueOrNull ?? [];
      state = state.copyWith(
        isSubmitting: false,
        data: AsyncData(current.where((i) => i.id != id).toList()),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[TrashBinController] restoreItem failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return false;
    } catch (error) {
      printError(error, null, '[TrashBinController] restoreItem failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return false;
    }
  }

  Future<bool> permanentlyDelete(String id) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.permanentlyDeleteTrashItem(
        id,
        cancelToken: _cancelToken,
      );
      final current = state.data.valueOrNull ?? [];
      state = state.copyWith(
        isSubmitting: false,
        data: AsyncData(current.where((i) => i.id != id).toList()),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[TrashBinController] permanentlyDelete failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return false;
    } catch (error) {
      printError(error, null, '[TrashBinController] permanentlyDelete failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return false;
    }
  }
}
