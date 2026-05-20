import 'dart:io';
import 'dart:typed_data';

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
      return ToolsController(
        repository: ref.read(settingsRepositoryProvider),
      );
    });

class ToolsController extends StateNotifier<ToolsState> {
  ToolsController({required SettingsRepository repository})
    : _repository = repository,
      super(const ToolsState.initial());

  final SettingsRepository _repository;

  /// Exports a backup of the specified modules and returns the bytes.
  /// Returns null on error (sectionError is set).
  Future<Uint8List?> exportBackup(List<String> modules) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final bytes = await _repository.exportBackup(modules);
      state = state.copyWith(isSubmitting: false);
      return bytes;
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
      await _repository.importBackup(file, strategy);
      state = state.copyWith(isSubmitting: false);
      return true;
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
  Future<bool> runUtility(String action) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.runUtility(action);
      state = state.copyWith(isSubmitting: false);
      return true;
    } catch (error) {
      printError(error, null, '[ToolsController] runUtility failed');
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
      await _repository.wipeInventory();
      state = state.copyWith(isSubmitting: false);
      return true;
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
