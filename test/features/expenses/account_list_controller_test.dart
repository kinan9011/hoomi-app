import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/account_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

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
}
