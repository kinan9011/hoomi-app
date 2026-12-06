import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TemplatesMatchStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TemplatesMatchState {
  const TemplatesMatchState({
    required this.status,
    required this.matches,
    this.keyword = '',
    this.error,
  });

  const TemplatesMatchState.initial()
    : status = TemplatesMatchStatus.initial,
      matches = const <TemplateOut>[],
      keyword = '',
      error = null;

  final TemplatesMatchStatus status;
  final List<TemplateOut> matches;
  final String keyword;
  final Object? error;

  TemplatesMatchState copyWith({
    TemplatesMatchStatus? status,
    List<TemplateOut>? matches,
    String? keyword,
    Object? error,
    bool clearError = false,
  }) {
    return TemplatesMatchState(
      status: status ?? this.status,
      matches: matches ?? this.matches,
      keyword: keyword ?? this.keyword,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider (family by keyword; null = idle) ────────────────────────────────

// autoDispose: one family entry per typed keyword — keeping them alive would
// leak a controller (and its result list) for every keystroke.
final templatesMatchControllerProvider = StateNotifierProvider.autoDispose
    .family<TemplatesMatchController, TemplatesMatchState, String>((
      ref,
      keyword,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TemplatesMatchController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        keyword: keyword,
      )..match();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TemplatesMatchController extends StateNotifier<TemplatesMatchState> {
  TemplatesMatchController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    required String keyword,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _keyword = keyword,
       super(const TemplatesMatchState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String _keyword;

  Future<void> match() async {
    final kw = _keyword.trim();
    if (kw.isEmpty) {
      state = const TemplatesMatchState.initial();
      return;
    }
    state = state.copyWith(
      status: TemplatesMatchStatus.loading,
      keyword: kw,
      clearError: true,
    );
    try {
      final matches = await _repository.matchTemplates(
        keyword: kw,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TemplatesMatchStatus.loaded,
        matches: matches,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TemplatesMatchController] match failed');
      state = state.copyWith(status: TemplatesMatchStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplatesMatchController] match failed');
      state = state.copyWith(status: TemplatesMatchStatus.error, error: error);
    }
  }
}
