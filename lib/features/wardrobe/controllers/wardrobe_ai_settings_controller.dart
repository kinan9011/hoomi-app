// Wardrobe AI settings controller (Wave 7) — owner-only PUT/test; any
// member can load (GET is unauthenticated-role, ai.md). PUT is a full
// replace, so every write here is built from the last-known [state.settings]
// plus the one field being changed — never a partial object (ai.md
// blocker: an omitted field resets to its zero value server-side).

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_ai_availability_provider.dart';
import '../data/wardrobe_ai_repository.dart';
import '../models/wardrobe_ai_models.dart';
import 'wardrobe_mutation_status.dart';

class WardrobeAiSettingsState {
  const WardrobeAiSettingsState({
    required this.loading,
    this.settings,
    this.error,
    required this.saveStatus,
    this.saveError,
    required this.testStatus,
    this.testResult,
    this.testError,
    this.flagSubmitting = false,
  });

  const WardrobeAiSettingsState.initial()
    : loading = true,
      settings = null,
      error = null,
      saveStatus = WardrobeMutationStatus.idle,
      saveError = null,
      testStatus = WardrobeMutationStatus.idle,
      testResult = null,
      testError = null,
      flagSubmitting = false;

  final bool loading;
  final WardrobeAiSettings? settings;
  final Object? error;
  final WardrobeMutationStatus saveStatus;
  final Object? saveError;
  final WardrobeMutationStatus testStatus;
  final WardrobeAiConnectionTestResult? testResult;
  final Object? testError;

  /// A per-group flag PUT is in flight — both switches are disabled.
  final bool flagSubmitting;

  WardrobeAiSettingsState copyWith({
    bool? loading,
    WardrobeAiSettings? settings,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? saveStatus,
    Object? saveError,
    bool clearSaveError = false,
    WardrobeMutationStatus? testStatus,
    WardrobeAiConnectionTestResult? testResult,
    Object? testError,
    bool clearTestError = false,
    bool clearTestResult = false,
    bool? flagSubmitting,
  }) {
    return WardrobeAiSettingsState(
      loading: loading ?? this.loading,
      settings: settings ?? this.settings,
      error: clearError ? null : (error ?? this.error),
      saveStatus: saveStatus ?? this.saveStatus,
      saveError: clearSaveError ? null : (saveError ?? this.saveError),
      testStatus: testStatus ?? this.testStatus,
      testResult: clearTestResult ? null : (testResult ?? this.testResult),
      testError: clearTestError ? null : (testError ?? this.testError),
      flagSubmitting: flagSubmitting ?? this.flagSubmitting,
    );
  }
}

final wardrobeAiSettingsControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeAiSettingsController,
      WardrobeAiSettingsState
    >((ref) {
      // Settings are per group — reload after a collection switch.
      ref.watch(activeGroupIdProvider);
      return WardrobeAiSettingsController(
        ref.watch(wardrobeAiRepositoryProvider),
        // The AI inbox/tools gate (`providerReady`, `generativeEnabled`) is
        // derived from these settings; keep it in step with every write.
        onSettingsChanged: () => ref.invalidate(wardrobeAiAvailabilityProvider),
      );
    });

class WardrobeAiSettingsController
    extends StateNotifier<WardrobeAiSettingsState> {
  WardrobeAiSettingsController(this._repository, {this.onSettingsChanged})
    : super(const WardrobeAiSettingsState.initial()) {
    load();
  }

  final WardrobeAiRepository _repository;
  final void Function()? onSettingsChanged;

  Future<void> load() async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final settings = await _repository.fetchSettings();
      if (!mounted) return;
      state = state.copyWith(loading: false, settings: settings);
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeAiSettingsController] load');
      state = state.copyWith(loading: false, error: error);
    }
  }

  /// Full-replace save. Every field not explicitly overridden here is
  /// carried forward from [state.settings] (including `generativeEnabled`/
  /// `perceptionEnabled` — those are normally changed via [setPerceptionFlag]
  /// / [setGenerativeFlag] instead, and must never be silently clobbered by
  /// a settings-form save).
  Future<bool> save({
    required String baseUrl,
    required String model,
    required int requestTimeoutSeconds,
    required bool providerEnabled,
    String? apiKey,
    bool clearApiKey = false,
  }) async {
    final current = state.settings;
    if (current == null) return false;
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.submitting,
      clearSaveError: true,
    );
    try {
      final updated = await _repository.updateSettings(
        WardrobeAiSettingsUpdate(
          provider: current.provider,
          baseUrl: baseUrl,
          model: model,
          requestTimeoutSeconds: requestTimeoutSeconds,
          providerEnabled: providerEnabled,
          generativeEnabled: current.generativeEnabled,
          perceptionEnabled: current.perceptionEnabled,
          apiKey: apiKey,
          clearApiKey: clearApiKey,
        ),
      );
      onSettingsChanged?.call();
      if (!mounted) return true;
      state = state.copyWith(
        settings: updated,
        saveStatus: WardrobeMutationStatus.success,
        // A connection test result belongs to the previous configuration.
        clearTestResult: true,
      );
      return true;
    } catch (error, stackTrace) {
      if (!mounted) return false;
      printError(error, stackTrace, '[WardrobeAiSettingsController] save');
      state = state.copyWith(
        saveStatus: WardrobeMutationStatus.failure,
        saveError: error,
      );
      return false;
    }
  }

  void clearSaveFeedback() {
    state = state.copyWith(
      saveStatus: WardrobeMutationStatus.idle,
      clearSaveError: true,
    );
  }

  /// Single-field PUT on the dedicated flag route — deliberately not a
  /// full settings save, to avoid racing a concurrent settings-form edit.
  /// Returns `false` on failure (the switch keeps its previous value).
  Future<bool> setGenerativeFlag(bool enabled) => _setFlag(
    () => _repository.setSuggestionsFlag(enabled),
    (current) => current.copyWith(generativeEnabled: enabled),
    'setGenerativeFlag',
  );

  Future<bool> setPerceptionFlag(bool enabled) => _setFlag(
    () => _repository.setPerceptionFlag(enabled),
    (current) => current.copyWith(perceptionEnabled: enabled),
    'setPerceptionFlag',
  );

  Future<bool> _setFlag(
    Future<Object?> Function() call,
    WardrobeAiSettings Function(WardrobeAiSettings current) apply,
    String label,
  ) async {
    if (state.settings == null || state.flagSubmitting) return false;
    state = state.copyWith(flagSubmitting: true);
    try {
      await call();
      onSettingsChanged?.call();
      if (!mounted) return true;
      state = state.copyWith(
        settings: apply(state.settings!),
        flagSubmitting: false,
      );
      return true;
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[WardrobeAiSettingsController] $label');
      if (mounted) state = state.copyWith(flagSubmitting: false);
      return false;
    }
  }

  /// Blank draft fields fall back to the saved settings row server-side
  /// (ai.md). A successful test also updates the server's persisted
  /// `last_check`, so this reloads settings afterward to pick that up.
  Future<void> test({
    String draftBaseUrl = '',
    String draftApiKey = '',
    String draftModel = '',
    bool runLivePrompt = false,
  }) async {
    state = state.copyWith(
      testStatus: WardrobeMutationStatus.submitting,
      clearTestError: true,
      clearTestResult: true,
    );
    try {
      final result = await _repository.testSettings(
        WardrobeAiConnectionTestRequest(
          baseUrl: draftBaseUrl,
          apiKey: draftApiKey,
          model: draftModel,
          runLivePrompt: runLivePrompt,
        ),
      );
      if (!mounted) return;
      state = state.copyWith(
        testStatus: WardrobeMutationStatus.success,
        testResult: result,
      );
      if (result.persisted) {
        onSettingsChanged?.call();
        unawaited(load());
      }
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeAiSettingsController] test');
      state = state.copyWith(
        testStatus: WardrobeMutationStatus.failure,
        testError: error,
      );
    }
  }

  void clearTestFeedback() {
    state = state.copyWith(
      testStatus: WardrobeMutationStatus.idle,
      clearTestError: true,
    );
  }
}
