import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

enum ImportRulesListStatus { initial, loading, loaded, error }

class ImportRulesListState {
  const ImportRulesListState({
    required this.status,
    required this.rules,
    this.error,
  });

  const ImportRulesListState.initial()
    : status = ImportRulesListStatus.initial,
      rules = const <ImportRuleOut>[],
      error = null;

  final ImportRulesListStatus status;
  final List<ImportRuleOut> rules;
  final Object? error;

  ImportRulesListState copyWith({
    ImportRulesListStatus? status,
    List<ImportRuleOut>? rules,
    Object? error,
    bool clearError = false,
  }) {
    return ImportRulesListState(
      status: status ?? this.status,
      rules: rules ?? this.rules,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final importRulesListControllerProvider =
    StateNotifierProvider.autoDispose<
      ImportRulesListController,
      ImportRulesListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ImportRulesListController(
        repository: ref.read(expensesRepositoryProvider),
        // Same token the onDispose above cancels (was a fresh, never-cancelled
        // token, so in-flight requests outlived the provider).
        cancelToken: cancelToken,
      )..load();
    });

class ImportRulesListController extends StateNotifier<ImportRulesListState> {
  ImportRulesListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ImportRulesListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ImportRulesListStatus.loading,
      clearError: true,
    );
    try {
      final rules = await _repository.fetchImportRules(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ImportRulesListStatus.loaded,
        rules: rules,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ImportRulesListController] load failed');
      state = state.copyWith(status: ImportRulesListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ImportRulesListController] load failed');
      state = state.copyWith(status: ImportRulesListStatus.error, error: error);
    }
  }

  Future<ImportRuleOut> create(ImportRuleCreate request) async {
    try {
      final created = await _repository.createImportRule(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) {
        return ImportRuleOut(
          id: created.id,
          payeePattern: request.payeePattern,
          categoryId: request.categoryId,
          priority: request.priority,
        );
      }
      final next = <ImportRuleOut>[
        ...state.rules,
        ImportRuleOut(
          id: created.id,
          payeePattern: request.payeePattern,
          categoryId: request.categoryId,
          priority: request.priority,
        ),
      ];
      final createdRule = next.last;
      // Keep the backend order (priority ascending) after local inserts.
      next.sort((a, b) => a.priority.compareTo(b.priority));
      state = state.copyWith(rules: next);
      return createdRule;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ImportRulesListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ImportRulesListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<ImportRuleOut> update(String id, ImportRuleCreate request) async {
    try {
      final updated = await _repository.updateImportRule(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) {
        return ImportRuleOut(
          id: updated.id,
          payeePattern: request.payeePattern,
          categoryId: request.categoryId,
          priority: request.priority,
        );
      }
      final next =
          state.rules
              .map(
                (r) => r.id == id
                    ? ImportRuleOut(
                        id: id,
                        payeePattern: request.payeePattern,
                        categoryId: request.categoryId,
                        priority: request.priority,
                      )
                    : r,
              )
              .toList(growable: false)
            ..sort((a, b) => a.priority.compareTo(b.priority));
      state = state.copyWith(rules: next);
      return next.firstWhere((r) => r.id == id);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ImportRulesListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ImportRulesListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    final removed = state.rules.where((r) => r.id == id).toList();
    state = state.copyWith(
      rules: state.rules.where((r) => r.id != id).toList(growable: false),
    );
    try {
      await _repository.deleteImportRule(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ImportRulesListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(rules: [...state.rules, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ImportRulesListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(rules: [...state.rules, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
