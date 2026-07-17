// Phase 111 — Format preferences controller.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── State ────────────────────────────────────────────────────────────────────

enum FormatPreferencesStatus { loading, loaded, saving, saved, error }

class FormatPreferencesState {
  const FormatPreferencesState({
    required this.status,
    required this.preferences,
    required this.error,
  });

  const FormatPreferencesState.initial()
    : status = FormatPreferencesStatus.loading,
      preferences = null,
      error = null;

  final FormatPreferencesStatus status;
  final FormatPreferences? preferences;
  final Object? error;

  FormatPreferencesState copyWith({
    FormatPreferencesStatus? status,
    FormatPreferences? preferences,
    Object? error,
    bool clearError = false,
  }) {
    return FormatPreferencesState(
      status: status ?? this.status,
      preferences: preferences ?? this.preferences,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Controller ───────────────────────────────────────────────────────────────

class FormatPreferencesController
    extends StateNotifier<FormatPreferencesState> {
  FormatPreferencesController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const FormatPreferencesState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: FormatPreferencesStatus.loading,
      clearError: true,
    );
    try {
      final p = await _repository.fetchFormatPreferences(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: FormatPreferencesStatus.loaded,
        preferences: p,
        clearError: true,
      );
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[FormatPreferencesController] load failed');
      state = state.copyWith(
        status: FormatPreferencesStatus.error,
        error: error,
      );
    }
  }

  /// Local draft used by the form. Does NOT mutate remote state until
  /// [save] is called.
  void updateDraft(FormatPreferences next) {
    state = state.copyWith(preferences: next);
  }

  Future<bool> save(FormatPreferences next) async {
    state = state.copyWith(
      status: FormatPreferencesStatus.saving,
      clearError: true,
    );
    try {
      final saved = await _repository.setFormatPreferences(
        next,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(
        status: FormatPreferencesStatus.saved,
        preferences: saved,
        clearError: true,
      );
      return true;
    } catch (error, st) {
      if (!mounted) return false;
      printError(error, st, '[FormatPreferencesController] save failed');
      state = state.copyWith(
        status: FormatPreferencesStatus.error,
        error: error,
      );
      return false;
    }
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final formatPreferencesControllerProvider =
    StateNotifierProvider.autoDispose<
      FormatPreferencesController,
      FormatPreferencesState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = FormatPreferencesController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });
