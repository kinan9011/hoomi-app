import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class TrashState {
  const TrashState({
    required this.data,
    this.busyIds = const {},
    this.sectionError,
  });

  const TrashState.initial()
    : data = const AsyncLoading(),
      busyIds = const {},
      sectionError = null;

  final AsyncValue<List<TrashItem>> data;

  /// Items with a restore or delete in flight.
  final Set<String> busyIds;
  final Object? sectionError;

  bool get isSubmitting => busyIds.isNotEmpty;

  TrashState copyWith({
    AsyncValue<List<TrashItem>>? data,
    Set<String>? busyIds,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return TrashState(
      data: data ?? this.data,
      busyIds: busyIds ?? this.busyIds,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final trashControllerProvider =
    StateNotifierProvider<TrashController, TrashState>((ref) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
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
      if (mounted) state = state.copyWith(data: AsyncData(items));
    } catch (error, stack) {
      if (_isCancel(error)) return;
      printError(error, stack, '[TrashController] load failed');
      if (mounted) state = state.copyWith(data: AsyncError(error, stack));
    }
  }

  /// Restores one item. Returns true on success.
  Future<bool> restoreItem(String id) => _mutate(
    id,
    () => _repository.restoreTrashItem(id, cancelToken: _cancelToken),
  );

  /// Deletes one item for good. Returns true on success.
  Future<bool> deletePermanently(String id) => _mutate(
    id,
    () => _repository.deleteTrashItemPermanently(id, cancelToken: _cancelToken),
  );

  /// Restores every item one by one (the backend has no bulk restore).
  /// Returns how many failed; failures stay in the list.
  Future<int> restoreAll() async {
    final items = List<TrashItem>.from(state.data.valueOrNull ?? []);
    var failed = 0;
    for (final item in items) {
      if (!mounted) break;
      if (!await restoreItem(item.id)) failed++;
    }
    return failed;
  }

  /// Deletes every trashed item for good (DELETE /trash/items). Returns how
  /// many the server deleted, or null on failure ([TrashState.sectionError]).
  Future<int?> emptyTrash() async {
    final items = state.data.valueOrNull ?? const <TrashItem>[];
    if (items.isEmpty || state.isSubmitting) return null;
    state = state.copyWith(
      busyIds: {for (final i in items) i.id},
      clearSectionError: true,
    );
    try {
      final deleted = await _repository.emptyTrash(cancelToken: _cancelToken);
      if (mounted) {
        state = state.copyWith(data: const AsyncData([]), busyIds: const {});
      }
      return deleted;
    } catch (error) {
      if (_isCancel(error)) return null;
      printError(error, null, '[TrashController] emptyTrash failed');
      if (mounted) {
        state = state.copyWith(busyIds: const {}, sectionError: error);
      }
      return null;
    }
  }

  Future<bool> _mutate(String id, Future<void> Function() call) async {
    if (state.busyIds.contains(id)) return false;
    state = state.copyWith(
      busyIds: {...state.busyIds, id},
      clearSectionError: true,
    );
    try {
      await call();
      if (!mounted) return true;
      final current = state.data.valueOrNull ?? [];
      state = state.copyWith(
        data: AsyncData(current.where((i) => i.id != id).toList()),
        busyIds: {...state.busyIds}..remove(id),
      );
      return true;
    } catch (error) {
      if (_isCancel(error)) return false;
      printError(error, null, '[TrashController] $id failed');
      if (mounted) {
        state = state.copyWith(
          busyIds: {...state.busyIds}..remove(id),
          sectionError: error,
        );
      }
      return false;
    }
  }

  static bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;
}
