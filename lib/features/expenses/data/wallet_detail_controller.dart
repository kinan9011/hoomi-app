import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final walletDetailControllerProvider =
    StateNotifierProvider.family<
      WalletDetailController,
      AsyncValue<WalletOut>,
      String
    >((ref, walletId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WalletDetailController(
        repository: ref.read(expensesRepositoryProvider),
        walletId: walletId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class WalletDetailController extends StateNotifier<AsyncValue<WalletOut>> {
  WalletDetailController({
    required ExpensesRepository repository,
    required String walletId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _walletId = walletId,
       _cancelToken = cancelToken,
       super(const AsyncValue.loading());

  final ExpensesRepository _repository;
  final String _walletId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final wallet = await _repository.fetchWallet(
        _walletId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = AsyncValue.data(wallet);
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[WalletDetailController] load failed');
      state = AsyncValue.error(error, st);
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[WalletDetailController] load failed');
      state = AsyncValue.error(error, st);
    }
  }

  Future<void> refresh() => load();
}
