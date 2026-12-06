import 'package:dio/dio.dart';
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

  /// The last failed request's error; shown as localized text only.
  final Object? sectionError;
  final String? actionId;

  ModulesState copyWith({
    AsyncValue<List<AppModule>>? modules,
    Object? sectionError,
    bool clearSectionError = false,
    String? actionId,
    bool clearActionId = false,
  }) {
    return ModulesState(
      modules: modules ?? this.modules,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      actionId: clearActionId ? null : (actionId ?? this.actionId),
    );
  }
}

final modulesControllerProvider =
    StateNotifierProvider<ModulesController, ModulesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ModulesController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class ModulesController extends StateNotifier<ModulesState> {
  ModulesController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ModulesState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads modules. A refresh keeps the list on screen.
  Future<void> load() async {
    if (!state.modules.hasValue) {
      state = state.copyWith(modules: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchModules(cancelToken: _cancelToken);
      if (mounted) {
        state = state.copyWith(
          modules: AsyncData(data),
          clearSectionError: true,
        );
      }
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, stack);
    } catch (error, stack) {
      _onLoadError(error, stack);
    }
  }

  void _onLoadError(Object error, StackTrace stack) {
    printError(error, stack, '[ModulesController] load failed');
    if (!mounted) return;
    state = state.modules.hasValue
        ? state.copyWith(sectionError: error)
        : state.copyWith(modules: AsyncError(error, stack));
  }

  /// Enables or disables [id] for the active group. Critical modules are
  /// rejected locally (the backend answers 422). The list is patched in
  /// place so the screen does not flash a spinner.
  Future<bool> toggleModule(String id, bool enabled) async {
    if (state.actionId != null) return false;
    final current = state.modules.value ?? const <AppModule>[];
    final module = current.where((m) => m.id == id).firstOrNull;
    if (module != null && module.critical && !enabled) return false;
    state = state.copyWith(actionId: id, clearSectionError: true);
    try {
      await _repository.toggleModule(id, enabled, cancelToken: _cancelToken);
      if (!mounted) return false;
      final latest = state.modules.value ?? current;
      state = state.copyWith(
        clearActionId: true,
        modules: AsyncData([
          for (final m in latest)
            m.id == id
                ? m.copyWith(enabled: enabled, warning: enabled && !m.allowed)
                : m,
        ]),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onToggleError(e);
    } catch (error) {
      return _onToggleError(error);
    }
  }

  bool _onToggleError(Object error) {
    printError(error, null, '[ModulesController] toggleModule failed');
    if (mounted) {
      state = state.copyWith(clearActionId: true, sectionError: error);
    }
    return false;
  }
}
