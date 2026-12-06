// Wave 09 S3 — wallets + transactions restyle.
//
// Keep-list (Step 0): one expectation per user action the screens offer
// today (DESIGN_HANDOFF.md:984-1091), plus the redesign checks (glass tones,
// design signs, map inside a GlassCard).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_detail_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_list_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_map_view.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_location_map_picker_screen.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_list_row.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

class _StubCurrencies extends CurrenciesController {
  _StubCurrencies({required super.prefs})
    : super(repository: _MockSettingsRepo()) {
    state = const [
      CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$'),
      CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
    ];
  }
}

const _cash = AccountOut(
  id: 'a',
  name: 'Cash',
  currency: 'EUR',
  category: 'cash',
  balance: '1050',
);
const _card = AccountOut(
  id: 'b',
  name: 'Card',
  currency: 'USD',
  category: 'credit_card',
  balance: '-500',
);
const _old = AccountOut(
  id: 'c',
  name: 'Old savings',
  currency: 'EUR',
  status: AccountStatus.archived,
  balance: '0',
);

TransactionOut _tx({
  String id = 'tx1',
  TransactionType type = TransactionType.expense,
  String amount = '5000',
  String merchant = 'Acme',
}) => TransactionOut(
  id: id,
  type: type,
  accountId: 'a',
  amount: amount,
  merchant: merchant,
  transactionTime: '${DateTime(2026, 10, 1, 12).millisecondsSinceEpoch}',
);

void _viewport(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
}

/// Placeholder pages for every route the screens push to; [pushed] records
/// each location the router resolves.
GoRouter _router(
  String initial,
  Map<String, Widget Function(GoRouterState)> screens,
  List<String> pushed,
) {
  const placeholders = [
    '/expenses/wallets/create',
    '/expenses/wallets/:id/edit',
    '/expenses/wallets/:id/transactions',
    '/expenses/wallets/:id',
    '/expenses/transactions/create',
    '/expenses/transactions/map-picker',
    '/expenses/transactions/:txId/edit',
    '/expenses/transactions/:txId',
    '/expenses/transactions',
    '/expenses/categories',
    '/expenses/budgets',
    '/expenses/statistics',
  ];
  return GoRouter(
    initialLocation: initial,
    redirect: (_, state) {
      pushed.add(state.uri.toString());
      return null;
    },
    routes: [
      for (final e in screens.entries)
        GoRoute(path: e.key, builder: (_, s) => e.value(s)),
      for (final p in placeholders)
        if (!screens.containsKey(p))
          GoRoute(
            path: p,
            builder: (_, s) => Scaffold(body: Text('page:${s.uri}')),
          ),
    ],
  );
}

Widget _app({
  required List<Override> overrides,
  GoRouter? router,
  Widget? home,
  Locale locale = const Locale('en'),
}) {
  final theme = ThemeData(extensions: [HoomiColors.light]);
  return ProviderScope(
    overrides: overrides,
    child: router != null
        ? MaterialApp.router(
            theme: theme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: locale,
            routerConfig: router,
          )
        : MaterialApp(
            theme: theme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: locale,
            home: home,
          ),
  );
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(Scaffold).first))!;

Color? _colorOf(WidgetTester tester, Finder text) =>
    tester.widget<Text>(text).style?.color;

void main() {
  late _MockRepo repo;

  setUpAll(() {
    registerFallbackValue(TransactionQuery.empty());
    registerFallbackValue(<String, dynamic>{});
    registerFallbackValue(const AccountUpdate());
  });

  setUp(() {
    HiddenAmountText.resetReveals();
    repo = _MockRepo();
    when(
      () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [_cash, _card, _old]);
    when(
      () => repo.fetchAccountBalance(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('cached balance only'));
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <CategoryOut>[]);
    when(
      () => repo.fetchTags(
        tagGroupId: any(named: 'tagGroupId'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const <TagOut>[]);
    when(
      () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <TagGroupOut>[]);
    when(
      () => repo.fetchTemplates(
        templateType: any(named: 'templateType'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const [
        TemplateOut(
          id: 't1',
          groupId: 'g',
          name: 'Coffee',
          scheduleType: ScheduleType.monthly,
          scheduleInterval: 0,
          scheduleNextTime: '0',
        ),
      ],
    );
    when(
      () => repo.fetchPictures(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <PictureOut>[]);
    when(
      () => repo.fetchTransactionsMap(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const [
        TransactionMapPoint(
          id: 'p1',
          amount: '1250',
          geoLatitude: 52.5,
          geoLongitude: 13.4,
          categoryName: 'Food',
        ),
      ],
    );
    when(
      () => repo.fetchMapTile(
        any(),
        any(),
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <int>[]);
  });

  List<Override> base() => [expensesRepositoryProvider.overrideWithValue(repo)];

  // ─── Wallets list ──────────────────────────────────────────────────────────

  group('wallets list keep-list', () {
    Future<List<String>> pumpList(WidgetTester tester) async {
      _viewport(tester, const Size(400, 1400));
      final pushed = <String>[];
      await tester.pumpWidget(
        _app(
          overrides: base(),
          router: _router('/expenses/wallets', {
            '/expenses/wallets': (_) => const ExpensesAccountListScreen(),
          }, pushed),
        ),
      );
      await tester.pumpAndSettle();
      return pushed;
    }

    testWidgets('wallet row opens wallet detail', (tester) async {
      final pushed = await pumpList(tester);
      await tester.tap(find.text('Cash'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/a');
    });

    testWidgets('Add wallet header action opens the wallet form', (
      tester,
    ) async {
      final pushed = await pumpList(tester);
      await tester.tap(find.byTooltip('Add wallet'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/create');
    });

    testWidgets('Add Transaction FAB opens the transaction form', (
      tester,
    ) async {
      final pushed = await pumpList(tester);
      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/transactions/create');
    });

    testWidgets('module shortcuts open transactions, categories, budgets, '
        'statistics', (tester) async {
      final pushed = await pumpList(tester);
      final l10n = _l10n(tester);
      const targets = {
        'expensesTransactionsList': '/expenses/transactions',
        'expensesCategories': '/expenses/categories',
        'expensesBudgets': '/expenses/budgets',
        'expensesStatistics': '/expenses/statistics',
      };
      for (final MapEntry(:key, :value) in targets.entries) {
        await tester.tap(find.text(drawerLabel(key, l10n)));
        await tester.pumpAndSettle();
        expect(pushed.last, value);
        Navigator.of(tester.element(find.textContaining('page:'))).pop();
        await tester.pumpAndSettle();
      }
    });

    testWidgets('All / Active / Archived filter keeps archived wallets apart', (
      tester,
    ) async {
      await pumpList(tester);
      expect(find.text('Old savings'), findsOneWidget);
      await tester.tap(find.text('Active').first);
      await tester.pumpAndSettle();
      expect(find.text('Old savings'), findsNothing);
      await tester.tap(find.text('Archived').first);
      await tester.pumpAndSettle();
      expect(find.text('Cash'), findsNothing);
      expect(find.text('Old savings'), findsOneWidget);
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      expect(find.text('Cash'), findsOneWidget);
    });

    testWidgets('search appears from five wallets and filters by name', (
      tester,
    ) async {
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          for (var i = 0; i < 5; i++)
            AccountOut(id: 'w$i', name: 'Wallet $i', currency: 'EUR'),
        ],
      );
      await pumpList(tester);
      await tester.enterText(find.byType(TextField), 'Wallet 3');
      await tester.pumpAndSettle();
      expect(find.text('Wallet 3'), findsWidgets);
      expect(find.text('Wallet 1'), findsNothing);
    });

    testWidgets('first run offers Add Wallet and no transaction FAB', (
      tester,
    ) async {
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
      final pushed = await pumpList(tester);
      expect(find.text('No wallets yet'), findsOneWidget);
      expect(find.text('Add Transaction'), findsNothing);
      await tester.tap(find.text('Add Wallet'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/create');
    });

    testWidgets('pull to refresh is available', (tester) async {
      await pumpList(tester);
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('Ctrl+F focuses the wallet search', (tester) async {
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          for (var i = 0; i < 5; i++)
            AccountOut(id: 'w$i', name: 'Wallet $i', currency: 'EUR'),
        ],
      );
      await pumpList(tester);
      Focus.of(tester.element(find.text('Wallet 1'))).requestFocus();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.focusNode?.hasFocus, isTrue);
    });

    testWidgets('redesign: negative wallet balance uses the danger tone and '
        'the design minus', (tester) async {
      await pumpList(tester);
      final money = find.text('−\$5.00');
      expect(money, findsWidgets);
      final g = tester.element(money.first).glass;
      expect(_colorOf(tester, money.first), g.danger.fg);
      expect(find.byType(GlassScreen), findsOneWidget);
    });

    testWidgets(
      'redesign: 320 px wide at 2x text in German does not overflow',
      (tester) async {
        _viewport(tester, const Size(320, 640));
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 640),
              textScaler: TextScaler.linear(2),
            ),
            child: _app(
              overrides: base(),
              locale: const Locale('de'),
              home: const ExpensesAccountListScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );
  });

  // ─── Wallet detail ─────────────────────────────────────────────────────────

  group('wallet detail keep-list', () {
    Future<List<String>> pumpDetail(
      WidgetTester tester, {
      String id = 'a',
    }) async {
      _viewport(tester, const Size(400, 1400));
      final pushed = <String>[];
      await tester.pumpWidget(
        _app(
          overrides: base(),
          router: _router('/expenses/wallets/$id', {
            '/expenses/wallets/:id': (s) =>
                ExpensesAccountDetailScreen(accountId: s.pathParameters['id']!),
          }, pushed),
        ),
      );
      await tester.pumpAndSettle();
      return pushed;
    }

    testWidgets('edit pencil opens the wallet form', (tester) async {
      final pushed = await pumpDetail(tester);
      await tester.tap(find.byTooltip('Edit wallet'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/a/edit');
    });

    testWidgets('Add Transaction preselects this wallet', (tester) async {
      final pushed = await pumpDetail(tester);
      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/transactions/create?accountId=a');
    });

    testWidgets('View Transactions opens the wallet ledger', (tester) async {
      final pushed = await pumpDetail(tester);
      await tester.ensureVisible(find.text('View Transactions'));
      await tester.tap(find.text('View Transactions'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/a/transactions');
    });

    testWidgets('Edit wallet quick action opens the wallet form', (
      tester,
    ) async {
      final pushed = await pumpDetail(tester);
      final row = find.text('Edit wallet');
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/wallets/a/edit');
    });

    testWidgets('Archive wallet confirms first, then archives', (tester) async {
      when(
        () => repo.updateAccount(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _cash);
      await pumpDetail(tester);
      await tester.ensureVisible(find.text('Archive wallet'));
      await tester.tap(find.text('Archive wallet'));
      await tester.pumpAndSettle();
      verifyNever(
        () => repo.updateAccount(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      await tester.tap(find.text('Archive Wallet'));
      await tester.pumpAndSettle();
      verify(
        () => repo.updateAccount(
          'a',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('archived wallet offers Unarchive wallet', (tester) async {
      when(
        () => repo.updateAccount(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _old);
      await pumpDetail(tester, id: 'c');
      expect(find.text('Archive wallet'), findsNothing);
      await tester.ensureVisible(find.text('Unarchive wallet'));
      await tester.tap(find.text('Unarchive wallet'));
      await tester.pumpAndSettle();
      verify(
        () => repo.updateAccount(
          'c',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('Delete wallet confirms first, then deletes', (tester) async {
      when(
        () => repo.deleteAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await pumpDetail(tester);
      await tester.ensureVisible(find.text('Delete wallet'));
      await tester.tap(find.text('Delete wallet'));
      await tester.pumpAndSettle();
      verifyNever(
        () => repo.deleteAccount(any(), cancelToken: any(named: 'cancelToken')),
      );
      await tester.tap(find.text('Delete Wallet'));
      await tester.pumpAndSettle();
      verify(
        () => repo.deleteAccount('a', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    testWidgets('redesign: balance hero uses the danger tone when negative', (
      tester,
    ) async {
      await pumpDetail(tester, id: 'b');
      final money = find.text('−\$5.00');
      expect(money, findsOneWidget);
      final g = tester.element(money).glass;
      expect(_colorOf(tester, money), g.danger.fg);
    });
  });

  // ─── Wallet form ───────────────────────────────────────────────────────────

  group('wallet form keep-list', () {
    Future<void> pumpForm(
      WidgetTester tester, {
      String? accountId,
      Size size = const Size(500, 2000),
    }) async {
      _viewport(tester, size);
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      when(
        () => repo.fetchAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _cash);
      await tester.pumpWidget(
        _app(
          overrides: [
            ...base(),
            sharedPreferencesProvider.overrideWithValue(prefs),
            currenciesControllerProvider.overrideWith(
              (ref) => _StubCurrencies(prefs: prefs),
            ),
            activeGroupNotifierProvider.overrideWith(
              (ref) => ActiveGroupNotifier()
                ..state = const GroupInfo(id: 'g', name: 'G', currency: 'EUR'),
            ),
          ],
          home: ExpensesAccountFormScreen(accountId: accountId),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('create offers every field, Save and Close', (tester) async {
      await pumpForm(tester);
      expect(find.text('Add Wallet'), findsWidgets);
      expect(find.byKey(const Key('walletCategoryDropdown')), findsOneWidget);
      expect(find.byKey(const Key('walletCurrencyDropdown')), findsOneWidget);
      expect(find.byKey(const Key('walletParentDropdown')), findsOneWidget);
      expect(
        find.byKey(const Key('walletInitialBalanceField')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('walletStatusDropdown')), findsNothing);
      expect(find.text('Color'), findsWidgets);
      expect(find.text('Notes'), findsWidgets);
      expect(find.text('Save Wallet'), findsOneWidget);
      expect(find.byTooltip('Close'), findsOneWidget);
    });

    testWidgets('empty name is rejected inline', (tester) async {
      await pumpForm(tester);
      await tester.tap(find.text('Save Wallet'));
      await tester.pumpAndSettle();
      expect(find.text('Name is required'), findsOneWidget);
    });

    testWidgets('fields keep their accessible names', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpForm(tester);
      final l10n = _l10n(tester);
      for (final (finder, label) in [
        (find.byType(TextFormField).first, l10n.expensesWalletNameLabel),
        (
          find.byKey(const Key('walletCategoryDropdown')),
          l10n.expensesWalletTypeLabel,
        ),
        (
          find.byKey(const Key('walletCurrencyDropdown')),
          l10n.expensesWalletCurrencyLabel,
        ),
        (
          find.byKey(const Key('walletParentDropdown')),
          l10n.expensesWalletParentLabel,
        ),
        (
          find.byKey(const Key('walletInitialBalanceField')),
          l10n.expensesWalletInitialBalanceLabel,
        ),
      ]) {
        expect(tester.getSemantics(finder).label, contains(label));
      }
      semantics.dispose();
    });

    testWidgets('dragging the form dismisses the keyboard', (tester) async {
      await pumpForm(tester, size: const Size(400, 600));
      await tester.tap(find.byType(TextFormField).first);
      await tester.pump();
      expect(FocusManager.instance.primaryFocus?.context, isNotNull);
      final hadFocus = FocusManager.instance.primaryFocus;
      await tester.drag(find.byType(ListView).first, const Offset(0, -200));
      await tester.pumpAndSettle();
      expect(hadFocus?.hasFocus, isFalse);
    });

    testWidgets('edit offers Status and Save Changes', (tester) async {
      await pumpForm(tester, accountId: 'a');
      expect(find.text('Edit Wallet'), findsWidgets);
      expect(find.byKey(const Key('walletStatusDropdown')), findsOneWidget);
      expect(find.byKey(const Key('walletInitialBalanceField')), findsNothing);
      expect(find.text('Save Changes'), findsOneWidget);
    });
  });

  // ─── All transactions ──────────────────────────────────────────────────────

  group('transactions list keep-list', () {
    Future<List<String>> pumpTx(
      WidgetTester tester, {
      Size size = const Size(400, 1400),
      List<TransactionOut>? txs,
      int? total,
    }) async {
      final list = txs ?? [_tx()];
      when(
        () => repo.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TransactionListOut(
          transactions: list,
          totalCount: total ?? list.length,
        ),
      );
      _viewport(tester, size);
      final pushed = <String>[];
      await tester.pumpWidget(
        _app(
          overrides: base(),
          router: _router('/expenses/transactions', {
            '/expenses/transactions': (_) =>
                const ExpensesTransactionsAllScreen(),
          }, pushed),
        ),
      );
      await tester.pumpAndSettle();
      return pushed;
    }

    testWidgets('row opens transaction detail', (tester) async {
      final pushed = await pumpTx(tester);
      await tester.tap(find.text('Acme'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/transactions/tx1');
    });

    testWidgets('Add Transaction FAB opens create', (tester) async {
      final pushed = await pumpTx(tester);
      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/transactions/create');
    });

    testWidgets('Export opens the export sheet', (tester) async {
      await pumpTx(tester);
      await tester.tap(find.byTooltip('Export'));
      await tester.pumpAndSettle();
      expect(
        find.text('Export all matching transactions to CSV?'),
        findsOneWidget,
      );
    });

    testWidgets('filter sheet Reset and Apply are reachable at 390x640', (
      tester,
    ) async {
      await pumpTx(tester, size: const Size(390, 640));
      await tester.tap(find.byTooltip('Filters'));
      await tester.pumpAndSettle();
      final apply = find.widgetWithText(HButton, 'Apply');
      final reset = find.widgetWithText(HButton, 'Reset filters');
      await tester.ensureVisible(reset);
      await tester.pumpAndSettle();
      expect(reset.hitTestable(), findsOneWidget);
      await tester.ensureVisible(apply);
      await tester.pumpAndSettle();
      expect(apply.hitTestable(), findsOneWidget);
      await tester.tap(apply);
      await tester.pumpAndSettle();
      expect(apply, findsNothing);
    });

    testWidgets('Filters opens the filter sheet with Reset and Apply', (
      tester,
    ) async {
      await pumpTx(tester);
      await tester.tap(find.byTooltip('Filters'));
      await tester.pumpAndSettle();
      expect(find.text('Reset filters'), findsWidgets);
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();
      expect(find.text('Apply'), findsNothing);
    });

    testWidgets('search field filters by keyword', (tester) async {
      await pumpTx(tester);
      await tester.enterText(find.byType(TextField).first, 'zzz');
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
      final captured = verify(
        () => repo.fetchTransactions(
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured;
      expect(
        captured.whereType<TransactionQuery>().any((q) => q.keyword == 'zzz'),
        isTrue,
      );
    });

    testWidgets('List / Calendar toggle switches to the month calendar', (
      tester,
    ) async {
      when(
        () => repo.fetchTransactionCalendar(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const CalendarOut());
      await pumpTx(tester);
      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Previous month'), findsOneWidget);
      await tester.tap(find.text('List'));
      await tester.pumpAndSettle();
      expect(find.text('Acme'), findsOneWidget);
    });

    testWidgets('ticking a row shows the selection bar with Delete and clear', (
      tester,
    ) async {
      await pumpTx(tester);
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();
      expect(find.text('Delete (1)'), findsOneWidget);
      await tester.tap(find.text('Delete (1)'));
      await tester.pumpAndSettle();
      expect(find.text('Delete transactions'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      expect(find.text('Delete (1)'), findsNothing);
    });

    testWidgets('pagination moves to the next page and offers a page size', (
      tester,
    ) async {
      await pumpTx(
        tester,
        txs: [for (var i = 0; i < 25; i++) _tx(id: 't$i', merchant: 'M$i')],
        total: 60,
      );
      expect(find.text('Showing 1-25 of 60'), findsOneWidget);
      expect(find.byType(DropdownButton<int>), findsOneWidget);
      await tester.tap(find.byTooltip('Next page'));
      await tester.pumpAndSettle();
      expect(find.text('Showing 26-50 of 60'), findsOneWidget);
      expect(find.byTooltip('Previous page'), findsOneWidget);
    });

    testWidgets('wide table keeps row Edit and Delete', (tester) async {
      final pushed = await pumpTx(tester, size: const Size(1200, 900));
      expect(find.byTooltip('Edit'), findsOneWidget);
      expect(find.byTooltip('Delete'), findsOneWidget);
      await tester.ensureVisible(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      expect(pushed.last, '/expenses/transactions/tx1/edit');
    });

    testWidgets('redesign: income rows use the ok tone and a plus sign; '
        'expenses the design minus', (tester) async {
      await pumpTx(
        tester,
        txs: [
          _tx(id: 'i', type: TransactionType.income, merchant: 'Salary'),
          _tx(id: 'e', merchant: 'Shop', amount: '1250'),
        ],
      );
      final income = find.text('+€50.00');
      expect(income, findsOneWidget);
      final g = tester.element(income).glass;
      expect(_colorOf(tester, income), g.ok.fg);
      expect(find.text('−€12.50'), findsOneWidget);
      expect(find.byType(GlassScreen), findsOneWidget);
    });

    testWidgets('redesign: hidden amounts stay masked in rows', (tester) async {
      await pumpTx(
        tester,
        txs: [
          const TransactionOut(
            id: 'h',
            type: TransactionType.expense,
            accountId: 'a',
            amount: '900',
            merchant: 'Secret',
            hideAmount: true,
          ),
        ],
      );
      expect(find.text(kHiddenAmountMask), findsOneWidget);
      expect(find.textContaining('9.00'), findsNothing);
    });
  });

  testWidgets('redesign: transactions list, form, wallet detail and map '
      'picker at 320 px, 2x text, Arabic do not overflow', (tester) async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          _tx(),
          _tx(id: 'i', type: TransactionType.income),
        ],
        totalCount: 2,
      ),
    );
    _viewport(tester, const Size(320, 640));
    for (final screen in const <Widget>[
      ExpensesTransactionsAllScreen(),
      ExpensesTransactionFormScreen(),
      ExpensesAccountDetailScreen(accountId: 'b'),
      ExpensesLocationMapPickerScreen(initialLat: 52.5, initialLng: 13.4),
    ]) {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(2),
          ),
          child: _app(
            overrides: base(),
            locale: const Locale('ar'),
            home: screen,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '${screen.runtimeType}');
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('map picker keeps Cancel and Confirm fully visible '
      '(320x640 2x ar/de, 640x360 1x)', (tester) async {
    for (final (size, scale, locale) in const [
      (Size(320, 640), 2.0, Locale('ar')),
      (Size(320, 640), 2.0, Locale('de')),
      (Size(640, 360), 1.0, Locale('de')),
    ]) {
      final label = '$size ${scale}x $locale';
      _viewport(tester, size);
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(scale),
          ),
          child: _app(
            overrides: base(),
            locale: locale,
            home: const ExpensesLocationMapPickerScreen(
              initialLat: 52.5,
              initialLng: 13.4,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: label);
      final l10n = await AppLocalizations.delegate.load(locale);
      for (final text in [
        l10n.commonCancel,
        l10n.expensesFormLocationConfirmSelection,
      ]) {
        final button = find.ancestor(
          of: find.text(text),
          matching: find.byType(HButton),
        );
        expect(button, findsOneWidget, reason: '$text $label');
        final rect = tester.getRect(button);
        expect(
          rect.top >= 0 &&
              rect.left >= 0 &&
              rect.bottom <= size.height &&
              rect.right <= size.width,
          isTrue,
          reason: '"$text" $rect inside the viewport ($label)',
        );
        expect(button.hitTestable(), findsOneWidget, reason: '$text $label');
        expect(
          find.ancestor(of: button, matching: find.byType(Scrollable)),
          findsNothing,
          reason: '"$text" never scrolls away ($label)',
        );
      }
      await tester.pumpWidget(const SizedBox());
    }
  });

  // ─── Transaction form ──────────────────────────────────────────────────────

  group('transaction form keep-list', () {
    Future<void> pumpForm(WidgetTester tester) async {
      _viewport(tester, const Size(800, 3200));
      await tester.pumpWidget(
        _app(overrides: base(), home: const ExpensesTransactionFormScreen()),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('create offers every section and action', (tester) async {
      await pumpForm(tester);
      // Template, type toggle, amount tools.
      expect(find.text('Start from a template'), findsOneWidget);
      for (final t in ['Modify balance', 'Income', 'Expense', 'Transfer']) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      expect(find.byTooltip('Calculator'), findsOneWidget);
      expect(find.text('Scan Receipt'), findsOneWidget);
      expect(find.text('Hide amount'), findsOneWidget);
      // Details, date, tags, location, notes, split, pictures.
      expect(find.text('Cash (EUR)'), findsOneWidget);
      expect(find.byIcon(Icons.event_rounded), findsOneWidget);
      expect(find.text('Add tag'), findsOneWidget);
      expect(find.text('Pick on map'), findsOneWidget);
      expect(find.text('Use my location'), findsOneWidget);
      expect(find.text('Split transaction'), findsWidgets);
      expect(find.text('Pick from Gallery'), findsOneWidget);
      expect(find.text('Take Photo'), findsOneWidget);
      // Submit.
      expect(find.text('Save and add another'), findsOneWidget);
      expect(find.text('Save Transaction'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('calculator sheet opens with Use Result', (tester) async {
      await pumpForm(tester);
      await tester.tap(find.byTooltip('Calculator'));
      await tester.pumpAndSettle();
      expect(find.text('Use Result'), findsOneWidget);
    });

    testWidgets('split adds a line', (tester) async {
      await pumpForm(tester);
      await tester.tap(find.byType(Switch).last);
      await tester.pumpAndSettle();
      expect(find.text('Add split'), findsOneWidget);
      expect(find.byTooltip('Remove'), findsOneWidget);
    });

    testWidgets('Arabic-Indic digits with a comma decimal are accepted', (
      tester,
    ) async {
      await pumpForm(tester);
      await tester.enterText(find.byType(TextFormField).first, '١٢,٥');
      await tester.tap(find.text('Save Transaction'));
      await tester.pump();
      expect(find.text('Enter a valid positive amount'), findsNothing);
      expect(find.text('Amount is required'), findsNothing);
    });

    testWidgets('redesign: sections are glass cards', (tester) async {
      await pumpForm(tester);
      expect(find.byType(GlassCard), findsWidgets);
    });
  });

  // ─── Map view + picker ─────────────────────────────────────────────────────

  group('map keep-list', () {
    testWidgets('map route draws one glass top bar with back', (tester) async {
      _viewport(tester, const Size(400, 900));
      final pushed = <String>[];
      final router = _router('/start', {
        '/start': (_) => const Scaffold(body: Text('start')),
        '/expenses/map': (_) => const ExpensesMapScreen(),
      }, pushed);
      await tester.pumpWidget(_app(overrides: base(), router: router));
      await tester.pumpAndSettle();
      router.push('/expenses/map');
      await tester.pumpAndSettle();
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byType(AppBar), findsNothing);
      expect(find.text('Map view'), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('start'), findsOneWidget);
    });

    testWidgets('TransactionLocationPreview shows one location in a glass '
        'card', (tester) async {
      await tester.pumpWidget(
        _app(
          overrides: base(),
          home: const Scaffold(
            body: TransactionLocationPreview(lat: 52.5, lng: 13.4, height: 160),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final painter = find.byWidgetPredicate(
        (w) =>
            w is CustomPaint &&
            w.painter.runtimeType.toString() == '_MarkerPainter',
      );
      expect(
        find.ancestor(of: painter, matching: find.byType(GlassCard)),
        findsOneWidget,
      );
      expect(tester.getSize(painter).height, 160);
      verify(
        () => repo.fetchMapTile(
          'osm',
          13,
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(9);
      verifyNever(
        () => repo.fetchTransactionsMap(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('map view lists points with Open in OpenStreetMap, map is in '
        'a GlassCard', (tester) async {
      _viewport(tester, const Size(800, 1200));
      await tester.pumpWidget(
        _app(
          overrides: base(),
          home: const Scaffold(body: ExpensesTransactionsMapView()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('52.50000'), findsOneWidget);
      expect(find.byTooltip('Open in OpenStreetMap'), findsOneWidget);
      expect(
        find.ancestor(
          of: find.byWidgetPredicate(
            (w) =>
                w is CustomPaint &&
                w.painter.runtimeType.toString() == '_MarkerPainter',
          ),
          matching: find.byType(GlassCard),
        ),
        findsWidgets,
      );
    });

    testWidgets('picker: Cancel and Use this location', (tester) async {
      _viewport(tester, const Size(800, 1200));
      await tester.pumpWidget(
        _app(
          overrides: base(),
          home: const ExpensesLocationMapPickerScreen(
            initialLat: 52.5,
            initialLng: 13.4,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Use this location'), findsOneWidget);
      expect(find.text('Not picked'), findsOneWidget);
    });
  });

  // ─── Row widget (S1 reuses it) ─────────────────────────────────────────────

  testWidgets('TransactionListRow keeps its constructor and opens on tap', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      _app(
        overrides: const [],
        home: Scaffold(
          body: TransactionListRow(
            tx: _tx(),
            account: _cash,
            category: null,
            onTap: () => tapped++,
            onEdit: () {},
            onDelete: () {},
          ),
        ),
      ),
    );
    await tester.tap(find.text('Acme'));
    expect(tapped, 1);
  });
}
