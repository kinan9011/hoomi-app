import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';

/// The server-side maintenance actions on the Tools screen.
enum ToolsAction {
  ensureAssetIds,
  setPrimaryPhotos,
  createMissingThumbnails,
  zeroItemTimeFields,
  ensureImportRefs,
  wipeInventory,
}

class ToolsState {
  const ToolsState({this.running, this.sectionError});

  const ToolsState.initial() : running = null, sectionError = null;

  /// The action in flight, if any. Only one runs at a time.
  final ToolsAction? running;
  final Object? sectionError;

  bool get isSubmitting => running != null;

  /// Kept for callers that predate [running]; nothing loads on open.
  bool get isLoading => false;

  ToolsState copyWith({
    ToolsAction? running,
    bool clearRunning = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return ToolsState(
      running: clearRunning ? null : (running ?? this.running),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final toolsControllerProvider =
    StateNotifierProvider<ToolsController, ToolsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ToolsController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class ToolsController extends StateNotifier<ToolsState> {
  ToolsController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ToolsState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  /// Runs a maintenance action. Returns how many records it changed, or
  /// null when it failed (then [ToolsState.sectionError] holds the error).
  Future<int?> run(ToolsAction action) => switch (action) {
    ToolsAction.ensureAssetIds => _run(
      action,
      () => _repository.runEnsureAssetIds(cancelToken: _cancelToken),
    ),
    ToolsAction.setPrimaryPhotos => _run(
      action,
      () => _repository.runSetPrimaryPhotos(cancelToken: _cancelToken),
    ),
    ToolsAction.createMissingThumbnails => _run(
      action,
      () => _repository.runCreateMissingThumbnails(cancelToken: _cancelToken),
    ),
    ToolsAction.zeroItemTimeFields => _run(
      action,
      () => _repository.runZeroItemTimeFields(cancelToken: _cancelToken),
    ),
    ToolsAction.ensureImportRefs => _run(
      action,
      () => _repository.runEnsureImportRefs(cancelToken: _cancelToken),
    ),
    ToolsAction.wipeInventory => wipeInventory('DELETE'),
  };

  /// Permanently deletes every item. Requires [confirmation] == 'DELETE'
  /// (the backend has no confirmation of its own). Returns the number of
  /// deleted items, or null when not confirmed or on error.
  Future<int?> wipeInventory(
    String confirmation, {
    bool wipeTags = false,
    bool wipeLocations = false,
    bool wipeMaintenance = false,
  }) async {
    if (confirmation != 'DELETE') return null;
    return _run(
      ToolsAction.wipeInventory,
      () => _repository.wipeInventory(
        wipeTags: wipeTags,
        wipeLocations: wipeLocations,
        wipeMaintenance: wipeMaintenance,
        cancelToken: _cancelToken,
      ),
    );
  }

  Future<int?> _run(ToolsAction action, Future<int> Function() call) async {
    if (state.isSubmitting) return null;
    state = state.copyWith(running: action, clearSectionError: true);
    try {
      final completed = await call();
      if (mounted) state = state.copyWith(clearRunning: true);
      return completed;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return null;
      }
      printError(error, null, '[ToolsController] $action failed');
      if (mounted) {
        state = state.copyWith(clearRunning: true, sectionError: error);
      }
      return null;
    }
  }
}
