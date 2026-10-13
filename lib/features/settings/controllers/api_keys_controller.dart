import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class ApiKeysState {
  const ApiKeysState({
    required this.apiKeys,
    required this.isSubmitting,
    this.deletingId,
    this.sectionError,
  });

  const ApiKeysState.initial()
    : apiKeys = const AsyncLoading(),
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<ApiKey>> apiKeys;
  final bool isSubmitting;
  final String? deletingId;
  final Object? sectionError;

  ApiKeysState copyWith({
    AsyncValue<List<ApiKey>>? apiKeys,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return ApiKeysState(
      apiKeys: apiKeys ?? this.apiKeys,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final apiKeysControllerProvider =
    StateNotifierProvider<ApiKeysController, ApiKeysState>((ref) {
      // Keys belong to the user within a collection: rebuild on
      // login/logout and collection switch.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ApiKeysController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class ApiKeysController extends StateNotifier<ApiKeysState> {
  ApiKeysController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ApiKeysState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      apiKeys: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final keys = await _repository.fetchApiKeys(cancelToken: _cancelToken);
      if (mounted) state = state.copyWith(apiKeys: AsyncData(keys));
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printError(e, st, '[ApiKeysController] load failed');
      if (mounted) state = state.copyWith(apiKeys: AsyncError(e, st));
    }
  }

  /// Creates a key and returns it WITH its one-time secret ([ApiKey.value])
  /// for the "copy it now" dialog, or null on error. The list copy drops
  /// the secret, like GET /api/v1/api-keys does.
  ///
  /// [permissions] maps `inventory` / `notifications` to `read_only` or
  /// `read_write` and must not be empty.
  Future<ApiKey?> createKey(
    String name, {
    required Map<String, String> permissions,
    DateTime? expiresAt,
  }) async {
    if (state.isSubmitting || permissions.isEmpty) return null;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final newKey = await _repository.createApiKey(
        name.trim(),
        permissions: permissions,
        expiresAt: expiresAt,
        cancelToken: _cancelToken,
      );
      final current = state.apiKeys.valueOrNull ?? const <ApiKey>[];
      state = state.copyWith(
        apiKeys: AsyncData([newKey.copyWith(value: null), ...current]),
        isSubmitting: false,
      );
      return newKey;
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return null;
      printError(e, null, '[ApiKeysController] createKey failed');
      state = state.copyWith(isSubmitting: false, sectionError: e);
      return null;
    }
  }

  /// Revokes a key. Returns true on success; on failure the error is in
  /// [ApiKeysState.sectionError] and the key stays listed.
  Future<bool> deleteKey(String id) async {
    if (state.deletingId != null) return false;
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteApiKey(id, cancelToken: _cancelToken);
      final current = state.apiKeys.valueOrNull;
      state = state.copyWith(
        apiKeys: current == null
            ? null
            : AsyncData(current.where((k) => k.id != id).toList()),
        clearDeletingId: true,
      );
      return true;
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[ApiKeysController] deleteKey failed');
      state = state.copyWith(clearDeletingId: true, sectionError: e);
      return false;
    }
  }
}
