import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_list_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements ExpensesRepository {
  _Repo(this._accounts);

  final List<AccountOut> _accounts;

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      _accounts;

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async => AccountBalanceOut(
    balance: _accounts.firstWhere((a) => a.id == id).balance,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _harness(List<AccountOut> accounts) {
  return MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ProviderScope(
      overrides: [
        expensesRepositoryProvider.overrideWithValue(_Repo(accounts)),
      ],
      child: const ExpensesAccountListScreen(),
    ),
  );
}

void main() {
  testWidgets('first run: explains wallets, offers Add Wallet, no FAB', (
    tester,
  ) async {
    await tester.pumpWidget(_harness(const []));
    await tester.pumpAndSettle();

    expect(find.text('No wallets yet'), findsOneWidget);
    expect(
      find.textContaining('A wallet is where your money lives'),
      findsOneWidget,
    );
    expect(find.widgetWithText(FilledButton, 'Add Wallet'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets(
    'with wallets: per-currency totals, Add Transaction FAB, module shortcuts',
    (tester) async {
      await tester.pumpWidget(
        _harness(const [
          AccountOut(id: 'a', name: 'Cash', currency: 'EUR', balance: '1050'),
          AccountOut(id: 'b', name: 'Card', currency: 'USD', balance: '-500'),
        ]),
      );
      await tester.pumpAndSettle();

      // Totals are never summed across currencies.
      expect(find.text('€10.50'), findsWidgets);
      expect(find.text(r'-$5.00'), findsWidgets);
      expect(
        find.widgetWithText(FloatingActionButton, 'Add Transaction'),
        findsOneWidget,
      );
      expect(find.byType(ActionChip), findsNWidgets(4));
    },
  );

  testWidgets('archived filter shows only archived wallets', (tester) async {
    await tester.pumpWidget(
      _harness(const [
        AccountOut(id: 'a', name: 'Daily', currency: 'EUR'),
        AccountOut(
          id: 'b',
          name: 'Old savings',
          currency: 'EUR',
          status: AccountStatus.archived,
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daily'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilterChip, 'Archived'));
    await tester.pumpAndSettle();
    expect(find.text('Daily'), findsNothing);
    expect(find.text('Old savings'), findsOneWidget);
  });

  group('walletAmountToMinorUnits', () {
    test('converts major units typed in either locale style to cents', () {
      expect(walletAmountToMinorUnits(''), '0');
      expect(walletAmountToMinorUnits('12.50'), '1250');
      expect(walletAmountToMinorUnits('12,5'), '1250');
      expect(walletAmountToMinorUnits('1.234,56'), '123456');
      expect(walletAmountToMinorUnits('1,234.56'), '123456');
      expect(walletAmountToMinorUnits('1.234'), '123400');
      expect(
        walletAmountToMinorUnits('1.234', decimalSeparator: '.'),
        '123',
      );
      expect(
        walletAmountToMinorUnits('1.234', decimalSeparator: ','),
        '123400',
      );
      expect(walletAmountToMinorUnits('-20'), '-2000');
      expect(walletAmountToMinorUnits('abc'), isNull);
      expect(walletAmountToMinorUnits('-'), isNull);
    });
  });
}
