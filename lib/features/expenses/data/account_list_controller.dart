import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum AccountListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class AccountListState {
  const AccountListState({
    required this.status,
    required this.accounts,
    this.error,
  });

  const AccountListState.initial()
    : status = AccountListStatus.initial,
      accounts = const <AccountOut>[],
      error = null;

  final AccountListStatus status;
  final List<AccountOut> accounts;
  final Object? error;

  List<AccountOut> get activeAccounts => accounts
      .where(
        (a) =>
            a.status != AccountStatus.archived &&
            a.status != AccountStatus.closed,
      )
      .toList(growable: false);

  List<AccountOut> get archivedAccounts => accounts
      .where(
        (a) =>
            a.status == AccountStatus.archived ||
            a.status == AccountStatus.closed,
      )
      .toList(growable: false);

  AccountListState copyWith({
    AccountListStatus? status,
    List<AccountOut>? accounts,
    Object? error,
    bool clearError = false,
  }) {
    return AccountListState(
      status: status ?? this.status,
      accounts: accounts ?? this.accounts,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

// ponytail: autoDispose — list screens refetch on remount, matching the
// pattern used by clustersListControllerProvider and envelopesListControllerProvider.
// Without it, a stale `loaded: []` state from a previous visit (e.g. opened
// before the account was created in another client) persists across navigation
// and the wallets page renders the empty state until a manual pull-to-refresh.
final accountListControllerProvider =
    StateNotifierProvider.autoDispose<AccountListController, AccountListState>(
      (ref) {
        final cancelToken = CancelToken();
        ref.onDispose(cancelToken.cancel);
        return AccountListController(
          repository: ref.read(expensesRepositoryProvider),
          cancelToken: cancelToken,
        )..load();
      },
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class AccountListController extends StateNotifier<AccountListState> {
  AccountListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const AccountListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: AccountListStatus.loading, clearError: true);
    try {
      final accounts = await _repository.fetchAccounts(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: AccountListStatus.loaded,
        accounts: accounts,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[AccountListController] load failed');
      state = state.copyWith(status: AccountListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[AccountListController] load failed');
      state = state.copyWith(status: AccountListStatus.error, error: error);
    }
  }

  Future<void> archive(String id) async {
    try {
      await _repository.updateAccount(
        id,
        const AccountUpdate(status: AccountStatus.archived),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final updated = state.accounts
          .map((a) {
            return a.id == id ? a.copyWith(status: AccountStatus.archived) : a;
          })
          .toList(growable: false);
      state = state.copyWith(accounts: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[AccountListController] archive failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[AccountListController] archive failed');
      state = state.copyWith(error: error);
    }
  }

  Future<void> unarchive(String id) async {
    try {
      await _repository.updateAccount(
        id,
        const AccountUpdate(status: AccountStatus.active),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final updated = state.accounts
          .map((a) {
            return a.id == id ? a.copyWith(status: AccountStatus.active) : a;
          })
          .toList(growable: false);
      state = state.copyWith(accounts: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[AccountListController] unarchive failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[AccountListController] unarchive failed');
      state = state.copyWith(error: error);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteAccount(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.accounts
          .where((a) => a.id != id)
          .toList(growable: false);
      state = state.copyWith(accounts: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[AccountListController] delete failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[AccountListController] delete failed');
      state = state.copyWith(error: error);
    }
  }
}
