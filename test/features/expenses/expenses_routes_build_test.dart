// Wave 09 Task 9.2 — every `expenses*` route factory builds without throwing.
//
// Table test over `screenFactories`: each route id starting with `expenses`
// is pumped through GoRouter at its manifest path (fake path params + the
// query params its factory reads) with a populated fake repository. Reads the
// fake doesn't cover hit a Dio that answers 503, so those screens land in
// their error state — which must not throw either.

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/still_background.dart';

// ─── Fixtures ────────────────────────────────────────────────────────────────

const _account = AccountOut(
  id: 'acc1',
  name: 'Checking',
  currency: 'EUR',
  accountType: 'cash',
  balance: '125000',
);

const _category = CategoryOut(
  id: 'cat1',
  name: 'Food',
  categoryType: 'expense',
);

const _tag = TagOut(id: 'tag1', name: 'Family', tagGroupId: 'grp1');

const _tx = TransactionOut(
  id: 'tx1',
  type: TransactionType.expense,
  accountId: 'acc1',
  categoryId: 'cat1',
  amount: '4280',
  merchant: 'Corner market',
  comment: 'Birthday cake',
  transactionTime: '1790812800000',
  tags: [_tag],
);

const _budget = BudgetOut(
  id: 'b1',
  groupId: 'g',
  name: 'Groceries',
  categoryId: 'cat1',
  amount: 250,
  currency: 'EUR',
  periodStart: '2026-10-01T00:00:00Z',
  periodEnd: '2026-11-01T00:00:00Z',
  repeatCycle: RepeatCycle.monthly,
  rollover: false,
);

const _template = TemplateOut(
  id: 'tpl1',
  groupId: 'g',
  name: 'Rent',
  accountId: 'acc1',
  categoryId: 'cat1',
  amount: '90000',
  scheduleType: ScheduleType.monthly,
  scheduleInterval: 1,
  scheduleNextTime: '1790812800000',
);

const _explorer = ExplorerOut(
  id: 'e1',
  name: 'Q1 Food',
  settingsJson: '{"chartType":"category"}',
  displayOrder: 0,
);

/// One of each primary entity; everything else falls through to the 503 Dio.
class _Repo extends ExpensesRepository {
  _Repo(super.dio);

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      const [_account];

  @override
  Future<AccountOut> fetchAccount(
    String id, {
    CancelToken? cancelToken,
  }) async => _account;

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async => AccountBalanceOut(accountId: id, balance: '125000');

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [_category];

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async => const TransactionListOut(transactions: [_tx]);

  @override
  Future<TransactionOut> fetchTransaction(
    String id, {
    CancelToken? cancelToken,
  }) async => _tx;

  @override
  Future<CalendarOut> fetchTransactionCalendar({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async => const CalendarOut();

  @override
  Future<List<TransactionMapPoint>> fetchTransactionsMap({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<TagOut>> getTransactionTags(
    String id, {
    CancelToken? cancelToken,
  }) async => const [_tag];

  @override
  Future<List<PictureOut>> fetchPictures(
    String txId, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<TagGroupOut>> fetchTagGroups({CancelToken? cancelToken}) async =>
      const [TagGroupOut(id: 'grp1', name: 'People')];

  @override
  Future<List<TagOut>> fetchTags({
    String? tagGroupId,
    CancelToken? cancelToken,
  }) async => const [_tag];

  @override
  Future<List<TemplateOut>> fetchTemplates({
    String? templateType,
    CancelToken? cancelToken,
  }) async => const [_template];

  @override
  Future<List<TemplateOut>> matchTemplates({
    required String keyword,
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<TemplateOut> fetchTemplate(
    String id, {
    CancelToken? cancelToken,
  }) async => _template;

  @override
  Future<List<BudgetOut>> fetchBudgets({CancelToken? cancelToken}) async =>
      const [_budget];

  @override
  Future<BudgetOut> fetchBudget(String id, {CancelToken? cancelToken}) async =>
      _budget;

  @override
  Future<BudgetProgressOut> fetchBudgetProgress(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final now = DateTime.now().toUtc();
    return BudgetProgressOut(
      spent: '10000',
      limit: '25000',
      percent: 40,
      remaining: '15000',
      currency: 'EUR',
      periodStart:
          '${DateTime.utc(now.year, now.month).millisecondsSinceEpoch}',
      periodEnd:
          '${DateTime.utc(now.year, now.month + 1).millisecondsSinceEpoch}',
    );
  }

  @override
  Future<List<ExchangeRateOut>> fetchExchangeRates({
    CancelToken? cancelToken,
  }) async => const [
    ExchangeRateOut(
      fromCurrency: 'EUR',
      toCurrency: 'USD',
      rate: '108000000',
      sourceName: 'ECB',
      fetchedAtMs: 1700000000000,
      isCustom: false,
    ),
  ];

  @override
  Future<List<ExplorerOut>> fetchExplorers({CancelToken? cancelToken}) async =>
      const [_explorer];

  @override
  Future<ExplorerOut> fetchExplorer(
    String id, {
    CancelToken? cancelToken,
  }) async => _explorer;

  @override
  Future<FormatPreferences> fetchFormatPreferences({
    CancelToken? cancelToken,
  }) async => const FormatPreferences(
    dateFormat: 'YYYY-MM-DD',
    timeFormat: TimeFormat.h24,
    numberFormat: '1,234.56',
    firstDayOfWeek: FirstDayOfWeek.monday,
    calendarSystem: CalendarSystem.gregorian,
    decimalPrecision: 2,
    negativeFormat: NegativeFormat.minus,
    fiscalYearStart: 0,
  );

  @override
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async => const [
    AmountsQueryRow(
      dimensionId: 'cat1',
      dimensionName: 'Food',
      totalIncome: '0',
      totalExpense: '4280',
      net: '-4280',
      transactionCount: 1,
    ),
  ];

  @override
  Future<List<CategoryStatRow>> fetchStatsCategories(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    CategoryStatRow(
      categoryId: 'cat1',
      categoryName: 'Food',
      color: '#F44336',
      amount: '4280',
      currency: 'EUR',
    ),
  ];

  @override
  Future<List<MonthlyTrendRow>> fetchStatsMonthly(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    MonthlyTrendRow(month: '2026-10', income: '50000', expense: '4280'),
  ];

  @override
  Future<List<MerchantClusterOut>> fetchClusters({
    String? status,
    CancelToken? cancelToken,
  }) async => const [
    MerchantClusterOut(
      id: 'cl1',
      canonicalName: 'Corner market',
      memberCount: 2,
      transactionCount: 3,
      sampleMerchants: ['CORNER MKT'],
    ),
  ];

  @override
  Future<List<NormalizationRuleOut>> fetchNormalizationRules({
    bool? active,
    CancelToken? cancelToken,
  }) async => const [
    NormalizationRuleOut(
      id: 'r1',
      pattern: ['CORNER*'],
      replacement: 'Corner market',
    ),
  ];

  @override
  Future<List<EnvelopeOutV2>> fetchEnvelopes({
    String? status,
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<ImportBatchOut>> fetchImportBatches({
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<ImportRuleOut>> fetchImportRules({
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) async => const [];
}

/// Every request the fake repository doesn't answer gets a 503.
class _OfflineAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{"detail":"offline"}',
    503,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _Settings extends Mock implements SettingsRepository {}

class _Currencies extends CurrenciesController {
  _Currencies(SharedPreferences prefs)
    : super(repository: _Settings(), prefs: prefs) {
    state = const [CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€')];
  }
}

// ─── Route parameters ───────────────────────────────────────────────────────

/// Fixed fake value for each path parameter a factory reads.
String _param(String routeId, String name) => switch (name) {
  'id' when routeId.contains('Category') => 'cat1',
  'id' => 'acc1',
  'txId' => 'tx1',
  'budgetId' => 'b1',
  'groupId' => 'grp1',
  'templateId' => 'tpl1',
  'explorerId' => 'e1',
  _ => throw StateError('no fake value for :$name in $routeId'),
};

/// Query parameters the factories read (`s.uri.queryParameters`).
const _query = <String, Map<String, String>>{
  'expensesTransactionCreate': {'accountId': 'acc1', 'categoryId': 'cat1'},
  'expensesTransactionEdit': {'accountId': 'acc1'},
  'expensesSettings': {'tab': 'tags'},
  'expensesMap': {'accountId': 'acc1'},
  'expensesTransactionMapPicker': {'lat': '52.52', 'lng': '13.405'},
};

String _location(String routeId, String path) {
  final concrete = path.replaceAllMapped(
    RegExp(r':(\w+)'),
    (m) => _param(routeId, m[1]!),
  );
  final query = _query[routeId];
  return query == null
      ? concrete
      : Uri(path: concrete, queryParameters: query).toString();
}

// ─── Harness ────────────────────────────────────────────────────────────────

/// Pumps [routeId]'s factory at its manifest path; returns the widget type
/// the factory built (null if the route never matched).
Future<Type?> _pumpRoute(WidgetTester tester, String routeId) async {
  Type? built;
  tester.view.physicalSize = const Size(390, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final dio = Dio()..httpClientAdapter = _OfflineAdapter();
  final spec = routeManifest.where((r) => r.id == routeId).firstOrNull;
  final path = spec?.path ?? '/$routeId';
  final router = GoRouter(
    initialLocation: _location(routeId, path),
    routes: [
      GoRoute(
        path: path,
        builder: (c, s) {
          final screen = screenFactories[routeId]!(c, s);
          built = screen.runtimeType;
          return screen;
        },
      ),
      GoRoute(
        path: '/:rest(.*)',
        builder: (_, s) => Scaffold(body: Text('at ${s.uri}')),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dioProvider.overrideWithValue(dio),
        expensesRepositoryProvider.overrideWithValue(_Repo(dio)),
        sharedPreferencesProvider.overrideWithValue(prefs),
        currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
        currenciesControllerProvider.overrideWith((_) => _Currencies(prefs)),
        activeGroupNotifierProvider.overrideWith(
          (_) => ActiveGroupNotifier()
            ..state = const GroupInfo(id: 'g', name: 'Home', currency: 'EUR'),
        ),
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  // A few frames, not pumpAndSettle: loaders and charts may animate forever.
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  return built;
}

void main() {
  setUp(stillGlassBackground);

  final routeIds = screenFactories.keys
      .where((k) => k.startsWith('expenses'))
      .toList();

  test('expenses route table is not empty', () {
    expect(routeIds, isNotEmpty);
  });

  group('all expenses routes build without exceptions', () {
    for (final id in routeIds) {
      testWidgets('all expenses routes build without exceptions: $id', (
        tester,
      ) async {
        final built = await _pumpRoute(tester, id);
        expect(tester.takeException(), isNull);
        expect(built, isNotNull, reason: 'route $id did not match its path');
        expect(find.byType(built!), findsOneWidget);
      });
    }
  });
}
