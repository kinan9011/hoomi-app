import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_contract_list_screen.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_dashboard_screen.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_device_list_screen.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_meter_detail_screen.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_reading_history_screen.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_reading_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../../helpers/glass_scroll.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

MeterOut _meter(
  String id,
  String name,
  MeterType type, {
  String unit = 'kWh',
}) => MeterOut(id: id, groupId: 'g1', name: name, type: type, unit: unit);

final _power = _meter('m1', 'Power', MeterType.electricity);
final _water = _meter('m2', 'Water', MeterType.water, unit: 'm³');

MeterReadingOut _reading(String id, double value, DateTime at) =>
    MeterReadingOut(
      id: id,
      groupId: 'g1',
      meterId: 'm1',
      value: value,
      readingType: ReadingType.cumulative,
      readingAt: at,
      source: ReadingSource.manual,
    );

class _FakeRepo extends UtilitiesRepository {
  _FakeRepo({
    List<MeterOut>? meters,
    this.readings = const [],
    this.contracts = const [],
    this.payments = const [],
  }) : meters = meters ?? [_power, _water],
       super(Dio());

  final List<MeterOut> meters;
  final List<MeterReadingOut> readings;
  final List<MeterContractOut> contracts;
  final List<MeterPaymentOut> payments;
  final created = <(String, MeterReadingCreate)>[];

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async =>
      meters;

  @override
  Future<MeterOut> fetchMeter(String id, {CancelToken? cancelToken}) async =>
      meters.firstWhere((m) => m.id == id);

  @override
  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    final monthly = query?.compare == 'prior_period';
    return MeterStatsOut(
      meterId: meterId,
      currency: 'EUR',
      periodStart: DateTime.utc(2026, 10, 1),
      periodEnd: DateTime.utc(2026, 10, 20),
      consumed: 77,
      costToDate: const CostResult(total: 42),
      balance: 5,
      timeSeries: monthly
          ? [
              for (var m = 5; m <= 10; m++)
                TimeSeriesBucket(
                  at: DateTime.utc(2026, m, 15),
                  consumption: m * 10.0,
                ),
            ]
          : const [],
      comparison: monthly
          ? MeterStatsOut(
              meterId: meterId,
              periodStart: DateTime.utc(2026, 9, 1),
              periodEnd: DateTime.utc(2026, 9, 20),
              consumed: 100,
            )
          : null,
    );
  }

  @override
  Future<ReadingsPage> fetchReadings(
    String meterId, {
    int page = 1,
    int limit = 25,
    CancelToken? cancelToken,
  }) async => ReadingsPage(
    page: 1,
    pageSize: limit,
    total: readings.length,
    items: readings,
  );

  @override
  Future<List<MeterContractOut>> fetchContracts(
    String meterId, {
    CancelToken? cancelToken,
  }) async => contracts;

  @override
  Future<List<MeterDeviceOut>> fetchDevices(
    String meterId, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<List<MeterPaymentOut>> fetchPayments(
    String contractId, {
    CancelToken? cancelToken,
  }) async => payments;

  @override
  Future<List<PrepaymentAdjustmentOut>> fetchPrepayments(
    String contractId, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<MeterReadingOut> createReading(
    String meterId,
    MeterReadingCreate request, {
    CancelToken? cancelToken,
  }) async {
    created.add((meterId, request));
    return _reading('new', request.value, request.readingAt);
  }
}

final _contract = MeterContractOut(
  id: 'c1',
  groupId: 'g1',
  meterId: 'm1',
  billingModel: BillingModel.perUnit,
  provider: 'City Energy',
  currency: 'EUR',
  periodKind: PeriodKind.monthly,
  periodStart: DateTime.utc(2026, 10, 1),
  validFrom: DateTime.utc(2025, 1, 1),
  validUntil: DateTime.utc(2027, 3, 31),
  autoRenew: false,
  unitRate: 0.32,
  basePrice: 12,
);

Widget _app(
  _FakeRepo repo, {
  String location = '/utilities',
  Locale locale = const Locale('en'),
  double textScale = 1,
}) {
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/utilities',
        builder: (_, _) => const UtilitiesDashboardScreen(),
        routes: [
          GoRoute(
            path: 'meters/create',
            builder: (_, _) => const Text('at create'),
          ),
          GoRoute(
            path: 'meters/:id',
            builder: (_, s) =>
                UtilitiesMeterDetailScreen(meterId: s.pathParameters['id']!),
            routes: [
              for (final sub in [
                'stats',
                'contracts',
                'devices',
                'readings',
                'contracts/create',
              ])
                GoRoute(
                  path: sub,
                  builder: (_, s) => Text('at $sub ${s.pathParameters['id']}'),
                ),
            ],
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  return ProviderScope(
    overrides: [
      utilitiesRepositoryProvider.overrideWithValue(repo),
      serverPreferencesStoreProvider.overrideWith(
        (ref) => InMemoryServerStore(),
      ),
      usableModulesProvider.overrideWithValue({
        HoomiModule.utilities.id,
        HoomiModule.expenses.id,
      }),
    ],
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
    ),
  );
}

Future<void> _pump(WidgetTester tester, Widget app, {Size? size}) async {
  if (size != null) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }
  await tester.pumpWidget(app);
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureCentered(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  group('keep-list: dashboard', () {
    testWidgets('search field, filter, sort and add meter stay', (
      tester,
    ) async {
      await _pump(tester, _app(_FakeRepo()));
      expect(find.text(_l10n.utilitiesSearchHint), findsOneWidget);
      expect(find.byTooltip(_l10n.utilitiesFilterTooltip), findsOneWidget);
      expect(find.byTooltip(_l10n.utilitiesSortBy), findsOneWidget);
      expect(find.byTooltip(_l10n.utilitiesAddMeterTooltip), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'wat');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      expect(find.text('Power'), findsNothing);
      expect(find.text('Water'), findsOneWidget);
    });

    testWidgets('type filter sheet filters the meters', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.tap(find.byTooltip(_l10n.utilitiesFilterTooltip));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.utilitiesFilterByType), findsOneWidget);
      await tester.tap(find.widgetWithText(HChip, _l10n.utilitiesTypeWater));
      await tester.pumpAndSettle();
      Navigator.of(
        tester.element(find.text(_l10n.utilitiesFilterByType)),
      ).pop();
      await tester.pumpAndSettle();
      expect(find.text('Power'), findsNothing);
      expect(find.text('Water'), findsOneWidget);
    });

    testWidgets('sort sheet opens', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.tap(find.byTooltip(_l10n.utilitiesSortBy));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.utilitiesSortAscending), findsOneWidget);
    });

    testWidgets('list / grid / table switch and the Columns chip', (
      tester,
    ) async {
      await _pump(tester, _app(_FakeRepo()));
      expect(find.bySemanticsLabel(_l10n.utilitiesViewList), findsOneWidget);
      expect(find.bySemanticsLabel(_l10n.utilitiesViewGrid), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(_l10n.utilitiesViewTable));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.columns), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(_l10n.utilitiesViewList));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.columns), findsNothing);
      expect(find.byIcon(Icons.chevron_right), findsNWidgets(2));
    });

    testWidgets('add meter opens the create route', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.tap(find.byTooltip(_l10n.utilitiesAddMeterTooltip));
      await tester.pumpAndSettle();
      expect(find.text('at create'), findsOneWidget);
    });

    testWidgets('tapping a card opens meter detail', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.tap(find.text('Water'));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.utilitiesGlassUsedThisPeriod), findsOneWidget);
    });

    testWidgets('stats / contracts / devices ask for the meter first', (
      tester,
    ) async {
      await _pump(tester, _app(_FakeRepo()));
      for (final (label, sub) in [
        (_l10n.utilitiesStatsSectionTitle, 'stats'),
        (_l10n.utilitiesContractsTitle, 'contracts'),
        (_l10n.utilitiesDevicesTitle, 'devices'),
      ]) {
        await tester.tap(find.byTooltip(label));
        await tester.pumpAndSettle();
        expect(find.text(_l10n.utilitiesMeterPickerTitle), findsOneWidget);
        await tester.tap(find.text('Water').last);
        await tester.pumpAndSettle();
        expect(find.text('at $sub m2'), findsOneWidget);
        GoRouter.of(tester.element(find.text('at $sub m2'))).pop();
        await tester.pumpAndSettle();
      }
    });

    testWidgets('empty state offers Add Meter', (tester) async {
      await _pump(tester, _app(_FakeRepo(meters: [])));
      await tester.tap(find.widgetWithText(HButton, _l10n.utilitiesEmptyCta));
      await tester.pumpAndSettle();
      expect(find.text('at create'), findsOneWidget);
    });

    testWidgets('no matches offers Clear filters', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.enterText(find.byType(TextField).first, 'zzz');
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_l10n.utilitiesClearFilters));
      await tester.pumpAndSettle();
      expect(find.text('Power'), findsOneWidget);
    });

    testWidgets('pull to refresh stays', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });
  });

  group('dashboard cards', () {
    testWidgets('meter card shows change vs previous month', (tester) async {
      await _pump(tester, _app(_FakeRepo()));
      // 77 vs 100 kWh in the same part of September → 23 % less.
      expect(
        find.textContaining('23% less than September', findRichText: true),
        findsNWidgets(2),
      );
      expect(
        find.textContaining('About €42.00 so far', findRichText: true),
        findsNWidgets(2),
      );
      expect(find.text('77.0 kWh'), findsOneWidget);
      expect(find.byType(MiniBars), findsNWidgets(2));
    });

    testWidgets('+ Reading opens the reading sheet for that meter', (
      tester,
    ) async {
      await _pump(tester, _app(_FakeRepo()));
      await tester.tap(
        find.byTooltip(_l10n.utilitiesGlassAddReadingFor('Water')),
      );
      await tester.pumpAndSettle();
      expect(find.text(_l10n.utilitiesGlassReadingSheetTitle), findsOneWidget);
      expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
    });

    testWidgets('fits 320 px at 2x text in de and ar', (tester) async {
      for (final locale in const [Locale('de'), Locale('ar')]) {
        await _pump(
          tester,
          _app(_FakeRepo(), locale: locale, textScale: 2),
          size: const Size(320, 640),
        );
        expect(tester.takeException(), isNull);
        await tester.drag(find.byType(ListView).first, const Offset(0, -600));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  });

  group('reading sheet', () {
    Future<void> openSheet(WidgetTester tester, _FakeRepo repo) async {
      await _pump(tester, _app(repo));
      await tester.tap(
        find.byTooltip(_l10n.utilitiesGlassAddReadingFor('Power')),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('reading sheet OCR button hidden when OCR unavailable', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      try {
        await openSheet(tester, _FakeRepo());
        expect(find.text(_l10n.utilitiesGlassTakePhoto), findsNothing);
        expect(find.text(_l10n.utilitiesGlassOrType), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('OCR button shows where ML Kit runs (Android)', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        await openSheet(tester, _FakeRepo());
        expect(
          find.widgetWithText(HButton, _l10n.utilitiesGlassTakePhoto),
          findsOneWidget,
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('saving reading calls repository', (tester) async {
      final repo = _FakeRepo();
      await openSheet(tester, repo);
      // Switch meter in the sheet, pick Delta and a source, add a note.
      await tester.tap(
        find.descendant(
          of: find.byType(UtilitiesReadingFormSheet),
          matching: find.text('Water'),
        ),
      );
      await tester.tap(find.text(_l10n.utilitiesReadingModeDelta));
      await tester.pump();
      final fields = find.descendant(
        of: find.byType(UtilitiesReadingFormSheet),
        matching: find.byType(TextField),
      );
      await tester.enterText(fields.first, '48213');
      await _tapVisible(tester, find.text(_l10n.utilitiesReadingSourceApi));
      await tester.enterText(fields.last, ' new meter ');
      await _tapVisible(
        tester,
        find.widgetWithText(HButton, _l10n.utilitiesReadingSave),
      );

      final (meterId, body) = repo.created.single;
      expect(meterId, 'm2');
      expect(body.meterId, 'm2');
      expect(body.value, 48213);
      expect(body.readingType, ReadingType.delta);
      expect(body.source, ReadingSource.api);
      expect(body.note, 'new meter');
      expect(find.byType(UtilitiesReadingFormSheet), findsNothing);
      expect(find.text(_l10n.utilitiesGlassReadingSaved), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('empty value shows the required error and does not save', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await openSheet(tester, repo);
      await _tapVisible(
        tester,
        find.widgetWithText(HButton, _l10n.utilitiesReadingSave),
      );
      expect(find.text(_l10n.utilitiesReadingValueRequired), findsOneWidget);
      expect(repo.created, isEmpty);
    });

    testWidgets('keep-list: mode, date & time, source and notes stay', (
      tester,
    ) async {
      await openSheet(tester, _FakeRepo());
      expect(find.text(_l10n.utilitiesReadingModeCumulative), findsOneWidget);
      expect(find.text(_l10n.utilitiesReadingModeDelta), findsOneWidget);
      expect(
        find.bySemanticsLabel(_l10n.utilitiesReadingTimestamp),
        findsOneWidget,
      );
      expect(
        find.text(_l10n.utilitiesReadingSourceHomeAssistant),
        findsOneWidget,
      );
      expect(find.text(_l10n.utilitiesReadingNotes), findsOneWidget);
    });
  });

  group('meter detail', () {
    final older = _reading('r1', 47902, DateTime(2026, 10, 1, 9));
    final newest = _reading('r3', 48213, DateTime(2026, 10, 19, 9));
    final middle = _reading('r2', 48104, DateTime(2026, 10, 12, 9));

    _FakeRepo detailRepo() => _FakeRepo(
      readings: [older, newest, middle],
      contracts: [_contract],
      payments: [
        MeterPaymentOut(
          id: 'p1',
          groupId: 'g1',
          contractId: 'c1',
          amount: 50,
          paidAt: DateTime(2026, 10, 2),
        ),
      ],
    );

    testWidgets('meter detail lists readings newest first', (tester) async {
      await _pump(
        tester,
        _app(detailRepo(), location: '/utilities/meters/m1'),
        size: const Size(1200, 4000),
      );
      final yNew = tester.getTopLeft(find.text('48213.0 kWh')).dy;
      final yMid = tester.getTopLeft(find.text('48104.0 kWh')).dy;
      final yOld = tester.getTopLeft(find.text('47902.0 kWh')).dy;
      expect(yNew, lessThan(yMid));
      expect(yMid, lessThan(yOld));
    });

    testWidgets('hero, recent months and your contract', (tester) async {
      await _pump(
        tester,
        _app(detailRepo(), location: '/utilities/meters/m1'),
        size: const Size(1200, 4000),
      );
      expect(find.text(_l10n.utilitiesGlassUsedThisPeriod), findsOneWidget);
      expect(find.text('77.0 kWh'), findsOneWidget);
      expect(find.text('About €42.00 so far'), findsOneWidget);
      expect(find.text('23% less than September'), findsOneWidget);
      expect(find.text(_l10n.utilitiesGlassRecentMonths), findsOneWidget);
      expect(find.byType(MiniBars), findsOneWidget);
      expect(find.text(_l10n.utilitiesGlassYourContract), findsOneWidget);
      expect(find.text('City Energy'), findsWidgets);
      expect(find.text('€0.32 per kWh'), findsOneWidget);
      expect(find.text('€12.00'), findsOneWidget);
    });

    testWidgets('keep-list: every section and action stays', (tester) async {
      await _pump(
        tester,
        _app(detailRepo(), location: '/utilities/meters/m1'),
        size: const Size(1200, 4000),
      );
      final bar = find.byType(GlassTopBar);
      expect(
        find.descendant(
          of: bar,
          matching: find.byTooltip(_l10n.utilitiesEditMeterLabel),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: bar,
          matching: find.byTooltip(_l10n.utilitiesMeterHeaderDelete),
        ),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(HButton, _l10n.utilitiesAddReadingTitle),
        findsOneWidget,
      );
      expect(find.text(_l10n.utilitiesDownloadCsvAction), findsOneWidget);
      expect(find.text(_l10n.utilitiesImportCsvAction), findsOneWidget);
      expect(
        find.byTooltip(_l10n.utilitiesReadingRowEditTooltip),
        findsNWidgets(3),
      );
      expect(
        find.byTooltip(_l10n.utilitiesReadingRowDeleteTooltip),
        findsNWidgets(3),
      );
      expect(find.text(_l10n.utilitiesStatsSectionTitle), findsWidgets);
      expect(find.text(_l10n.utilitiesUsageSectionTitle), findsOneWidget);
      expect(find.text(_l10n.utilitiesDevicesSectionTitle), findsOneWidget);
      expect(find.text(_l10n.utilitiesContractsSectionTitle), findsOneWidget);
      expect(find.text(_l10n.utilitiesContractsManageCta), findsWidgets);
      expect(find.text(_l10n.utilitiesPrepaymentSectionTitle), findsOneWidget);
      expect(find.text(_l10n.utilitiesPaymentSectionTitle), findsOneWidget);
      expect(
        find.byTooltip(_l10n.utilitiesPaymentLogExpenseTooltip),
        findsOneWidget,
      );
      expect(find.text(_l10n.utilitiesInlineAddAction), findsNWidgets(2));

      // The recent-months link opens stats.
      await _tapVisible(
        tester,
        find
            .descendant(
              of: find.byType(SecTitle),
              matching: find.text(_l10n.utilitiesStatsSectionTitle),
            )
            .first,
      );
      expect(find.text('at stats m1'), findsOneWidget);
    });

    testWidgets('keep-list: Add reading opens the reading sheet', (
      tester,
    ) async {
      await _pump(tester, _app(detailRepo(), location: '/utilities/meters/m1'));
      await _tapVisible(
        tester,
        find.widgetWithText(HButton, _l10n.utilitiesAddReadingTitle),
      );
      expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
    });

    testWidgets('keep-list: no contract shows Add Contract', (tester) async {
      await _pump(
        tester,
        _app(_FakeRepo(), location: '/utilities/meters/m1'),
        size: const Size(1200, 4000),
      );
      expect(find.text(_l10n.utilitiesAddContractCta), findsOneWidget);
      expect(find.text(_l10n.utilitiesGlassYourContract), findsNothing);
    });

    testWidgets('fits 320 px at 2x text in ar', (tester) async {
      await _pump(
        tester,
        _app(
          detailRepo(),
          location: '/utilities/meters/m1',
          locale: const Locale('ar'),
          textScale: 2,
        ),
        size: const Size(320, 640),
      );
      expect(tester.takeException(), isNull);
      for (var i = 0; i < 8; i++) {
        await tester.drag(find.byType(ListView).first, const Offset(0, -500));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  });

  group('keep-list: sub screens', () {
    Widget host(_FakeRepo repo, Widget screen) => ProviderScope(
      overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    );

    testWidgets('readings: Add reading and Export CSV', (tester) async {
      final repo = _FakeRepo(readings: [_reading('r1', 10, DateTime(2026))]);
      await _pump(
        tester,
        host(repo, const UtilitiesReadingHistoryScreen(meterId: 'm1')),
      );
      expect(find.text(_l10n.utilitiesAddReadingTooltip), findsOneWidget);
      await tester.tap(find.byIcon(Icons.more_horiz_rounded));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.utilitiesCsvExportAction), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_l10n.utilitiesAddReadingTooltip));
      await tester.pumpAndSettle();
      expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
    });

    testWidgets('devices: Add device', (tester) async {
      await _pump(
        tester,
        host(_FakeRepo(), const UtilitiesDeviceListScreen(meterId: 'm1')),
      );
      expect(find.text(_l10n.utilitiesAddDeviceTooltip), findsWidgets);
    });

    testWidgets('contracts: Add Contract and the contract card', (
      tester,
    ) async {
      await _pump(
        tester,
        host(
          _FakeRepo(contracts: [_contract]),
          const UtilitiesContractListScreen(meterId: 'm1'),
        ),
      );
      expect(find.text(_l10n.utilitiesAddContractCta), findsOneWidget);
      expect(find.text('City Energy'), findsOneWidget);
      expect(find.text(_l10n.utilitiesContractSearchHint), findsOneWidget);
    });
  });
}
