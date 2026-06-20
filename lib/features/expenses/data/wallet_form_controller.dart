import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (wallet id).

final walletFormControllerProvider =
    StateNotifierProvider.family<
      WalletFormController,
      AsyncValue<void>,
      String?
    >((ref, walletId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WalletFormController(
        repository: ref.read(expensesRepositoryProvider),
        walletId: walletId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class WalletFormController extends StateNotifier<AsyncValue<void>> {
  WalletFormController({
    required ExpensesRepository repository,
    required String? walletId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _walletId = walletId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _walletId;
  final CancelToken _cancelToken;

  Future<WalletOut> saveCreate(WalletCreate request) async {
    state = const AsyncValue.loading();
    try {
      final wallet = await _repository.createWallet(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return wallet;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[WalletFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[WalletFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<WalletOut> saveEdit(String id, WalletUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final wallet = await _repository.updateWallet(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return wallet;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[WalletFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[WalletFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns walletId when in edit mode, null when in create mode.
  String? get walletId => _walletId;
}
