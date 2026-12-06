import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/account_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

class _RepoStub implements ExpensesRepository {
  _RepoStub({required this.accounts, this.balances = const {}});

  final List<AccountOut> accounts;
  final Map<String, String> balances;
  int fetchAccountsCalls = 0;
  final Map<String, int> balanceCalls = {};

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async {
    fetchAccountsCalls += 1;
    return accounts;
  }

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async {
    balanceCalls[id] = (balanceCalls[id] ?? 0) + 1;
    // ponytail: live endpoint returns only {"balance":"..."} — no accountId.
    return AccountBalanceOut(balance: balances[id] ?? '0');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingUpdateRepo extends _RepoStub {
  _FailingUpdateRepo() : super(accounts: const []);

  @override
  Future<AccountOut> updateAccount(
    String id,
    AccountUpdate request, {
    CancelToken? cancelToken,
  }) async => throw StateError('405');

  @override
  Future<void> deleteAccount(String id, {CancelToken? cancelToken}) async =>
      throw StateError('500');
}

void main() {
  group('AccountListState computed getters', () {
    AccountOut makeAccount({
      required String id,
      AccountStatus status = AccountStatus.active,
    }) {
      return AccountOut(
        id: id,
        name: 'Account $id',
        currency: 'USD',
        status: status,
      );
    }

    test('activeAccounts returns only non-archived/non-closed accounts', () {
      final state = AccountListState(
        status: AccountListStatus.loaded,
        accounts: [
          makeAccount(id: '1'),
          makeAccount(id: '2', status: AccountStatus.archived),
          makeAccount(id: '3'),
        ],
      );
      expect(state.activeAccounts.length, equals(2));
      expect(
        state.activeAccounts.every(
          (a) =>
              a.status != AccountStatus.archived &&
              a.status != AccountStatus.closed,
        ),
        isTrue,
      );
    });

    test('archivedAccounts returns only archived/closed accounts', () {
      final state = AccountListState(
        status: AccountListStatus.loaded,
        accounts: [
          makeAccount(id: '1'),
          makeAccount(id: '2', status: AccountStatus.archived),
          makeAccount(id: '3', status: AccountStatus.closed),
        ],
      );
      expect(state.archivedAccounts.length, equals(2));
      expect(
        state.archivedAccounts.every(
          (a) =>
              a.status == AccountStatus.archived ||
              a.status == AccountStatus.closed,
        ),
        isTrue,
      );
    });

    test(
      'AccountListState.initial() has status == initial and accounts == []',
      () {
        const state = AccountListState.initial();
        expect(state.status, equals(AccountListStatus.initial));
        expect(state.accounts, isEmpty);
        expect(state.error, isNull);
      },
    );
  });

  group('AccountListController live balance refresh', () {
    test(
      'load() fans out fetchAccountBalance and stores live balances in state',
      () async {
        final repo = _RepoStub(
          accounts: const [
            AccountOut(id: 'a1', name: 'A', balance: '0'),
            AccountOut(id: 'a2', name: 'B', balance: '0'),
          ],
          balances: {'a1': '5000', 'a2': '0'},
        );
        final controller = AccountListController(
          repository: repo,
          cancelToken: CancelToken(),
        );

        await controller.load();
        // Fan-out is fire-and-forget; let scheduled microtasks run.
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);

        // Live balances are stored separately — AccountOut.balance is untouched.
        expect(controller.state.accounts.first.balance, '0');
        expect(controller.state.liveBalances['a1']!.balance, '5000');
        expect(controller.state.liveBalances['a2']!.balance, '0');
        // balanceOf surfaces live when present, falls back to account otherwise.
        final a1 = controller.state.accounts.firstWhere((a) => a.id == 'a1');
        final a2 = controller.state.accounts.firstWhere((a) => a.id == 'a2');
        expect(controller.state.balanceOf(a1), 50.0);
        expect(controller.state.balanceOf(a2), 0.0);
        expect(repo.balanceCalls['a1'], 1);
        expect(repo.balanceCalls['a2'], 1);
      },
    );

    test('load() skips fan-out when accounts list is empty', () async {
      final repo = _RepoStub(accounts: const []);
      final controller = AccountListController(
        repository: repo,
        cancelToken: CancelToken(),
      );

      await controller.load();
      await Future<void>.delayed(Duration.zero);

      expect(repo.balanceCalls, isEmpty);
    });

    test(
      'balanceOf falls back to AccountOut.displayBalance when no live balance',
      () {
        const account = AccountOut(
          id: 'x',
          name: 'X',
          balance: '12345', // cents → displayBalance = 123.45
        );
        const state = AccountListState(
          status: AccountListStatus.loaded,
          accounts: [account],
        );
        expect(state.balanceOf(account), 123.45);
      },
    );

    test(
      'AccountBalanceOut.displayBalance divides by 100 (Int64String cents)',
      () {
        const out = AccountBalanceOut(accountId: 'a1', balance: '9000');
        expect(out.displayBalance, 90.0);
      },
    );

    test(
      'AccountBalanceOut parses a response without accountId (live endpoint shape)',
      () {
        final out = AccountBalanceOut.fromJson({'balance': '9000'});
        expect(out.balance, '9000');
        expect(out.displayBalance, 90.0);
      },
    );

    test(
      'load() stamps accountId from the URL path onto the cached live balance',
      () async {
        final repo = _RepoStub(
          accounts: const [AccountOut(id: 'a1', name: 'A', balance: '0')],
          balances: {'a1': '5000'},
        );
        final controller = AccountListController(
          repository: repo,
          cancelToken: CancelToken(),
        );

        await controller.load();
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);

        expect(controller.state.liveBalances['a1']!.accountId, 'a1');
      },
    );
  });

  group('AccountListController mutations', () {
    test(
      'archive/unarchive/delete rethrow so the UI can report failure',
      () async {
        final controller = AccountListController(
          repository: _FailingUpdateRepo(),
          cancelToken: CancelToken(),
        );
        await expectLater(controller.archive('a1'), throwsStateError);
        await expectLater(controller.unarchive('a1'), throwsStateError);
        await expectLater(controller.delete('a1'), throwsStateError);
      },
    );
  });

  group('AccountListState.activeTotalsByCurrency', () {
    test('sums per currency and skips archived wallets', () {
      const state = AccountListState(
        status: AccountListStatus.loaded,
        accounts: [
          AccountOut(id: 'a', name: 'A', currency: 'eur', balance: '1000'),
          AccountOut(id: 'b', name: 'B', currency: 'EUR', balance: '250'),
          AccountOut(id: 'c', name: 'C', currency: 'USD', balance: '500'),
          AccountOut(
            id: 'd',
            name: 'D',
            currency: 'USD',
            balance: '99999',
            status: AccountStatus.archived,
          ),
        ],
      );
      expect(state.activeTotalsByCurrency, {'EUR': 12.5, 'USD': 5.0});
    });
  });
}
