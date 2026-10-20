import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/expenses/data/account_detail_controller.dart';
import 'package:hoomi_app/features/expenses/data/account_form_controller.dart';
import 'package:hoomi_app/features/expenses/data/account_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_account_form_screen.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

class _MockAccountDetailController extends Mock
    implements AccountDetailController {}

class _FakeAccountCreate extends Fake implements AccountCreate {}

class _FakeAccountUpdate extends Fake implements AccountUpdate {}

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
    : super(repository: _MockRepo()) {
    state = const [
      CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$'),
      CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
      CurrencyDto(code: 'GBP', name: 'British Pound', symbol: '£'),
    ];
  }
}

class _StubAccountListController extends AccountListController {
  _StubAccountListController._()
    : super(repository: _NoopRepository(), cancelToken: CancelToken());

  factory _StubAccountListController.fixed() => _StubAccountListController._();

  @override
  AccountListState get state => const AccountListState(
    status: AccountListStatus.loaded,
    accounts: [
      AccountOut(
        id: 'parent-1',
        name: 'Main',
        category: 'cash',
        accountType: 'single_account',
        currency: 'EUR',
      ),
    ],
  );

  @override
  Future<void> load() async {}
}

class _NoopRepository implements ExpensesRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _harness(
  SharedPreferences prefs, {
  String? accountId,
  AccountDetailController? accountDetailController,
  AccountFormController? formController,
  AccountListController? listController,
}) {
  return MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        currenciesControllerProvider.overrideWith(
          (ref) => _StubCurrenciesController(prefs: prefs),
        ),
        activeGroupNotifierProvider.overrideWith((ref) {
          final notifier = ActiveGroupNotifier();
          notifier.state = const GroupInfo(id: 'g', name: 'G', currency: 'EUR');
          return notifier;
        }),
        if (accountDetailController != null)
          accountDetailControllerProvider.overrideWith(
            (ref, id) => accountDetailController,
          ),
        if (formController != null)
          accountFormControllerProvider.overrideWith(
            (ref, accountId) => formController,
          ),
        if (listController != null)
          accountListControllerProvider.overrideWith((ref) => listController),
      ],
      child: ExpensesAccountFormScreen(accountId: accountId),
    ),
  );
}

class _SpyAccountFormController extends AccountFormController {
  _SpyAccountFormController({required this.onSaveCreate, this.onSaveEdit})
    : super(
        repository: _NoopRepository(),
        accountId: null,
        cancelToken: CancelToken(),
      );

  final void Function(AccountCreate) onSaveCreate;
  final void Function(String, AccountUpdate)? onSaveEdit;

  @override
  Future<AccountOut> saveCreate(AccountCreate request) async {
    onSaveCreate(request);
    return const AccountOut(id: 'x', name: 'x', currency: 'eur');
  }

  @override
  Future<AccountOut> saveEdit(String id, AccountUpdate request) async {
    onSaveEdit?.call(id, request);
    return const AccountOut(id: 'x', name: 'x', currency: 'eur');
  }
}

class _MockAccountDetailControllerForEdit extends Mock
    implements AccountDetailController {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeAccountCreate());
    registerFallbackValue(_FakeAccountUpdate());
  });

  testWidgets('create mode: currency dropdown items come from provider', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_harness(prefs));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('walletCurrencyDropdown')));
    await tester.pumpAndSettle();

    expect(find.text('USD — US Dollar (\$)').hitTestable(), findsOneWidget);
    expect(find.text('EUR — Euro (€)').hitTestable(), findsOneWidget);
  });

  testWidgets('edit mode: preselects account currency', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = _MockAccountDetailController();
    when(() => controller.state).thenReturn(
      const AsyncValue.data(
        AccountOut(id: 'some-id', name: 'GBP wallet', currency: 'GBP'),
      ),
    );
    when(() => controller.addListener(any(), fireImmediately: true)).thenAnswer(
      (invocation) {
        final listener =
            invocation.positionalArguments.first
                as void Function(AsyncValue<AccountOut>);
        listener(controller.state);
        return () {};
      },
    );

    await tester.pumpWidget(
      _harness(
        prefs,
        accountId: 'some-id',
        accountDetailController: controller,
      ),
    );
    await tester.pumpAndSettle();

    final dropdown = tester.widget<DropdownButtonFormField<String>>(
      find.byKey(const Key('walletCurrencyDropdown')),
    );
    expect(dropdown.initialValue, 'GBP');
  });

  testWidgets(
    'create mode: category dropdown defaults to cash and lists all 9 types',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      await tester.pumpWidget(_harness(prefs));
      await tester.pumpAndSettle();

      final typeDropdown = tester.widget<DropdownButtonFormField<String>>(
        find.byKey(const Key('walletCategoryDropdown')),
      );
      expect(typeDropdown.initialValue, 'cash');

      await tester.tap(find.byKey(const Key('walletCategoryDropdown')));
      await tester.pumpAndSettle();

      for (final label in const [
        'Cash',
        'Checking account',
        'Credit card',
        'Virtual',
        'Debt',
        'Receivables',
        'Investment',
        'Savings account',
        'Certificate of deposit',
      ]) {
        expect(find.text(label).hitTestable(), findsOneWidget);
      }
    },
  );

  testWidgets('create mode: submit sends backend-correct payload', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    AccountCreate? captured;
    final spy = _SpyAccountFormController(
      onSaveCreate: (req) => captured = req,
    );

    await tester.pumpWidget(
      _harness(
        prefs,
        formController: spy,
        listController: _StubAccountListController.fixed(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Main Wallet');
    await tester.enterText(
      find.byKey(const Key('walletInitialBalanceField')),
      '12.50',
    );
    await tester.ensureVisible(find.text('Save Wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Wallet'));
    await tester.pumpAndSettle();

    expect(captured, isNotNull);
    expect(captured!.name, 'Main Wallet');
    expect(captured!.accountType, 'single_account');
    expect(captured!.category, 'cash');
    expect(captured!.currency, 'EUR');
    // Backend `initialBalance` is int64 cents as a string.
    expect(captured!.initialBalance, '1250');
    expect(captured!.color, '#9E9E9E');
    expect(captured!.status, AccountStatus.active);
  });

  testWidgets(
    'create mode: parent dropdown sends parentAccountId when chosen',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      AccountCreate? captured;
      final spy = _SpyAccountFormController(
        onSaveCreate: (req) => captured = req,
      );
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _harness(
          prefs,
          formController: spy,
          listController: _StubAccountListController.fixed(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'Sub Wallet');
      await tester.ensureVisible(find.byKey(const Key('walletParentDropdown')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('walletParentDropdown')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Main').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save Wallet'));
      await tester.pumpAndSettle();

      expect(captured, isNotNull);
      expect(captured!.parentAccountId, 'parent-1');
      // Sub-wallets are single accounts; the server promotes the parent.
      expect(captured!.accountType, 'single_account');
    },
  );

  testWidgets('edit mode: change status to archived and submit', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = _MockAccountDetailControllerForEdit();
    when(() => controller.state).thenReturn(
      const AsyncValue.data(
        AccountOut(
          id: 'a1',
          name: 'Wallet',
          category: 'cash',
          accountType: 'single_account',
          currency: 'EUR',
        ),
      ),
    );
    when(() => controller.addListener(any(), fireImmediately: true)).thenAnswer(
      (invocation) {
        final listener =
            invocation.positionalArguments.first
                as void Function(AsyncValue<AccountOut>);
        listener(controller.state);
        return () {};
      },
    );

    AccountUpdate? captured;
    final spy = _SpyAccountFormController(
      onSaveCreate: (_) {},
      onSaveEdit: (_, req) => captured = req,
    );

    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _harness(
        prefs,
        accountId: 'a1',
        accountDetailController: controller,
        formController: spy,
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('walletStatusDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('walletStatusDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Archived').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(captured, isNotNull);
    expect(captured!.status, AccountStatus.archived);
    expect(captured!.name, 'Wallet');
    // Currency is set-once server-side, so edit never sends it.
    expect(captured!.currency, isNull);
  });
}
