import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum WalletListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class WalletListState {
  const WalletListState({
    required this.status,
    required this.wallets,
    this.error,
  });

  const WalletListState.initial()
    : status = WalletListStatus.initial,
      wallets = const <WalletOut>[],
      error = null;

  final WalletListStatus status;
  final List<WalletOut> wallets;
  final Object? error;

  List<WalletOut> get activeWallets =>
      wallets.where((w) => !w.isArchived).toList(growable: false);

  List<WalletOut> get archivedWallets =>
      wallets.where((w) => w.isArchived).toList(growable: false);

  WalletListState copyWith({
    WalletListStatus? status,
    List<WalletOut>? wallets,
    Object? error,
    bool clearError = false,
  }) {
    return WalletListState(
      status: status ?? this.status,
      wallets: wallets ?? this.wallets,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final walletListControllerProvider =
    StateNotifierProvider<WalletListController, WalletListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WalletListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class WalletListController extends StateNotifier<WalletListState> {
  WalletListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WalletListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: WalletListStatus.loading, clearError: true);
    try {
      final wallets = await _repository.fetchWallets(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: WalletListStatus.loaded,
        wallets: wallets,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[WalletListController] load failed');
      state = state.copyWith(status: WalletListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WalletListController] load failed');
      state = state.copyWith(status: WalletListStatus.error, error: error);
    }
  }

  Future<void> archive(String id) async {
    try {
      await _repository.archiveWallet(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.wallets
          .map((w) {
            return w.id == id ? w.copyWith(isArchived: true) : w;
          })
          .toList(growable: false);
      state = state.copyWith(wallets: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[WalletListController] archive failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WalletListController] archive failed');
      state = state.copyWith(error: error);
    }
  }

  Future<void> unarchive(String id) async {
    try {
      await _repository.unarchiveWallet(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.wallets
          .map((w) {
            return w.id == id ? w.copyWith(isArchived: false) : w;
          })
          .toList(growable: false);
      state = state.copyWith(wallets: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[WalletListController] unarchive failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WalletListController] unarchive failed');
      state = state.copyWith(error: error);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteWallet(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.wallets
          .where((w) => w.id != id)
          .toList(growable: false);
      state = state.copyWith(wallets: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[WalletListController] delete failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WalletListController] delete failed');
      state = state.copyWith(error: error);
    }
  }
}
