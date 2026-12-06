import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// Access levels accepted by PUT /api/v1/mcp/config.
const mcpAccessLevels = ['read_only', 'read_write', 'full'];

class AiConfigState {
  const AiConfigState({
    required this.config,
    this.draft,
    this.sectionError,
    this.isSubmitting = false,
  });

  const AiConfigState.initial()
    : config = const AsyncLoading(),
      draft = null,
      sectionError = null,
      isSubmitting = false;

  /// The stored configuration for the active group.
  final AsyncValue<McpConfig> config;

  /// Unsaved edits; null when the form matches [config].
  final McpConfig? draft;

  /// The last failed save's error; shown as localized text only.
  final Object? sectionError;
  final bool isSubmitting;

  McpConfig? get effective => draft ?? config.value;
  bool get isDirty => draft != null && draft != config.value;

  AiConfigState copyWith({
    AsyncValue<McpConfig>? config,
    McpConfig? draft,
    bool clearDraft = false,
    Object? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return AiConfigState(
      config: config ?? this.config,
      draft: clearDraft ? null : (draft ?? this.draft),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final aiConfigControllerProvider =
    StateNotifierProvider<AiConfigController, AiConfigState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AiConfigController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

/// Edits the group's MCP (AI access) configuration at /api/v1/mcp/config.
class AiConfigController extends StateNotifier<AiConfigState> {
  AiConfigController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const AiConfigState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads the stored config and drops unsaved edits.
  Future<void> load() async {
    state = state.copyWith(
      config: state.config.hasValue ? null : const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final data = await _repository.fetchMcpConfig(cancelToken: _cancelToken);
      if (mounted) {
        state = state.copyWith(config: AsyncData(data), clearDraft: true);
      }
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, stack);
    } catch (error, stack) {
      _onLoadError(error, stack);
    }
  }

  void _onLoadError(Object error, StackTrace stack) {
    printError(error, stack, '[AiConfigController] load failed');
    if (!mounted) return;
    state = state.config.hasValue
        ? state.copyWith(sectionError: error)
        : state.copyWith(config: AsyncError(error, stack));
  }

  void update(McpConfig Function(McpConfig current) change) {
    final current = state.effective;
    if (current == null || state.isSubmitting) return;
    final next = change(current);
    state = next == state.config.value
        ? state.copyWith(clearDraft: true)
        : state.copyWith(draft: next);
  }

  void discard() => state = state.copyWith(clearDraft: true);

  /// Saves the draft. Returns true on success.
  Future<bool> save() async {
    final draft = state.draft;
    if (draft == null || state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final saved = await _repository.saveMcpConfig(
        draft,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(
        config: AsyncData(saved),
        clearDraft: true,
        isSubmitting: false,
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onSaveError(e);
    } catch (error) {
      return _onSaveError(error);
    }
  }

  bool _onSaveError(Object error) {
    printError(error, null, '[AiConfigController] save failed');
    if (mounted) {
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
    return false;
  }
}
