import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

class TrashBinState {
  const TrashBinState({
    required this.data,
    this.isSubmitting = false,
    this.sectionError,
    this.busyIds = const <String>{},
  });

  const TrashBinState.initial()
    : data = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null,
      busyIds = const <String>{};

  final AsyncValue<List<ItemTrashOut>> data;
  final bool isSubmitting;

  /// Diagnostic text of the last failure (logged, not shown verbatim — the
  /// screen renders a localized message when this is non-null).
  final String? sectionError;

  /// Rows with a restore/delete in flight; only those show a spinner.
  final Set<String> busyIds;

  TrashBinState copyWith({
    AsyncValue<List<ItemTrashOut>>? data,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
    Set<String>? busyIds,
  }) {
    return TrashBinState(
      data: data ?? this.data,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      busyIds: busyIds ?? this.busyIds,
    );
  }
}

final trashBinControllerProvider =
    StateNotifierProvider.autoDispose<TrashBinController, TrashBinState>((ref) {
      // Reload for the new collection after a group switch.
      ref.watch(activeGroupIdProvider.select((id) => id));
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
    // Keep showing the current rows during pull-to-refresh.
    state = state.copyWith(
      data: state.data.hasValue ? state.data : const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final result = await _repository.fetchTrashItems(
        cancelToken: _cancelToken,
      );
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

  Future<bool> restoreItem(String id) => _mutate(
    id,
    () => _repository.restoreTrashItem(id, cancelToken: _cancelToken),
    'restoreItem',
  );

  Future<bool> permanentlyDelete(String id) => _mutate(
    id,
    () => _repository.permanentlyDeleteTrashItem(id, cancelToken: _cancelToken),
    'permanentlyDelete',
  );

  /// Permanently deletes everything in the trash in one request
  /// (`DELETE /trash/items`). Returns how many listed items are left: 0 on
  /// success, all of them when the request failed.
  Future<int> emptyTrash() async {
    final listed = (state.data.valueOrNull ?? const <ItemTrashOut>[]).length;
    if (state.isSubmitting) return listed;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.purgeTrash(cancelToken: _cancelToken);
      if (!mounted) return 0;
      state = state.copyWith(
        isSubmitting: false,
        data: const AsyncData(<ItemTrashOut>[]),
      );
      return 0;
    } catch (error) {
      if (!mounted) return listed;
      if (error is! DioException || error.type != DioExceptionType.cancel) {
        printError(error, null, '[TrashBinController] emptyTrash failed');
      }
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return listed;
    }
  }

  Future<bool> _mutate(
    String id,
    Future<void> Function() request,
    String label,
  ) async {
    if (state.busyIds.contains(id)) return false;
    state = state.copyWith(
      isSubmitting: true,
      busyIds: {...state.busyIds, id},
      clearSectionError: true,
    );
    try {
      await request();
      if (!mounted) return true;
      final current = state.data.valueOrNull ?? const <ItemTrashOut>[];
      final busy = {...state.busyIds}..remove(id);
      state = state.copyWith(
        isSubmitting: busy.isNotEmpty,
        busyIds: busy,
        data: AsyncData(current.where((i) => i.id != id).toList()),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return false;
      }
      printError(error, null, '[TrashBinController] $label failed');
      final busy = {...state.busyIds}..remove(id);
      state = state.copyWith(
        isSubmitting: busy.isNotEmpty,
        busyIds: busy,
        sectionError: error.toString(),
      );
      return false;
    }
  }
}
