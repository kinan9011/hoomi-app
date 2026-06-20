import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/wallet_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('WalletListState computed getters', () {
    WalletOut makeWallet({required String id, required bool isArchived}) {
      return WalletOut(
        id: id,
        name: 'Wallet $id',
        currency: 'USD',
        isArchived: isArchived,
      );
    }

    test(
      'activeWallets returns only non-archived wallets',
      () {
        final state = WalletListState(
          status: WalletListStatus.loaded,
          wallets: [
            makeWallet(id: '1', isArchived: false),
            makeWallet(id: '2', isArchived: true),
            makeWallet(id: '3', isArchived: false),
          ],
        );
        expect(state.activeWallets.length, equals(2));
        expect(state.activeWallets.every((w) => !w.isArchived), isTrue);
      },
    );

    test(
      'archivedWallets returns only archived wallets',
      () {
        final state = WalletListState(
          status: WalletListStatus.loaded,
          wallets: [
            makeWallet(id: '1', isArchived: false),
            makeWallet(id: '2', isArchived: true),
          ],
        );
        expect(state.archivedWallets.length, equals(1));
        expect(state.archivedWallets.every((w) => w.isArchived), isTrue);
      },
    );

    test(
      'WalletListState.initial() has status == WalletListStatus.initial and wallets == []',
      () {
        const state = WalletListState.initial();
        expect(state.status, equals(WalletListStatus.initial));
        expect(state.wallets, isEmpty);
        expect(state.error, isNull);
      },
    );
  });
}
