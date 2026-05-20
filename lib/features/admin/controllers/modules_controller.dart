import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class ModulesState {
  const ModulesState({required this.modules, this.sectionError, this.actionId});

  const ModulesState.initial()
      : modules = const AsyncLoading(),
        sectionError = null,
        actionId = null;

  final AsyncValue<List<AppModule>> modules;
  final String? sectionError;
  final String? actionId;

  ModulesState copyWith({
    AsyncValue<List<AppModule>>? modules,
    String? sectionError,
    bool clearSectionError = false,
    String? actionId,
    bool clearActionId = false,
  }) {
    return ModulesState(
      modules: modules ?? this.modules,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      actionId: clearActionId ? null : (actionId ?? this.actionId),
    );
  }
}

final modulesControllerProvider =
    StateNotifierProvider<ModulesController, ModulesState>(
      (ref) => ModulesController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class ModulesController extends StateNotifier<ModulesState> {
  ModulesController({required AdminRepository repository})
      : _repository = repository,
        super(const ModulesState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(modules: const AsyncLoading());
    try {
      final data = await _repository.fetchModules();
      state = state.copyWith(modules: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[ModulesController] load failed');
      state = state.copyWith(modules: AsyncError(error, stack));
    }
  }

  Future<void> toggleModule(String id, bool enabled) async {
    if (state.actionId == id) return;
    state = state.copyWith(actionId: id, clearSectionError: true);
    try {
      await _repository.toggleModule(id, enabled);
      await load();
    } catch (error) {
      printError(error, null, '[ModulesController] toggleModule failed');
      state = state.copyWith(clearActionId: true, sectionError: error.toString());
      return;
    }
    state = state.copyWith(clearActionId: true);
  }
}
