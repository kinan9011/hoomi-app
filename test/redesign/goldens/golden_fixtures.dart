// Wave 12 (12.5): fakes for the golden screens that redesign_screens.dart
// does not cover (Shopping list, Calendar) or covers with `DateTime.now()`
// data (Money hub). Dates hang off [kGoldenNow]; data follows the
// prototype (`hoomi-core.jsx` HSHOP / HWALLETS / HTX) where it can.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shopping/data/shopping_analytics_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/shell_route_harness.dart' show HarnessAuthController;
import 'golden_helper.dart';

Override _auth() => authControllerProvider.overrideWith(
  (ref) => HarnessAuthController(read: ref.read),
);

Override _group() => activeGroupNotifierProvider.overrideWith(
  (_) => ActiveGroupNotifier()
    ..state = const GroupInfo(id: 'g', name: 'Becker home', currency: 'EUR'),
);

// ─── Shopping list ──────────────────────────────────────────────────────────

class _MockShoppingRepo extends Mock implements ShoppingRepository {}

const kGoldenListId = 'weekly';

ShoppingItemOut _shop(
  String id,
  String name,
  int quantity,
  String category, {
  bool checked = false,
  PantryUnit unit = PantryUnit.piece,
}) => ShoppingItemOut(
  id: id,
  name: name,
  quantity: quantity,
  unit: unit.toJson(),
  checked: checked,
  category: category,
);

Future<List<Override>> shoppingListOverrides() async {
  final items = [
    _shop('1', 'Bananas', 6, 'food'),
    _shop('2', 'Spinach', 1, 'food'),
    _shop('3', 'Apples', 1, 'food', checked: true),
    _shop('4', 'Milk', 2, 'food'),
    _shop('5', 'Butter', 1, 'food'),
    _shop('6', 'Bread', 1, 'food'),
    _shop('7', 'Coffee beans', 1, 'food'),
    _shop('8', 'Dish soap', 1, 'supplies', checked: true),
    _shop('9', 'Toilet paper', 12, 'supplies'),
  ];
  final repo = _MockShoppingRepo();
  when(
    () => repo.fetchList(kGoldenListId, cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => ShoppingListOut(
      id: kGoldenListId,
      name: 'Weekly groceries',
      status: ShoppingListStatus.active,
      itemCount: items.length,
      checkedCount: items.where((i) => i.checked).length,
      budget: 0,
      createdAt: kGoldenNow.subtract(const Duration(days: 3)),
      updatedAt: kGoldenNow,
    ),
  );
  when(
    () =>
        repo.fetchItems(kGoldenListId, cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => List.of(items));
  when(
    () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const <StoreOut>[]);
  return [
    shoppingRepositoryProvider.overrideWithValue(repo),
    shoppingSSEProvider(
      kGoldenListId,
    ).overrideWith((ref) => const Stream.empty()),
    appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
    usableModulesProvider.overrideWithValue(const {'shopping', 'food'}),
    seasonalProvider.overrideWith((ref, month) async => const SeasonalResult()),
    _auth(),
  ];
}

// ─── Calendar ───────────────────────────────────────────────────────────────

class _MockCalendarRepo extends Mock implements CalendarRepository {}

class _Calendar extends CalendarController {
  _Calendar(CalendarState initial)
    : super(repository: _MockCalendarRepo(), cancelToken: CancelToken()) {
    state = initial;
  }

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
  }) async {}
}

DateTime _day(int d) => DateTime.utc(kGoldenNow.year, kGoldenNow.month, d);

CalendarEvent _maintenance(String id, String name, String item, int day) =>
    CalendarEventMaintenance(
      MaintenanceEntrySummary(
        id: id,
        itemId: 'item-$id',
        name: name,
        scheduledDate: _day(day),
        itemName: item,
      ),
    );

CalendarEvent _subscription(String name, double amount, int day) =>
    CalendarEventSubscription(
      TrackedSubscriptionOut(
        id: 'sub-$name',
        name: name,
        category: 'media',
        amount: amount,
        currency: 'EUR',
        billingCycle: 'monthly',
        nextBilling: _day(day),
        startedAt: DateTime(2025),
      ),
    );

CalendarEvent _plan(String look, int day) => CalendarEventWardrobePlan(
  WardrobePlanEntry(id: 'p-$day', lookName: look, createdAt: DateTime(2026)),
  _day(day),
);

Future<List<Override>> calendarOverrides() async {
  final events = <DateTime, List<CalendarEvent>>{
    _day(5): [_subscription('Netflix', 13.99, 5)],
    _day(12): [_maintenance('m1', 'Descale', 'Espresso machine', 12)],
    _day(19): [
      _maintenance('m2', 'Replace filter', 'Cooker hood', 19),
      _subscription('Spotify Family', 17.99, 19),
      _plan('Office look', 19),
    ],
    _day(22): [_plan('Weekend walk', 22)],
    _day(28): [_maintenance('m3', 'Check tyre pressure', 'Family car', 28)],
  };
  return [
    calendarControllerProvider.overrideWith(
      (ref) => _Calendar(
        CalendarState(
          status: CalendarLoadStatus.loaded,
          eventsByDay: events,
          loadedMonths: {DateTime.utc(kGoldenNow.year, kGoldenNow.month)},
        ),
      ),
    ),
    usableModulesProvider.overrideWithValue(const {
      'maintenance',
      'subscriptionTracker',
      'wardrobe',
    }),
    _auth(),
  ];
}

// ─── Money hub ──────────────────────────────────────────────────────────────

class _MockExpensesRepo extends Mock implements ExpensesRepository {}

String _ms(Duration ago) =>
    kGoldenNow.subtract(ago).millisecondsSinceEpoch.toString();

Future<List<Override>> moneyHubGoldenOverrides() async {
  final repo = _MockExpensesRepo();
  const wallets = [
    AccountOut(id: 'joint', name: 'Joint account', currency: 'EUR'),
    AccountOut(id: 'cash', name: 'Cash', currency: 'EUR', category: 'cash'),
    AccountOut(id: 'card', name: 'Credit card', currency: 'EUR'),
  ];
  const balances = {'joint': '234050', 'cash': '12000', 'card': '-31020'};
  when(
    () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => wallets);
  when(
    () =>
        repo.fetchAccountBalance(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final id = inv.positionalArguments.first as String;
    return AccountBalanceOut(accountId: id, balance: balances[id]!);
  });
  when(
    () => repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final q = inv.positionalArguments.first as TransactionQuery;
    if (q.startTime != null) {
      return const TransactionListOut(
        totalCount: 23,
        totals: [TransactionCurrencyTotal(currency: 'EUR', expense: '128400')],
      );
    }
    return TransactionListOut(
      transactions: [
        TransactionOut(
          id: 't1',
          type: TransactionType.expense,
          accountId: 'joint',
          categoryId: 'groceries',
          amount: '6420',
          merchant: 'Supermarket',
          transactionTime: _ms(const Duration(hours: 1)),
        ),
        TransactionOut(
          id: 't2',
          type: TransactionType.expense,
          accountId: 'joint',
          categoryId: 'home',
          amount: '8200',
          merchant: 'Electricity bill',
          transactionTime: _ms(const Duration(days: 1)),
        ),
        TransactionOut(
          id: 't3',
          type: TransactionType.income,
          accountId: 'joint',
          categoryId: 'income',
          amount: '320000',
          merchant: 'Salary',
          transactionTime: _ms(const Duration(days: 4)),
        ),
      ],
      totalCount: 3,
    );
  });
  when(
    () => repo.fetchBudgets(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const []);
  when(
    () =>
        repo.fetchBudgetProgress(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => throw StateError('no progress'));
  when(
    () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => const [
      CategoryOut(
        id: 'groceries',
        name: 'Groceries',
        categoryType: 'expense',
        icon: 'shopping_basket',
      ),
      CategoryOut(
        id: 'home',
        name: 'Home & utilities',
        categoryType: 'expense',
        icon: 'bolt',
      ),
      CategoryOut(
        id: 'income',
        name: 'Income',
        categoryType: 'income',
        icon: 'payments',
      ),
    ],
  );
  return [
    expensesRepositoryProvider.overrideWithValue(repo),
    _group(),
    _auth(),
  ];
}
