import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';

class ToolsState {
  const ToolsState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.sectionError,
  });

  const ToolsState.initial()
    : isLoading = false,
      isSubmitting = false,
      sectionError = null;

  final bool isLoading;
  final bool isSubmitting;
  final String? sectionError;

  ToolsState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return ToolsState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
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

  /// Exports a backup of the specified modules and returns the bytes.
  /// Returns null on error (sectionError is set).
  Future<Uint8List?> exportBackup(List<String> modules) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final bytes = await _repository.exportBackup(modules, cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      return bytes;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      printError(e, null, '[ToolsController] exportBackup failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return null;
    } catch (error) {
      printError(error, null, '[ToolsController] exportBackup failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return null;
    }
  }

  /// Imports a backup archive. Returns true on success, false on error.
  Future<bool> importBackup(File file, String strategy) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.importBackup(file, strategy, cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[ToolsController] importBackup failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return false;
    } catch (error) {
      printError(error, null, '[ToolsController] importBackup failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return false;
    }
  }

  /// Runs a server-side maintenance utility. Returns true on success.
  Future<bool> runEnsureAssetIds() => _runUtility(_repository.runEnsureAssetIds);
  Future<bool> runEnsureImportRefs() => _runUtility(_repository.runEnsureImportRefs);
  Future<bool> runZeroItemTimeFields() => _runUtility(_repository.runZeroItemTimeFields);
  Future<bool> runSetPrimaryPhotos() => _runUtility(_repository.runSetPrimaryPhotos);
  Future<bool> runCreateMissingThumbnails() =>
      _runUtility(_repository.runCreateMissingThumbnails);

  Future<bool> _runUtility(
    Future<void> Function({CancelToken? cancelToken}) action,
  ) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await action(cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[ToolsController] utility action failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return false;
    } catch (error) {
      printError(error, null, '[ToolsController] utility action failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return false;
    }
  }

  /// Wipes all inventory items. Requires [confirmation] == 'DELETE' to proceed.
  /// Returns true on success, false if confirmation is wrong or on error.
  Future<bool> wipeInventory(String confirmation) async {
    if (confirmation != 'DELETE') return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.wipeInventory(cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[ToolsController] wipeInventory failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return false;
    } catch (error) {
      printError(error, null, '[ToolsController] wipeInventory failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return false;
    }
  }
}
