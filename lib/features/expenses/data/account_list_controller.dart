import 'dart:async';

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
    this.liveBalances = const <String, AccountBalanceOut>{},
  });

  const AccountListState.initial()
    : status = AccountListStatus.initial,
      accounts = const <AccountOut>[],
      error = null,
      liveBalances = const <String, AccountBalanceOut>{};

  final AccountListStatus status;
  final List<AccountOut> accounts;
  final Object? error;

  /// Live balances keyed by account id, fetched from `/accounts/{id}/balance`.
  /// Stored separately from [AccountOut.balance] because the live endpoint
  /// returns major-unit strings while the list endpoint ships Int64String cents.
  final Map<String, AccountBalanceOut> liveBalances;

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

  /// Effective balance in major units: live balance when available, else the
  /// per-account cents value from the list endpoint.
  double balanceOf(AccountOut account) {
    final live = liveBalances[account.id];
    if (live != null) return live.displayBalance;
    return account.displayBalance;
  }

  /// Sum of active-account balances grouped by upper-cased currency code.
  /// Wallets in different currencies must never be added together.
  Map<String, double> get activeTotalsByCurrency {
    final totals = <String, double>{};
    for (final account in activeAccounts) {
      final code = account.currency.toUpperCase();
      totals[code] = (totals[code] ?? 0) + balanceOf(account);
    }
    return totals;
  }

  AccountListState copyWith({
    AccountListStatus? status,
    List<AccountOut>? accounts,
    Object? error,
    bool clearError = false,
    Map<String, AccountBalanceOut>? liveBalances,
  }) {
    return AccountListState(
      status: status ?? this.status,
      accounts: accounts ?? this.accounts,
      error: clearError ? null : (error ?? this.error),
      liveBalances: liveBalances ?? this.liveBalances,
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
    StateNotifierProvider.autoDispose<AccountListController, AccountListState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AccountListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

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
      // ponytail: list endpoint returns balance=0 — fan out to the live
      // /accounts/{id}/balance endpoint so both list and detail screens show
      // the aggregated balance. Fire-and-forget keeps load() fast; failures
      // leave the previous (or default) balance untouched.
      unawaited(_refreshBalances(accounts));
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

  Future<void> _refreshBalances(List<AccountOut> accounts) async {
    if (accounts.isEmpty) return;
    final results = await Future.wait(
      accounts.map((a) async {
        try {
          final r = await _repository.fetchAccountBalance(
            a.id,
            cancelToken: _cancelToken,
          );
          // ponytail: live endpoint returns only {"balance":"..."}; stamp the
          // accountId from the URL path so the cached value is self-describing.
          return MapEntry<String, AccountBalanceOut?>(
            a.id,
            r.copyWith(accountId: a.id),
          );
        } catch (_) {
          // ponytail: keep prior live balance on per-account failure —
          // the list endpoint already has a fallback (account.displayBalance).
          return MapEntry<String, AccountBalanceOut?>(a.id, null);
        }
      }),
    );
    if (!mounted) return;
    final next = Map<String, AccountBalanceOut>.from(state.liveBalances);
    for (final e in results) {
      final v = e.value;
      if (v != null) next[e.key] = v;
    }
    state = state.copyWith(liveBalances: next);
  }

  // Mutations rethrow on failure so the calling screen can show an error
  // instead of a false "archived"/"deleted" confirmation.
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
      printError(error, null, '[AccountListController] archive failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[AccountListController] archive failed');
      rethrow;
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
      printError(error, null, '[AccountListController] unarchive failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[AccountListController] unarchive failed');
      rethrow;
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
      printError(error, null, '[AccountListController] delete failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[AccountListController] delete failed');
      rethrow;
    }
  }
}
