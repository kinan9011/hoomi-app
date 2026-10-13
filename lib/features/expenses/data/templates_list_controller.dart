import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TemplatesListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TemplatesListState {
  const TemplatesListState({
    required this.status,
    required this.templates,
    this.error,
  });

  const TemplatesListState.initial()
    : status = TemplatesListStatus.initial,
      templates = const <TemplateOut>[],
      error = null;

  final TemplatesListStatus status;
  final List<TemplateOut> templates;
  final Object? error;

  TemplatesListState copyWith({
    TemplatesListStatus? status,
    List<TemplateOut>? templates,
    Object? error,
    bool clearError = false,
  }) {
    return TemplatesListState(
      status: status ?? this.status,
      templates: templates ?? this.templates,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

// autoDispose: the transaction form's template picker refetches each time it
// opens, so templates created/edited on the templates screen (which uses
// templatesPageControllerProvider) show up, and group-scoped data never
// survives a collection switch.
final templatesListControllerProvider =
    StateNotifierProvider.autoDispose<
      TemplatesListController,
      TemplatesListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TemplatesListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TemplatesListController extends StateNotifier<TemplatesListState> {
  TemplatesListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TemplatesListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TemplatesListStatus.loading,
      clearError: true,
    );
    try {
      final tpls = await _repository.fetchTemplates(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: TemplatesListStatus.loaded,
        templates: tpls,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TemplatesListController] load failed');
      state = state.copyWith(status: TemplatesListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplatesListController] load failed');
      state = state.copyWith(status: TemplatesListStatus.error, error: error);
    }
  }

  Future<TemplateOut> create(TemplateCreate request) async {
    try {
      final created = await _repository.createTemplate(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      state = state.copyWith(templates: [...state.templates, created]);
      return created;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[TemplatesListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[TemplatesListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<TemplateOut> update(String id, TemplateUpdate request) async {
    try {
      final updated = await _repository.updateTemplate(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      final next = state.templates
          .map((t) => t.id == id ? updated : t)
          .toList(growable: false);
      state = state.copyWith(templates: next);
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[TemplatesListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[TemplatesListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    final removed = state.templates.where((t) => t.id == id).toList();
    final updated = state.templates
        .where((t) => t.id != id)
        .toList(growable: false);
    state = state.copyWith(templates: updated);
    try {
      await _repository.deleteTemplate(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TemplatesListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(templates: [...state.templates, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplatesListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(templates: [...state.templates, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
