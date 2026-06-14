import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class AiConfigState {
  const AiConfigState({required this.config, this.sectionError, this.isSubmitting = false});

  const AiConfigState.initial()
      : config = const AsyncLoading(),
        sectionError = null,
        isSubmitting = false;

  final AsyncValue<McpConfig> config;
  final String? sectionError;
  final bool isSubmitting;

  AiConfigState copyWith({
    AsyncValue<McpConfig>? config,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return AiConfigState(
      config: config ?? this.config,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final aiConfigControllerProvider =
    StateNotifierProvider<AiConfigController, AiConfigState>(
      (ref) {
        final cancelToken = CancelToken();
        ref.onDispose(cancelToken.cancel);
        return AiConfigController(
          repository: ref.read(adminRepositoryProvider),
          cancelToken: cancelToken,
        )..load();
      },
    );

class AiConfigController extends StateNotifier<AiConfigState> {
  AiConfigController({required AdminRepository repository, required CancelToken cancelToken})
      : _repository = repository,
        _cancelToken = cancelToken,
        super(const AiConfigState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(config: const AsyncLoading());
    try {
      final data = await _repository.fetchMcpConfig(cancelToken: _cancelToken);
      state = state.copyWith(config: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[AiConfigController] load failed');
      state = state.copyWith(config: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[AiConfigController] load failed');
      state = state.copyWith(config: AsyncError(error, stack));
    }
  }

  Future<void> save(McpConfig config) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveMcpConfig(config, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AiConfigController] save failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: e.toString(),
      );
      return;
    } catch (error) {
      printError(error, null, '[AiConfigController] save failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }
}
