import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    throw UnimplementedError();
  }

  Future<void> save(Map<String, dynamic> settings) async {
    throw UnimplementedError();
  }
}
