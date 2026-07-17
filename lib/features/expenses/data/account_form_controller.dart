import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (account id).

final accountFormControllerProvider =
    StateNotifierProvider.family<
      AccountFormController,
      AsyncValue<void>,
      String?
    >((ref, accountId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AccountFormController(
        repository: ref.read(expensesRepositoryProvider),
        accountId: accountId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class AccountFormController extends StateNotifier<AsyncValue<void>> {
  AccountFormController({
    required ExpensesRepository repository,
    required String? accountId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _accountId = accountId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _accountId;
  final CancelToken _cancelToken;

  Future<AccountOut> saveCreate(AccountCreate request) async {
    state = const AsyncValue.loading();
    try {
      final account = await _repository.createAccount(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return account;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[AccountFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[AccountFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<AccountOut> saveEdit(String id, AccountUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final account = await _repository.updateAccount(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return account;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[AccountFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[AccountFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns accountId when in edit mode, null when in create mode.
  String? get accountId => _accountId;
}
