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
      (ref) => AiConfigController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class AiConfigController extends StateNotifier<AiConfigState> {
  AiConfigController({required AdminRepository repository})
      : _repository = repository,
        super(const AiConfigState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(config: const AsyncLoading());
    try {
      final data = await _repository.fetchMcpConfig();
      state = state.copyWith(config: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[AiConfigController] load failed');
      state = state.copyWith(config: AsyncError(error, stack));
    }
  }

  Future<void> save(McpConfig config) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveMcpConfig(config);
      await load();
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
