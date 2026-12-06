// Wave 09 S5 — glass restyle of the expenses tool screens (statistics,
// exchange rates, format, clusters, MCP, explorers, import, export).
//
// Keep-list (DESIGN_HANDOFF.md:984-1217): one expectation per user action the
// screens offered before the restyle, plus the chart palette rule.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorers_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/import_job_status_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_clusters_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_exchange_rates_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorer_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorer_results_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorers_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_format_preferences_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_import_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_mcp_info_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_monthly_bar.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_statistics_screen.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/export_dialog.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/import_progress_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart' show XFile;

class _Repo extends ExpensesRepository {
  _Repo() : super(Dio());

  final clusterFilters = <String?>[];
  final ruleFilters = <bool?>[];
  var refreshCalls = 0;
  var rejectCalls = 0;
  var saveCalls = 0;
  var failSaves = 0;
  var previewCalls = 0;
  var enqueueCalls = 0;
  var rateCount = 1;
  var explorerCount = 1;
  String jobStatus = 'completed';

  static const _explorer = ExplorerOut(
    id: 'e1',
    name: 'Q1 Food',
    settingsJson: '{"chartType":"category"}',
    displayOrder: 0,
  );

  @override
  Future<List<CategoryStatRow>> fetchStatsCategories(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    CategoryStatRow(
      categoryId: 'c1',
      categoryName: 'Food',
      color: '#F44336',
      amount: '5000',
      currency: 'EUR',
    ),
  ];

  @override
  Future<List<MonthlyTrendRow>> fetchStatsMonthly(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    MonthlyTrendRow(month: '2026-01', income: '50000', expense: '30000'),
  ];

  @override
  Future<List<AssetTrendPoint>> fetchStatsAssetTrends(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    AssetTrendPoint(date: '2026-05-17', accountId: 'a1', balance: '1500'),
  ];

  @override
  Future<List<SankeyFlowRow>> fetchStatsSankey(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [
    SankeyFlowRow(source: 'Salary', target: 'Rent', value: '500'),
  ];

  @override
  Future<List<HeatmapDayRow>> fetchStatsHeatmap(
    StatsQuery query, {
    CancelToken? cancelToken,
  }) async => const [HeatmapDayRow(date: '2026-05-17', count: 3, amount: '50')];

  @override
  Future<List<AmountsQueryRow>> fetchStatsAmounts(
    StatsQuery query, {
    AmountsGroupBy groupBy = AmountsGroupBy.category,
    CancelToken? cancelToken,
  }) async => const [
    AmountsQueryRow(
      dimensionId: 'd1',
      dimensionName: 'Groceries',
      totalIncome: '100',
      totalExpense: '200',
      net: '-100',
      transactionCount: 5,
    ),
  ];

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      const [AccountOut(id: 'a1', name: 'Checking', currency: 'eur')];

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [CategoryOut(id: 'c1', name: 'Food')];

  @override
  Future<List<ExchangeRateOut>> fetchExchangeRates({
    CancelToken? cancelToken,
  }) async => [
    for (var i = 0; i < rateCount; i++)
      ExchangeRateOut(
        fromCurrency: i == 0 ? 'EUR' : 'C${i.toString().padLeft(2, '0')}',
        toCurrency: 'USD',
        rate: '108000000',
        sourceName: 'ECB',
        fetchedAtMs: 1700000000000,
        isCustom: false,
      ),
  ];

  @override
  Future<List<RateHistoryOut>> fetchExchangeRateHistory(
    ExchangeRateHistoryQuery query, {
    CancelToken? cancelToken,
  }) async => const [];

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
  Future<List<MerchantClusterOut>> fetchClusters({
    String? status,
    CancelToken? cancelToken,
  }) async {
    clusterFilters.add(status);
    return const [
      MerchantClusterOut(
        id: 'cl-1',
        canonicalName: 'Amazon',
        memberCount: 3,
        transactionCount: 12,
        sampleMerchants: ['AMZN Mktp', 'Amazon.de'],
      ),
    ];
  }

  @override
  Future<List<NormalizationRuleOut>> fetchNormalizationRules({
    bool? active,
    CancelToken? cancelToken,
  }) async {
    ruleFilters.add(active);
    return const [
      NormalizationRuleOut(id: 'r1', pattern: ['AMZN*'], replacement: 'Amazon'),
    ];
  }

  @override
  Future<List<ExplorerOut>> fetchExplorers({CancelToken? cancelToken}) async =>
      [
        _explorer,
        for (var i = 1; i < explorerCount; i++)
          ExplorerOut(
            id: 'e${i + 1}',
            name: 'Explorer $i',
            settingsJson: '{"chartType":"category"}',
            displayOrder: i,
          ),
      ];

  @override
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async => const [
    AmountsQueryRow(
      dimensionId: 'c1',
      dimensionName: 'Food',
      totalIncome: '10000',
      totalExpense: '30000',
      net: '-20000',
      transactionCount: 4,
    ),
  ];

  @override
  Future<List<ImportBatchOut>> fetchImportBatches({
    CancelToken? cancelToken,
  }) async => const [
    ImportBatchOut(
      id: 'b1',
      filename: 'bank.csv',
      format: 'csv-default',
      rowCount: 3,
    ),
  ];

  @override
  Future<List<ImportRuleOut>> fetchImportRules({
    CancelToken? cancelToken,
  }) async => const [
    ImportRuleOut(id: 'ir1', payeePattern: '*amazon*', priority: 2),
  ];

  @override
  Future<JsonRpcResponse> callMcp(
    JsonRpcRequest request, {
    CancelToken? cancelToken,
  }) async => const JsonRpcResponse(
    id: 'x',
    result: <String, dynamic>{
      'tools': [
        {'name': 'list_transactions'},
      ],
    },
  );

  @override
  Future<FormatPreferences> setFormatPreferences(
    FormatPreferences request, {
    CancelToken? cancelToken,
  }) async {
    saveCalls++;
    if (failSaves > 0) {
      failSaves--;
      throw StateError('save failed');
    }
    return request;
  }

  @override
  Future<MerchantClusterOut> rejectCluster(
    String id, {
    CancelToken? cancelToken,
  }) async {
    rejectCalls++;
    return MerchantClusterOut(id: id, status: 'rejected');
  }

  @override
  Future<ImportPreviewResponse> importPreview({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    CancelToken? cancelToken,
  }) async {
    previewCalls++;
    return ImportPreviewResponse(
      totalRows: 1,
      rows: [
        ParsedRowOut(
          date: DateTime.utc(2026, 5, 17).millisecondsSinceEpoch,
          amount: -1250,
          currency: 'EUR',
          description: 'Coffee beans',
          type: 'expense',
        ),
      ],
    );
  }

  @override
  Future<ImportJobEnqueueOut> enqueueImport({
    required String filePath,
    required String format,
    required String accountId,
    String? filename,
    String? columnMapping,
    String? delimiter,
    String? notes,
    CancelToken? cancelToken,
  }) async {
    enqueueCalls++;
    return const ImportJobEnqueueOut(jobId: 'j1');
  }

  @override
  Future<ImportJobOut> fetchImportJob(
    String id, {
    CancelToken? cancelToken,
  }) async => ImportJobOut(
    jobId: id,
    status: jobStatus,
    totalRows: 1,
    rowsProcessed: jobStatus == 'completed' ? 1 : 0,
    inserted: jobStatus == 'completed' ? 1 : 0,
  );

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async => const TransactionListOut();
}

/// Hands out queued picks instead of the platform file dialog.
class _FakePicker extends FilePickerPlatform {
  _FakePicker(this.picks);

  final List<PlatformFile> picks;

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async => picks.removeAt(0);

  @override
  Future<List<PlatformFile>> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async => [picks.removeAt(0)];
}

/// A picked file of a given [size] at a local [path]; never read from disk.
final class _FakeFile extends PlatformFile {
  _FakeFile({required this.name, required this.size, required String path})
    : uri = Uri.file(path);

  @override
  final String name;
  final int size;

  @override
  final Uri uri;

  @override
  XFile get xFile => XFile(path!, name: name, length: size);

  @override
  int? lengthSync() => size;

  @override
  Future<int?> length() async => size;

  @override
  Future<Uint8List> readAsBytes() async => Uint8List(size);

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(Uint8List(size));
}

class _LoadedExplorers extends ExplorersListController {
  _LoadedExplorers(_Repo repo)
    : super(repository: repo, cancelToken: CancelToken()) {
    state = const ExplorersListState(
      status: ExplorersListStatus.loaded,
      explorers: [_Repo._explorer],
    );
  }

  @override
  Future<void> load() async {}
}

Widget _app(
  Widget child,
  _Repo repo, {
  Locale locale = const Locale('en'),
  ThemeData? theme,
}) {
  return ProviderScope(
    overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
      currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
    ],
    child: MaterialApp(
      theme: theme ?? ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      home: child,
    ),
  );
}

void _tall(WidgetTester tester, [Size size = const Size(420, 2600)]) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pump(WidgetTester tester, Widget screen, _Repo repo) async {
  await tester.pumpWidget(_app(screen, repo));
  await tester.pumpAndSettle();
}

void main() {
  group('keep-list: statistics', () {
    testWidgets('range picker, type filter, group-by and refresh stay', (
      tester,
    ) async {
      // Wide enough for Material's own range-picker header.
      _tall(tester, const Size(800, 2600));
      await _pump(tester, const ExpensesStatisticsScreen(), _Repo());

      expect(find.text('All types'), findsWidgets);
      expect(find.text('By account'), findsOneWidget);
      expect(find.text('By category'), findsWidgets);
      expect(find.text('By tag'), findsOneWidget);
      expect(find.byType(RefreshIndicator), findsOneWidget);

      // Type filter → Income.
      await tester.tap(find.text('Income').first);
      await tester.pumpAndSettle();
      // Group-by → tag.
      await tester.tap(find.text('By tag'));
      await tester.pumpAndSettle();

      // Date range opens the system range picker.
      await tester.tap(find.textContaining(' – ').first);
      await tester.pumpAndSettle();
      expect(find.byType(DateRangePickerDialog), findsOneWidget);
    });

    testWidgets('statistics charts use the module hue palette', (tester) async {
      await tester.pumpWidget(
        _app(
          const Scaffold(
            body: ExpensesMonthlyBarChart(
              rows: [
                MonthlyTrendRow(
                  month: '2026-01',
                  income: '50000',
                  expense: '30000',
                ),
              ],
            ),
          ),
          _Repo(),
        ),
      );
      final chart = tester.widget<BarChart>(find.byType(BarChart));
      final rods = chart.data.barGroups.first.barRods;
      expect(
        rods.first.color,
        HoomiColors.oklch(0.66, 0.16, HoomiModule.expenses.hue),
      );
      expect(rods.last.color, isNot(rods.first.color));
    });

    testWidgets('320 px at 2x text in German lays out without overflow', (
      tester,
    ) async {
      _tall(tester, const Size(320, 640));
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(320, 640),
            textScaler: TextScaler.linear(2),
          ),
          child: _app(
            const ExpensesStatisticsScreen(),
            _Repo(),
            locale: const Locale('de'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('keep-list: exchange rates', () {
    testWidgets('set custom, row actions, history ranges', (tester) async {
      _tall(tester);
      await _pump(tester, const ExpensesExchangeRatesScreen(), _Repo());

      expect(find.text('EUR → USD'), findsOneWidget);
      expect(find.byTooltip('History'), findsOneWidget);
      for (final r in ['24H', '7D', '30D', '90D', '1Y']) {
        expect(find.text(r), findsOneWidget);
      }
      await tester.tap(find.text('30D'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('History'));
      await tester.pumpAndSettle();

      // Row pencil + the add button both open the custom-rate form.
      expect(find.byTooltip('Set custom'), findsWidgets);
      await tester.tap(find.text('Set custom').last);
      await tester.pumpAndSettle();
      expect(find.text('Set custom rate'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(3));
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Set custom rate'), findsNothing);
    });
  });

  group('keep-list: format preferences', () {
    testWidgets('presets, choices, fiscal year, save and reset stay', (
      tester,
    ) async {
      _tall(tester);
      await _pump(tester, const ExpensesFormatPreferencesScreen(), _Repo());

      expect(find.byTooltip('Save'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
      expect(find.text('Reset draft'), findsOneWidget);
      expect(find.text('Fiscal year start month'), findsWidgets);
      for (final t in ['12-hour', 'Sunday', 'Gregorian', '(10)', '3']) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      await tester.tap(find.text('DD/MM/YYYY'));
      await tester.pumpAndSettle();
      // Sample date preview follows the preset.
      expect(find.text('01/08/2026'), findsOneWidget);
      await tester.tap(find.text('(10)'));
      await tester.pumpAndSettle();
      expect(find.text('(123,456.79)'), findsOneWidget);
    });
  });

  group('keep-list: clusters + rules', () {
    testWidgets('status filter, rules link, accept dialog', (tester) async {
      _tall(tester);
      final repo = _Repo();
      await _pump(tester, const ExpensesClustersScreen(showAppBar: true), repo);

      expect(find.byTooltip('Normalization rules'), findsOneWidget);
      expect(find.text('Pending'), findsOneWidget);
      expect(find.text('Rejected'), findsOneWidget);
      await tester.tap(find.text('Accepted'));
      await tester.pumpAndSettle();
      expect(repo.clusterFilters.last, 'accepted');
      await tester.tap(find.text('Pending'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Accept'));
      await tester.pumpAndSettle();
      expect(find.text('Accept cluster'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    });

    testWidgets('normalization rules keep the active toggle', (tester) async {
      _tall(tester);
      final repo = _Repo();
      await _pump(
        tester,
        const ExpensesNormalizationRulesScreen(showAppBar: true),
        repo,
      );
      expect(find.text('Amazon'), findsOneWidget);
      await tester.tap(find.text('Active').first);
      await tester.pumpAndSettle();
      expect(repo.ruleFilters.last, isFalse);
    });
  });

  group('keep-list: MCP', () {
    testWidgets('refresh and both copy actions stay', (tester) async {
      _tall(tester);
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async => null,
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await _pump(tester, const ExpensesMcpInfoScreen(), _Repo());
      expect(find.text('list_transactions'), findsOneWidget);
      expect(find.byTooltip('Retry'), findsOneWidget);
      expect(find.byTooltip('Copy endpoint'), findsOneWidget);
      expect(find.byTooltip('Copy'), findsOneWidget);
      await tester.tap(find.byTooltip('Copy endpoint'));
      await tester.pumpAndSettle();
      expect(find.text('Copied'), findsOneWidget);
    });
  });

  group('keep-list: explorers', () {
    testWidgets('list keeps add + re-run', (tester) async {
      _tall(tester);
      await _pump(tester, const ExpensesExplorersScreen(), _Repo());
      expect(find.text('Q1 Food'), findsOneWidget);
      expect(find.byTooltip('Re-run'), findsOneWidget);
      expect(
        find.byTooltip('New explorer').evaluate().isNotEmpty ||
            find.text('New explorer').evaluate().isNotEmpty,
        isTrue,
      );
    });

    testWidgets('form keeps every field, delete and save', (tester) async {
      _tall(tester);
      final repo = _Repo();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            expensesRepositoryProvider.overrideWithValue(repo),
            // Opened from the list, so the explorer is already loaded.
            explorersListControllerProvider.overrideWith(
              (ref) => _LoadedExplorers(repo),
            ),
          ],
          child: MaterialApp(
            theme: ThemeData(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: const ExpensesExplorerFormScreen(explorerId: 'e1'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byTooltip('Delete'), findsOneWidget);
      for (final t in [
        'Chart type',
        'Transaction type',
        'Start date',
        'End date',
        'Display order',
        'Mark as favorite',
        'Pin to top',
        'Save',
        'Cancel',
      ]) {
        expect(find.text(t), findsWidgets, reason: t);
      }
      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Delete explorer?'), findsOneWidget);
    });

    testWidgets('results keep re-run + edit, net uses the minus sign', (
      tester,
    ) async {
      _tall(tester);
      final repo = _Repo();
      await tester.pumpWidget(
        _app(const ExpensesExplorerResultsScreen(explorerId: 'e1'), repo),
      );
      await tester.pumpAndSettle();
      expect(find.byTooltip('Re-run'), findsOneWidget);
      expect(find.text('−200.00'), findsWidgets);
    });
  });

  group('keep-list: import', () {
    testWidgets('wizard, template download and tabs stay', (tester) async {
      _tall(tester, const Size(1000, 2600));
      await _pump(tester, const ExpensesImportScreen(), _Repo());

      expect(find.byTooltip('Download CSV template'), findsOneWidget);
      expect(find.text('Choose file'), findsOneWidget);
      expect(find.text('Download CSV template'), findsOneWidget);
      expect(find.byKey(const Key('importFormatDropdown')), findsOneWidget);
      expect(find.byKey(const Key('importAccountDropdown')), findsOneWidget);
      expect(find.byKey(const Key('importConfirmButton')), findsOneWidget);
      expect(find.text('Preview'), findsWidgets);
    });

    testWidgets('batches keep rollback', (tester) async {
      _tall(tester, const Size(1000, 2600));
      await _pump(tester, const ExpensesImportScreen(), _Repo());
      await tester.tap(find.text('Batches').first);
      await tester.pumpAndSettle();
      expect(find.text('bank.csv'), findsOneWidget);
      await tester.tap(find.byTooltip('Rollback'));
      await tester.pumpAndSettle();
      expect(find.text('Rollback this import batch?'), findsOneWidget);
    });

    testWidgets('rules keep new, edit and delete', (tester) async {
      _tall(tester, const Size(1000, 2600));
      await _pump(tester, const ExpensesImportScreen(), _Repo());
      await tester.tap(find.text('Rules').first);
      await tester.pumpAndSettle();
      expect(find.text('*amazon*'), findsOneWidget);
      expect(find.byTooltip('Edit rule'), findsOneWidget);
      expect(find.byTooltip('Delete'), findsOneWidget);
      await tester.tap(find.text('New rule'));
      await tester.pumpAndSettle();
      expect(find.text('Payee pattern'), findsOneWidget);
    });

    testWidgets('clusters tab keeps refresh, filter, review, rules', (
      tester,
    ) async {
      _tall(tester, const Size(1000, 2600));
      final repo = _Repo();
      await _pump(tester, const ExpensesImportScreen(), repo);
      await tester.tap(find.text('Clusters').first);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Refresh'), findsOneWidget);
      expect(find.text('Reject'), findsOneWidget);
      expect(find.text('Accept'), findsOneWidget);
      await tester.tap(find.text('Rejected'));
      await tester.pumpAndSettle();
      expect(repo.clusterFilters.last, 'rejected');
      await tester.tap(find.text('Active').first);
      await tester.pumpAndSettle();
      expect(repo.ruleFilters.last, isFalse);
    });
  });

  group('keep-list: export', () {
    testWidgets('export sheet keeps export + cancel', (tester) async {
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showExportDialog(
                  context,
                  filters: TransactionQuery.empty(),
                  sink: (_, _, _) async {},
                ),
                child: const Text('open'),
              ),
            ),
          ),
          _Repo(),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Export'), findsWidgets);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('open'), findsOneWidget);
    });
  });

  group('fix round 2', () {
    testWidgets(
      'deep-linked explorer edit with an empty cache loads, then fills',
      (tester) async {
        _tall(tester);
        final repo = _SlowExplorersRepo();
        await tester.pumpWidget(
          _app(const ExpensesExplorerFormScreen(explorerId: 'e1'), repo),
        );
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull);
        // Still loading the list: a spinner, not "no longer exists".
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('This explorer no longer exists.'), findsNothing);

        repo.explorers.complete(const [_Repo._explorer]);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(repo.fetches, 1);
        expect(find.widgetWithText(TextFormField, 'Q1 Food'), findsOneWidget);
        expect(find.byTooltip('Delete'), findsOneWidget);
      },
    );
  });

  group('fix round 1: more keep-list actions', () {
    testWidgets('progress card: Stop tracking, Check again and Retry fire', (
      tester,
    ) async {
      var cancels = 0, resumes = 0, retries = 0;
      Future<void> pumpCard(ImportJobPollStatus status) async {
        await tester.pumpWidget(
          _app(
            Scaffold(
              body: ImportProgressCard(
                state: ImportJobPollState(
                  status: status,
                  jobId: 'j1',
                  iterations: 1,
                  noProgressCount: 0,
                  lastError: null,
                  job: const ImportJobOut(jobId: 'j1', totalRows: 4),
                ),
                onRetry: () async => retries++,
                onCancel: () => cancels++,
                onResume: () => resumes++,
              ),
            ),
            _Repo(),
          ),
        );
      }

      await pumpCard(ImportJobPollStatus.polling);
      await tester.tap(find.text('Stop tracking'));
      expect(cancels, 1);

      await pumpCard(ImportJobPollStatus.stalled);
      await tester.tap(find.text('Check again'));
      expect(resumes, 1);

      await pumpCard(ImportJobPollStatus.cancelled);
      await tester.tap(find.text('Check again'));
      expect(resumes, 2);

      await pumpCard(ImportJobPollStatus.failed);
      await tester.tap(find.text('Retry'));
      expect(retries, 1);
    });

    testWidgets(
      'import wizard: error dismiss, preview table, import, Import another',
      (tester) async {
        _tall(tester, const Size(1000, 2600));
        FilePickerPlatform.instance = _FakePicker([
          _FakeFile(name: 'photo.jpg', size: 10, path: '/tmp/photo.jpg'),
          _FakeFile(name: 'bank.csv', size: 100, path: '/tmp/bank.csv'),
        ]);
        final repo = _Repo();
        await _pump(tester, const ExpensesImportScreen(), repo);

        // Unsupported file → inline error, dismissed by its close button.
        await tester.tap(find.text('Choose file'));
        await tester.pumpAndSettle();
        expect(find.textContaining("isn't supported"), findsOneWidget);
        await tester.tap(find.byTooltip('Close'));
        await tester.pumpAndSettle();
        expect(find.textContaining("isn't supported"), findsNothing);

        await tester.tap(find.text('Choose file'));
        await tester.pumpAndSettle();
        expect(find.text('bank.csv'), findsOneWidget);

        // Preview fills the table (signed amount, description).
        await tester.tap(find.widgetWithText(HButton, 'Preview'));
        await tester.pumpAndSettle();
        expect(repo.previewCalls, 1);
        expect(find.byType(DataTable), findsOneWidget);
        expect(find.text('Coffee beans'), findsOneWidget);
        expect(find.text('−€12.50'), findsOneWidget);

        // Import → completed job → Import another resets the wizard.
        await tester.tap(find.byKey(const Key('importConfirmButton')));
        await tester.pumpAndSettle();
        expect(repo.enqueueCalls, 1);
        expect(find.text('View import history'), findsOneWidget);
        await tester.tap(find.text('Import another file'));
        await tester.pumpAndSettle();
        expect(find.text('Choose file'), findsOneWidget);
        expect(find.text('bank.csv'), findsNothing);
      },
    );

    testWidgets('import job in progress: Stop tracking, Dismiss', (
      tester,
    ) async {
      _tall(tester, const Size(1000, 2600));
      FilePickerPlatform.instance = _FakePicker([
        _FakeFile(name: 'bank.csv', size: 100, path: '/tmp/bank.csv'),
      ]);
      final repo = _Repo()..jobStatus = 'processing';
      await _pump(tester, const ExpensesImportScreen(), repo);
      await tester.tap(find.text('Choose file'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(HButton, 'Preview'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('importConfirmButton')));
      // The job keeps polling, so pump frames instead of settling.
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.text('Dismiss'), findsOneWidget);
      await tester.tap(find.text('Stop tracking'));
      await tester.pump();
      expect(find.text('Check again'), findsOneWidget);
      await tester.tap(find.text('Import another file'));
      await tester.pump();
      expect(find.text('Choose file'), findsOneWidget);
    });

    testWidgets('import job dismiss returns to the wizard', (tester) async {
      _tall(tester, const Size(1000, 2600));
      FilePickerPlatform.instance = _FakePicker([
        _FakeFile(name: 'bank.csv', size: 100, path: '/tmp/bank.csv'),
      ]);
      final repo = _Repo()..jobStatus = 'processing';
      await _pump(tester, const ExpensesImportScreen(), repo);
      await tester.tap(find.text('Choose file'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(HButton, 'Preview'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('importConfirmButton')));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
      await tester.tap(find.text('Dismiss'));
      await tester.pump();
      expect(find.text('Choose file'), findsOneWidget);
    });

    testWidgets('results "Open statistics" opens the statistics route', (
      tester,
    ) async {
      final repo = _Repo();
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) =>
                const ExpensesExplorerResultsScreen(explorerId: 'trend'),
          ),
          GoRoute(
            path: Routes.expensesStatistics_,
            builder: (_, _) => const Text('statistics route'),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            expensesRepositoryProvider.overrideWithValue(_TrendRepo()),
            explorersListControllerProvider.overrideWith(
              (ref) => _TrendExplorers(repo),
            ),
          ],
          child: MaterialApp.router(
            theme: ThemeData(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open statistics'));
      await tester.pumpAndSettle();
      expect(find.text('statistics route'), findsOneWidget);
    });

    testWidgets('cluster reject asks first, then calls the API', (
      tester,
    ) async {
      _tall(tester);
      final repo = _Repo();
      await _pump(tester, const ExpensesClustersScreen(showAppBar: true), repo);
      await tester.tap(find.text('Reject'));
      await tester.pumpAndSettle();
      expect(find.text('Reject this cluster?'), findsOneWidget);
      expect(repo.rejectCalls, 0);
      await tester.tap(find.text('Reject').last);
      await tester.pumpAndSettle();
      expect(repo.rejectCalls, 1);
      expect(find.text('Cluster rejected'), findsOneWidget);
    });

    testWidgets('import clusters tab reject calls the API', (tester) async {
      _tall(tester, const Size(1000, 2600));
      final repo = _Repo();
      await _pump(tester, const ExpensesImportScreen(), repo);
      await tester.tap(find.text('Clusters').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reject'));
      await tester.pumpAndSettle();
      expect(repo.rejectCalls, 1);
    });

    testWidgets('format save error shows a banner whose Retry saves again', (
      tester,
    ) async {
      _tall(tester);
      final repo = _Repo()..failSaves = 1;
      await _pump(
        tester,
        const ExpensesFormatPreferencesScreen(showAppBar: false),
        repo,
      );
      await tester.tap(find.widgetWithText(HButton, 'Save'));
      await tester.pumpAndSettle();
      expect(repo.saveCalls, 1);
      expect(find.byType(HoomiInlineErrorBanner), findsOneWidget);
      expect(find.text('Could not save format preferences.'), findsWidgets);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(repo.saveCalls, 2);
      // The banner goes once the retry saved.
      expect(find.byType(HoomiInlineErrorBanner), findsNothing);
    });

    for (final (name, screen, label) in [
      ('exchange rates', const ExpensesExchangeRatesScreen(), 'History'),
      ('explorers', const ExpensesExplorersScreen(), 'Re-run'),
    ]) {
      testWidgets('$name: FAB does not cover the last row at scroll end', (
        tester,
      ) async {
        _tall(tester, const Size(390, 700));
        final repo = _Repo()
          ..rateCount = 14
          ..explorerCount = 14;
        await _pump(tester, screen, repo);
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -6000),
        );
        await tester.pumpAndSettle();
        final last = tester.getRect(find.byTooltip(label).last);
        final fab = tester.getRect(find.byType(HFab));
        expect(
          last.overlaps(fab),
          isFalse,
          reason: 'last row $last vs FAB $fab',
        );
      });
    }
  });
}

/// Repo with a time-based explorer that has no grouped rows.
class _TrendRepo extends _Repo {
  @override
  Future<List<AmountsQueryRow>> fetchExplorerResults(
    String id, {
    CancelToken? cancelToken,
  }) async => const [];
}

class _TrendExplorers extends ExplorersListController {
  _TrendExplorers(_Repo repo)
    : super(repository: repo, cancelToken: CancelToken()) {
    state = const ExplorersListState(
      status: ExplorersListStatus.loaded,
      explorers: [
        ExplorerOut(
          id: 'trend',
          name: 'Trend',
          settingsJson: '{"chartType":"trend"}',
          displayOrder: 0,
        ),
      ],
    );
  }

  @override
  Future<void> load() async {}
}

/// Explorer list that answers only when the test says so.
class _SlowExplorersRepo extends _Repo {
  final explorers = Completer<List<ExplorerOut>>();
  var fetches = 0;

  @override
  Future<List<ExplorerOut>> fetchExplorers({CancelToken? cancelToken}) {
    fetches++;
    return explorers.future;
  }
}
