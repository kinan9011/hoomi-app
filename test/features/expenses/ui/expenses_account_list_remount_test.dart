import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/account_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_list_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repo implements ExpensesRepository {
  _Repo(this._accounts);

  final List<AccountOut> _accounts;
  int fetchAccountsCalls = 0;

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async {
    fetchAccountsCalls += 1;
    return _accounts;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _harness({required ExpensesRepository repo}) {
  return MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: const ExpensesAccountListScreen(),
    ),
  );
}

void main() {
  // Regression for: wallets page shows stale empty state when re-entered after
  // accounts were added in another client/session. The fix is to make the
  // controller autoDispose so the provider rebuilds + refetches on remount.
  testWidgets('remount refetches accounts from the backend', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo(const [
      AccountOut(
        id: 'aba083e3-31e2-42bf-ae0d-c25ff7e80450',
        name: 'ING',
        category: 'checking_account',
        accountType: 'single_account',
        currency: 'EUR',
        balance: '0',
        status: AccountStatus.active,
      ),
    ]);

    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_harness(repo: repo));
    await tester.pumpAndSettle();
    expect(find.text('ING'), findsOneWidget);
    expect(repo.fetchAccountsCalls, 1);

    // Simulate user navigating away (provider disposed because autoDispose).
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    // Simulate user navigating back to the wallets page.
    await tester.pumpWidget(_harness(repo: repo));
    await tester.pumpAndSettle();
    expect(find.text('ING'), findsOneWidget);
    expect(
      repo.fetchAccountsCalls,
      2,
      reason: 'autoDispose must refetch on remount',
    );
  });
}
