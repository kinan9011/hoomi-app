import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/reports/ui/controllers/bom_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/insurance_report_controller.dart';
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';
import 'package:hoomi_app/features/reports/ui/reports_screen.dart';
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

  testWidgets(
    'RPT-01: ReportsScreen renders Insurance, Label Sheet, and BOM cards',
    (tester) async {
      // Tall viewport: the Wave 3 insights section sits above the export
      // cards now, pushing them well below a phone-sized fold.
      tester.view.physicalSize = const Size(390, 5000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            // Repository providers
            reportsRepositoryProvider.overrideWithValue(mockReportsRepo),
            locationsRepositoryProvider.overrideWithValue(mockLocationsRepo),
            tagsRepositoryProvider.overrideWithValue(mockTagsRepo),

            // Controller providers — return default (idle) states.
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
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const ReportsScreen(),
          ),
        ),
      );

      // Let FutureProviders and build complete.
      await tester.pumpAndSettle();

      // RPT-01: All 3 card title strings must be present in the widget tree.
      expect(find.text('Insurance Report'), findsOneWidget);
      expect(find.text('Label Sheet'), findsOneWidget);
      expect(find.text('Bill of Materials'), findsOneWidget);
      // Wave 3: item-value insights now sit above the export cards.
      expect(find.text('Total Value Over Time'), findsOneWidget);
    },
  );
}
