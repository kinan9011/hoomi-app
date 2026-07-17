import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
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
  final String? sectionError;

  ApiKeysState copyWith({
    AsyncValue<List<ApiKey>>? apiKeys,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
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
      state = state.copyWith(apiKeys: AsyncData(keys));
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printError(e, st, '[ApiKeysController] load failed');
      state = state.copyWith(apiKeys: AsyncError(e, st));
    }
  }

  /// Returns the created [ApiKey] WITH its `value` field populated (for the
  /// "show once" UI dialog). The key stored in [state.apiKeys] has `value`
  /// set to null — mirroring the shape returned by GET /api/v1/api-keys.
  Future<ApiKey?> createKey(String name) async {
    if (state.isSubmitting) return null;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final newKey = await _repository.createApiKey(
        name.trim(),
        cancelToken: _cancelToken,
      );
      // Add to list WITHOUT the value field (mirrors GET list response shape)
      final current = state.apiKeys is AsyncData<List<ApiKey>>
          ? (state.apiKeys as AsyncData<List<ApiKey>>).value
          : <ApiKey>[];
      final keyForList = ApiKey(
        id: newKey.id,
        name: newKey.name,
        createdAt: newKey.createdAt,
        lastUsedAt: newKey.lastUsedAt,
        // value intentionally omitted (null) in list
      );
      state = state.copyWith(
        apiKeys: AsyncData([keyForList, ...current]),
        isSubmitting: false,
      );
      return newKey; // Return WITH value — caller (UI) shows it once in dialog
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return null;
      printError(e, null, '[ApiKeysController] createKey failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return null;
    }
  }

  Future<void> deleteKey(String id) async {
    if (state.deletingId != null) return;
    state = state.copyWith(deletingId: id);
    try {
      await _repository.deleteApiKey(id, cancelToken: _cancelToken);
      if (state.apiKeys is AsyncData<List<ApiKey>>) {
        final current = (state.apiKeys as AsyncData<List<ApiKey>>).value;
        state = state.copyWith(
          apiKeys: AsyncData(current.where((k) => k.id != id).toList()),
          clearDeletingId: true,
        );
      }
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ApiKeysController] deleteKey failed');
      state = state.copyWith(clearDeletingId: true, sectionError: e.toString());
      rethrow;
    }
  }
}
