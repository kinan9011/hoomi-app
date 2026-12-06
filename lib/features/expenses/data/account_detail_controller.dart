import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// autoDispose so a second visit (e.g. editing the same wallet twice) refetches
// instead of prefilling the form from the first visit's stale snapshot.
final accountDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<AccountDetailController, AsyncValue<AccountOut>, String>((
      ref,
      accountId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AccountDetailController(
        repository: ref.read(expensesRepositoryProvider),
        accountId: accountId,
        cancelToken: cancelToken,
      )..load();
    });

class AccountDetailController extends StateNotifier<AsyncValue<AccountOut>> {
  AccountDetailController({
    required ExpensesRepository repository,
    required String accountId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _accountId = accountId,
       _cancelToken = cancelToken,
       super(const AsyncValue.loading());

  final ExpensesRepository _repository;
  final String _accountId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final account = await _repository.fetchAccount(
        _accountId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = AsyncValue.data(account);
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[AccountDetailController] load failed');
      state = AsyncValue.error(error, st);
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[AccountDetailController] load failed');
      state = AsyncValue.error(error, st);
    }
  }

  Future<void> refresh() => load();
}
