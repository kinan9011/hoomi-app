import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/reports/data/report_file_sharer.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/reports/ui/controllers/bom_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/insurance_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';
import 'package:hoomi_app/features/reports/ui/reports_screen.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

class MockLocationsRepository extends Mock implements LocationsRepository {}

class MockTagsRepository extends Mock implements TagsRepository {}

/// Doesn't touch the network — every analytics section is forced to its
/// empty state instead of the (indefinitely-animating) loading shimmer,
/// which would keep `pumpAndSettle()` from ever settling.
class _IdleAnalyticsController extends AnalyticsController {
  _IdleAnalyticsController()
    : super(
        repository: AnalyticsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = AnalyticsState(
      tagStats: DashboardSection.empty(data: []),
      locationStats: DashboardSection.empty(data: []),
      mostExpensive: DashboardSection.empty(data: []),
      warrantyExpiring: DashboardSection.empty(data: []),
      activeLending: DashboardSection.empty(
        data: ActiveLendingResponse(count: 0),
      ),
      maintenanceCosts: DashboardSection.empty(data: []),
      valueOverTime: DashboardSection.empty(
        data: ValueOverTime(
          priceAtStart: 0,
          priceAtEnd: 0,
          start: null,
          end: null,
        ),
      ),
    );
  }

  @override
  Future<void> load() async {}
}

void main() {
  late MockReportsRepository mockReportsRepo;
  late CancelToken cancelToken;
  late MockLocationsRepository mockLocationsRepo;
  late MockTagsRepository mockTagsRepo;

  setUp(() {
    cancelToken = CancelToken();
    mockReportsRepo = MockReportsRepository();
    mockLocationsRepo = MockLocationsRepository();
    mockTagsRepo = MockTagsRepository();

    // Stub repository calls so the FutureProviders inside InsuranceReportCard
    // return empty lists without network errors.
    when(
      () => mockLocationsRepo.fetchLocations(
        filterChildren: any(named: 'filterChildren'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <LocationSummary>[]);
    when(
      () => mockTagsRepo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => <InventoryTag>[]);

    // Stub insurance/BOM methods (not called in this test but provider reads repo)
    when(
      () => mockReportsRepo.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => Uint8List(0));
    when(
      () => mockReportsRepo.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => Uint8List(0));
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    Size size = const Size(390, 5000),
    Locale locale = const Locale('en'),
    bool dark = false,
    double textScale = 1,
    List<LocationSummary> locations = const [],
    Stream<WsEvent>? events,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    when(
      () => mockLocationsRepo.fetchLocations(
        filterChildren: any(named: 'filterChildren'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => locations);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Expenses off: no "Spending this month" card (covered in
          // reports_redesign_test.dart).
          shellModulesProvider.overrideWithValue(const {}),
          reportsRepositoryProvider.overrideWithValue(mockReportsRepo),
          if (events != null)
            wsEventStreamProvider.overrideWith((ref) => events),
          locationsRepositoryProvider.overrideWithValue(mockLocationsRepo),
          tagsRepositoryProvider.overrideWithValue(mockTagsRepo),
          reportFileSharerProvider.overrideWithValue(
            (bytes, name, {required mimeType, origin}) async {},
          ),
          insuranceReportControllerProvider.overrideWith(
            (ref) => InsuranceReportController(
              repository: mockReportsRepo,
              cancelToken: cancelToken,
            ),
          ),
          bomReportControllerProvider.overrideWith(
            (ref) => BomReportController(
              repository: mockReportsRepo,
              cancelToken: cancelToken,
            ),
          ),
          labelSheetControllerProvider.overrideWith(
            (ref) => LabelSheetController(),
          ),
          analyticsControllerProvider.overrideWith(
            (ref) => _IdleAnalyticsController(),
          ),
        ],
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          darkTheme: ThemeData.dark().copyWith(
            extensions: [HoomiColors.forHue(340, Brightness.dark)],
          ),
          themeMode: dark ? ThemeMode.dark : ThemeMode.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const ReportsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  // Wave 9: exports moved behind the Summary | Export switch on phones.
  // (Icon finder: the switch drops its labels when they won't fit.)
  Future<void> openExport(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.ios_share_rounded));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'RPT-01: ReportsScreen renders Insurance, Label Sheet, and BOM cards',
    (tester) async {
      await pumpScreen(tester);

      // Summary is the first segment (design); exports one tap away.
      expect(find.text('Total Value Over Time'), findsOneWidget);
      await openExport(tester);
      expect(find.text('Insurance Report'), findsOneWidget);
      expect(find.text('Label Sheet'), findsOneWidget);
      expect(find.text('Bill of Materials'), findsOneWidget);
    },
  );

  testWidgets('narrow phone + 2x text: no overflow, buttons stay readable', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(320, 9000), textScale: 2);
    await openExport(tester);

    expect(tester.takeException(), isNull);
    for (final label in [
      'Download CSV',
      'Generate Report',
      'Generate Labels',
    ]) {
      final size = tester.getSize(find.text(label));
      // One-letter-per-line text would be a narrow, very tall box.
      expect(size.width, greaterThan(size.height), reason: label);
    }
  });

  testWidgets('Arabic, dark theme: RTL layout with translated cards', (
    tester,
  ) async {
    await pumpScreen(tester, locale: const Locale('ar'), dark: true);

    expect(tester.takeException(), isNull);
    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));
    await openExport(tester);
    expect(find.text(l10n.reportsBomTitle), findsOneWidget);
    expect(find.text(l10n.reportsInsuranceNoLocations), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text(l10n.reportsBomTitle))),
      TextDirection.rtl,
    );
  });

  testWidgets('German strings are translated', (tester) async {
    await pumpScreen(tester, locale: const Locale('de'));
    await openExport(tester);

    expect(find.text('Stückliste'), findsOneWidget);
    expect(find.text('Etiketten erstellen'), findsOneWidget);
  });

  testWidgets('wide layout puts exports and insights side by side', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(1280, 3000));

    final exports = tester.getTopLeft(find.text('Print or share'));
    final insights = tester.getTopLeft(find.text('Summary'));
    expect(exports.dy, insights.dy);
    expect(exports.dx, lessThan(insights.dx));
  });

  testWidgets('insurance filter picker selects several locations at once', (
    tester,
  ) async {
    final now = DateTime(2026);
    LocationSummary loc(String id, String name) =>
        LocationSummary(id: id, name: name, createdAt: now, updatedAt: now);
    await pumpScreen(
      tester,
      locations: [
        loc('l1', 'Kitchen'),
        loc('l2', 'Attic'),
        loc('l3', 'Garage'),
      ],
    );
    await openExport(tester);

    expect(find.text('All locations'), findsOneWidget);
    await tester.tap(find.widgetWithText(ActionChip, 'Add').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(CheckboxListTile, 'Kitchen'));
    await tester.tap(find.widgetWithText(CheckboxListTile, 'Attic'));
    await tester.pump();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(InputChip, 'Kitchen'), findsOneWidget);
    expect(find.widgetWithText(InputChip, 'Attic'), findsOneWidget);
    expect(find.text('All locations'), findsNothing);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ReportsScreen)),
    );
    // Picker keeps the (alphabetical) list order.
    expect(
      container.read(insuranceReportControllerProvider).selectedLocationIds,
      ['l2', 'l1'],
    );
  });

  testWidgets('a location deleted elsewhere drops out of the filter', (
    tester,
  ) async {
    final now = DateTime(2026);
    final events = StreamController<WsEvent>();
    addTearDown(events.close);
    await pumpScreen(
      tester,
      events: events.stream,
      locations: [
        LocationSummary(
          id: 'l1',
          name: 'Kitchen',
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );
    await openExport(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ReportsScreen)),
    );
    container.read(insuranceReportControllerProvider.notifier).setLocations([
      'l1',
    ]);
    await tester.pumpAndSettle();

    when(
      () => mockLocationsRepo.fetchLocations(
        filterChildren: any(named: 'filterChildren'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <LocationSummary>[]);
    events.add(const WsEvent.locationMutated());
    await tester.pumpAndSettle();

    expect(
      container.read(insuranceReportControllerProvider).selectedLocationIds,
      isEmpty,
    );
  });

  testWidgets('label sheet shows field errors only after Generate', (
    tester,
  ) async {
    await pumpScreen(tester);
    await openExport(tester);

    expect(find.text('Required'), findsNothing);
    await tester.tap(find.text('Generate Labels'));
    await tester.pumpAndSettle();
    expect(find.text('Required'), findsNWidgets(2));

    await tester.enterText(find.widgetWithText(TextField, 'From ID'), '5');
    await tester.enterText(find.widgetWithText(TextField, 'To ID'), '24');
    await tester.pumpAndSettle();
    expect(find.text('Required'), findsNothing);
    expect(find.text('20 labels · 3 pages'), findsOneWidget);
  });

  testWidgets('label range accepts Arabic-Indic digits', (tester) async {
    await pumpScreen(tester);
    await openExport(tester);

    await tester.enterText(find.widgetWithText(TextField, 'From ID'), '١');
    await tester.enterText(find.widgetWithText(TextField, 'To ID'), '١٢');
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(ReportsScreen)),
    );
    final state = container.read(labelSheetControllerProvider);
    expect((state.fromId, state.toId), (1, 12));
  });
}
