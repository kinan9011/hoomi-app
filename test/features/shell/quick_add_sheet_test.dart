import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expense_quick_sheet.dart';
import 'package:hoomi_app/features/shell/widgets/quick_add_sheet.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meters_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_reading_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

class _StubAuthController extends AuthController {
  _StubAuthController({required super.read, required AuthState initialState})
    : super(tokenStore: _MockAuthTokenStore()) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

class _MockUtilitiesRepository extends Mock implements UtilitiesRepository {}

/// Expense quick sheet data: one wallet, no categories; never hits Dio.
class _StubExpensesRepository extends Fake implements ExpensesRepository {
  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      const [AccountOut(id: 'w1', name: 'Joint account')];

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async => const AccountBalanceOut();

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [];
}

/// Meters controller frozen on one meter; never hits the network.
class _StubMetersController extends UtilitiesMetersController {
  _StubMetersController()
    : super(
        repository: _MockUtilitiesRepository(),
        cancelToken: CancelToken(),
      ) {
    state = const UtilitiesMetersState(
      status: UtilitiesMetersStatus.loaded,
      meters: [
        MeterOut(
          id: 'm1',
          groupId: 'g1',
          name: 'Kitchen power',
          type: MeterType.electricity,
          unit: 'kWh',
        ),
      ],
      meterStatsById: {},
      isLoadingStats: false,
    );
  }

  @override
  Future<void> load() async {}
}

const _allPerms = ['items:create', 'locations:create', 'tags:create'];
final _allModules = {for (final m in HoomiModule.values) m.id};

AuthUser _user(List<String> permissions) => AuthUser(
  id: 'u1',
  name: 'Test',
  email: 't@t.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'group-1',
  isOwner: false,
  permissions: permissions,
);

/// Every quick add target plus `/scan`; each shows `at <uri>`.
const _targets = [
  Routes.itemsNew_,
  Routes.pantryFoodNew_,
  Routes.shoppingNew_,
  Routes.expensesTransactionCreate_,
  Routes.locations_,
  Routes.maintenance_,
  Routes.subscriptionTrackerCreate_,
  Routes.tags_,
  Routes.pantrySuppliesNew_,
  Routes.recipesNew_,
  Routes.wardrobeItemNew_,
  Routes.printingCreate_,
  Routes.scan_,
];

/// Pumps a router whose home has an `open` button calling [showQuickAdd].
Future<GoRouter> _pump(
  WidgetTester tester, {
  AuthUser? user,
  List<String> permissions = _allPerms,
  Set<String>? usable,
  Locale locale = const Locale('en'),
  double textScale = 1,
  bool open = true,
}) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  final auth = _StubAuthController(
    read: container.read,
    initialState: AuthState(
      status: AuthStatus.authenticated,
      user: user ?? _user(permissions),
    ),
  );
  Widget page(GoRouterState s) => Scaffold(body: Text('at ${s.uri}'));
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showQuickAdd(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
      for (final path in _targets)
        GoRoute(path: path, builder: (_, s) => page(s)),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      // A fresh scope per pump, so a second pump in one test gets its own
      // auth state.
      key: UniqueKey(),
      overrides: [
        authControllerProvider.overrideWith((ref) => auth),
        usableModulesProvider.overrideWithValue(usable ?? _allModules),
        utilitiesMetersControllerProvider.overrideWith(
          (ref) => _StubMetersController(),
        ),
        expensesRepositoryProvider.overrideWithValue(_StubExpensesRepository()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  if (open) {
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }
  return router;
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  group('gating', () {
    testWidgets('lists only enabled + permitted entries', (tester) async {
      await _pump(
        tester,
        permissions: const ['items:create'],
        usable: {HoomiModule.food.id, HoomiModule.shopping.id},
      );

      expect(find.text(l10n.quickAddTitle), findsOneWidget);
      expect(find.text(l10n.quickAddItemTitle), findsOneWidget);
      expect(find.text(l10n.quickAddFoodTitle), findsOneWidget);
      expect(find.text(l10n.quickAddShoppingTitle), findsOneWidget);
      for (final hidden in [
        l10n.quickAddLocationTitle,
        l10n.quickAddTagTitle,
        l10n.quickAddExpenseTitle,
        l10n.quickAddReminderTitle,
        l10n.quickAddMeterTitle,
        l10n.quickAddSubscriptionTitle,
        l10n.quickAddSupplyTitle,
        l10n.quickAddRecipeTitle,
        l10n.quickAddClothingTitle,
        l10n.quickAddSpoolTitle,
      ]) {
        expect(find.text(hidden), findsNothing, reason: hidden);
      }
    });

    testWidgets('maintenance entry hidden when module off', (tester) async {
      await _pump(
        tester,
        usable: _allModules.difference({HoomiModule.maintenance.id}),
      );
      expect(find.text(l10n.quickAddReminderTitle), findsNothing);
      expect(find.text(l10n.quickAddItemTitle), findsOneWidget);
    });

    testWidgets('maintenance entry shown when module on', (tester) async {
      await _pump(tester, usable: {HoomiModule.maintenance.id});
      expect(find.text(l10n.quickAddReminderTitle), findsOneWidget);
    });

    testWidgets('all thirteen entries in design order when all allowed', (
      tester,
    ) async {
      await _pump(tester);
      final titles = [
        l10n.quickAddItemTitle,
        l10n.quickAddFoodTitle,
        l10n.quickAddShoppingTitle,
        l10n.quickAddExpenseTitle,
        l10n.quickAddLocationTitle,
        l10n.quickAddReminderTitle,
        l10n.quickAddMeterTitle,
        l10n.quickAddSubscriptionTitle,
        l10n.quickAddTagTitle,
        l10n.quickAddSupplyTitle,
        l10n.quickAddRecipeTitle,
        l10n.quickAddClothingTitle,
        l10n.quickAddSpoolTitle,
      ];
      final shown = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data)
          .where(titles.contains)
          .toList();
      expect(shown, titles);
    });

    // Permission-gated core entries: shown with the permission (even with
    // every module off), hidden without it.
    for (final (perm, title) in [
      ('items:create', (AppLocalizations l) => l.quickAddItemTitle),
      ('locations:create', (AppLocalizations l) => l.quickAddLocationTitle),
      ('tags:create', (AppLocalizations l) => l.quickAddTagTitle),
    ]) {
      testWidgets('$perm gates its entry', (tester) async {
        await _pump(tester, permissions: [perm], usable: const {});
        expect(find.text(title(l10n)), findsOneWidget);

        await _pump(
          tester,
          permissions: _allPerms.where((p) => p != perm).toList(),
          usable: _allModules,
        );
        expect(find.text(title(l10n)), findsNothing);
      });
    }

    // Module-gated entries: shown only when their module is usable.
    for (final (module, title) in [
      (HoomiModule.food, (AppLocalizations l) => l.quickAddFoodTitle),
      (HoomiModule.shopping, (AppLocalizations l) => l.quickAddShoppingTitle),
      (HoomiModule.expenses, (AppLocalizations l) => l.quickAddExpenseTitle),
      (HoomiModule.utilities, (AppLocalizations l) => l.quickAddMeterTitle),
      (
        HoomiModule.subscriptionTracker,
        (AppLocalizations l) => l.quickAddSubscriptionTitle,
      ),
      (HoomiModule.supplies, (AppLocalizations l) => l.quickAddSupplyTitle),
      (HoomiModule.recipes, (AppLocalizations l) => l.quickAddRecipeTitle),
      (HoomiModule.wardrobe, (AppLocalizations l) => l.quickAddClothingTitle),
      (HoomiModule.printing, (AppLocalizations l) => l.quickAddSpoolTitle),
    ]) {
      testWidgets('${module.id} module gates its entry', (tester) async {
        await _pump(tester, permissions: const [], usable: {module.id});
        expect(find.text(title(l10n)), findsOneWidget);

        await _pump(tester, usable: _allModules.difference({module.id}));
        expect(find.text(title(l10n)), findsNothing);
      });
    }

    testWidgets('nothing to add: the sheet does not open', (tester) async {
      await _pump(tester, permissions: const [], usable: const {});
      expect(find.text(l10n.quickAddTitle), findsNothing);
    });

    testWidgets('no user: no entries, the sheet does not open', (tester) async {
      final scratch = ProviderContainer();
      addTearDown(scratch.dispose);
      final auth = _StubAuthController(
        read: scratch.read,
        initialState: const AuthState(status: AuthStatus.unauthenticated),
      );
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith((ref) => auth),
          usableModulesProvider.overrideWithValue(_allModules),
        ],
      );
      addTearDown(container.dispose);
      late List<QuickAddEntry> entries;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Consumer(
              builder: (context, ref, _) {
                entries = quickAddEntries(ref, l10n);
                return TextButton(
                  onPressed: () => showQuickAdd(context),
                  child: const Text('open'),
                );
              },
            ),
          ),
        ),
      );
      expect(entries, isEmpty);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.quickAddTitle), findsNothing);
    });
  });

  group('navigation', () {
    for (final (title, uri, pushes) in [
      ((AppLocalizations l) => l.quickAddItemTitle, '/items/new', true),
      ((AppLocalizations l) => l.quickAddFoodTitle, '/pantry/food/new', true),
      ((AppLocalizations l) => l.quickAddShoppingTitle, '/shopping/new', true),
      (
        (AppLocalizations l) => l.quickAddLocationTitle,
        '/locations?create=1',
        false,
      ),
      (
        (AppLocalizations l) => l.quickAddReminderTitle,
        '/maintenance?create=1',
        false,
      ),
      (
        (AppLocalizations l) => l.quickAddSubscriptionTitle,
        '/subscription-tracker/create',
        true,
      ),
      ((AppLocalizations l) => l.quickAddTagTitle, '/tags?create=1', true),
      (
        (AppLocalizations l) => l.quickAddSupplyTitle,
        '/pantry/supplies/new',
        true,
      ),
      ((AppLocalizations l) => l.quickAddRecipeTitle, '/recipes/new', true),
      (
        (AppLocalizations l) => l.quickAddClothingTitle,
        '/wardrobe/items/new',
        true,
      ),
      (
        (AppLocalizations l) => l.quickAddSpoolTitle,
        '/3d-printing/create',
        true,
      ),
    ]) {
      testWidgets('entry opens $uri', (tester) async {
        final router = await _pump(tester);
        await _tapVisible(tester, find.text(title(l10n)));

        expect(find.text(l10n.quickAddTitle), findsNothing);
        expect(find.text('at $uri'), findsOneWidget);
        // Pushed entries return to where quick add was opened.
        expect(router.canPop(), pushes);
      });
    }

    // Wave 9: the expense entry opens the expense quick sheet (was a push
    // of /expenses/transactions/create, now its "More options").
    testWidgets('expense entry opens the expense quick sheet', (tester) async {
      await _pump(tester);
      await _tapVisible(tester, find.text(l10n.quickAddExpenseTitle));

      expect(find.text(l10n.quickAddTitle), findsNothing);
      expect(find.byType(ExpenseQuickSheet), findsOneWidget);
      expect(find.text(l10n.expenseSheetHowMuch), findsOneWidget);
    });

    testWidgets('scan button pushes /scan', (tester) async {
      final router = await _pump(tester);
      await _tapVisible(tester, find.text(l10n.quickAddScanInstead));

      expect(find.text(l10n.quickAddTitle), findsNothing);
      expect(find.text('at /scan'), findsOneWidget);
      expect(router.canPop(), isTrue);
    });

    testWidgets('meter reading: picking a meter opens the reading form', (
      tester,
    ) async {
      await _pump(tester);
      await _tapVisible(tester, find.text(l10n.quickAddMeterTitle));
      await tester.tap(find.text('Kitchen power'));
      await tester.pumpAndSettle();

      // A sheet context reused here was unmounted, so this form never
      // appeared.
      expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
      // S7's glass reading sheet (titled), not a plain bottom sheet.
      expect(find.text(l10n.utilitiesGlassReadingSheetTitle), findsOneWidget);
    });
  });

  group('layout', () {
    testWidgets('two equal columns on a phone', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pump(tester);

      final item = tester.getRect(find.text(l10n.quickAddItemTitle));
      final food = tester.getRect(find.text(l10n.quickAddFoodTitle));
      expect(item.top, food.top);
      expect(food.left, greaterThan(item.right));
    });

    testWidgets('one column at large text', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await _pump(tester, textScale: 2);

      final item = tester.getRect(find.text(l10n.quickAddItemTitle));
      final food = tester.getRect(find.text(l10n.quickAddFoodTitle));
      expect(food.top, greaterThan(item.bottom));
    });

    // Long German / Arabic copy at 2x on a 320dp phone must not overflow.
    for (final (locale, scale) in [
      (const Locale('de'), 1.0),
      (const Locale('de'), 2.0),
      (const Locale('ar'), 2.0),
    ]) {
      testWidgets('all entries fit a 320dp phone in $locale at $scale', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final local = await AppLocalizations.delegate.load(locale);
        await _pump(tester, locale: locale, textScale: scale);

        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text(local.quickAddScanInstead));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(local.quickAddSpoolTitle), findsOneWidget);
      });
    }

    testWidgets('desktop opens a centred dialog', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = await _pump(tester);

      expect(find.byType(Dialog), findsOneWidget);
      await _tapVisible(tester, find.text(l10n.quickAddItemTitle));
      expect(find.byType(Dialog), findsNothing);
      expect(find.text('at /items/new'), findsOneWidget);
      expect(router.canPop(), isTrue);
    });
  });
}
