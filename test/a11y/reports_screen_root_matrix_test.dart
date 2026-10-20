import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    hide ActiveLendingResponse;
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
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

import '../helpers/screen_matrix.dart';

class MockReportsRepository extends Mock implements ReportsRepository {}

class MockLocationsRepository extends Mock implements LocationsRepository {}

class MockTagsRepository extends Mock implements TagsRepository {}

ItemSummary _item(String id, String name, num price) => ItemSummary(
  id: id,
  assetId: 'AST-$id',
  name: name,
  quantity: 1,
  createdAt: DateTime(2024),
  updatedAt: DateTime(2024),
  purchasePrice: price,
  warrantyExpires: DateTime(2026, 12, 1),
);

/// Doesn't touch the network — every analytics section is forced to a
/// non-empty loaded state so real chart/list content renders (not the
/// indefinitely-animating loading shimmer, which would keep
/// `pumpAndSettle()` from ever settling, and not the empty state, which
/// the plan calls "non-empty").
class _LoadedAnalyticsController extends AnalyticsController {
  _LoadedAnalyticsController()
    : super(
        repository: AnalyticsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = AnalyticsState(
      tagStats: DashboardSection.loaded(const [
        TagStat(id: 'tag-1', name: 'Electronics', total: 1200),
        TagStat(id: 'tag-2', name: 'Furniture', total: 800),
      ]),
      locationStats: DashboardSection.loaded(const [
        LocationStat(id: 'loc-1', name: 'Garage', total: 950),
        LocationStat(id: 'loc-2', name: 'Office', total: 650),
      ]),
      mostExpensive: DashboardSection.loaded([
        _item('item-1', 'Laptop', 2200),
        _item('item-2', 'Camera', 1400),
      ]),
      warrantyExpiring: DashboardSection.loaded([
        _item('item-3', 'Fridge', 900),
      ]),
      activeLending: DashboardSection.loaded(
        ActiveLendingResponse(
          count: 1,
          items: [
            LendingSummary(
              id: 'lend-1',
              itemId: 'item-4',
              borrowerName: 'Alex',
              lentDate: DateTime(2026, 8, 1),
            ),
          ],
        ),
      ),
      maintenanceCosts: DashboardSection.loaded(const [
        MaintenanceCostByPeriod(period: '2026-06', total: 120),
        MaintenanceCostByPeriod(period: '2026-07', total: 80),
      ]),
      valueOverTime: DashboardSection.loaded(
        ValueOverTime(
          priceAtStart: 5000,
          priceAtEnd: 6200,
          start: DateTime(2026, 1),
          end: DateTime(2026, 9),
          entries: [
            ValueOverTimeEntry(
              date: DateTime(2026, 1),
              value: 5000,
              name: 'Jan',
            ),
            ValueOverTimeEntry(
              date: DateTime(2026, 9),
              value: 6200,
              name: 'Sep',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Future<void> load() async {}
}

List<Override> _loadedOverrides() {
  final mockReportsRepo = MockReportsRepository();
  final mockLocationsRepo = MockLocationsRepository();
  final mockTagsRepo = MockTagsRepository();
  final cancelToken = CancelToken();

  when(
    () => mockLocationsRepo.fetchLocations(
      filterChildren: any(named: 'filterChildren'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => <LocationSummary>[]);
  when(
    () => mockTagsRepo.fetchTags(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => <InventoryTag>[]);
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

  return [
    shellModulesProvider.overrideWithValue(const {}),
    reportsRepositoryProvider.overrideWithValue(mockReportsRepo),
    locationsRepositoryProvider.overrideWithValue(mockLocationsRepo),
    tagsRepositoryProvider.overrideWithValue(mockTagsRepo),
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
    labelSheetControllerProvider.overrideWith((ref) => LabelSheetController()),
    analyticsControllerProvider.overrideWith(
      (ref) => _LoadedAnalyticsController(),
    ),
  ];
}

void main() {
  testWidgets(
    'ReportsScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const ReportsScreen(),
        overrides: _loadedOverrides(),
        height: 5000,
      );
    },
  );

  testWidgets('ReportsScreen meets tap-target and label guidelines at 390/en', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ReportsScreen(),
      overrides: _loadedOverrides(),
      width: 390,
      height: 5000,
      locale: kMatrixLocaleEn,
    );

    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  // Wave 9: below 900 px the exports sit behind the Summary | Export switch.
  testWidgets('ReportsScreen Export tab across the matrix + guidelines', (
    tester,
  ) async {
    for (final width in kMatrixWidths) {
      for (final locale in kMatrixLocales) {
        await pumpScreenAt(
          tester,
          screenBuilder: () => const ReportsScreen(),
          overrides: _loadedOverrides(),
          width: width,
          height: 5000,
          locale: locale,
        );
        final l10n = await AppLocalizations.delegate.load(locale.locale);
        if (width < 900) {
          await tester.tap(find.byIcon(Icons.ios_share_rounded));
          await tester.pumpAndSettle();
        }
        expect(find.text(l10n.reportsBomTitle), findsOneWidget);
        expect(
          tester.takeException(),
          isNull,
          reason: 'width=$width locale=$locale',
        );
        if (width == 390 && locale == kMatrixLocaleEn) {
          await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        }
      }
    }
  });
}
