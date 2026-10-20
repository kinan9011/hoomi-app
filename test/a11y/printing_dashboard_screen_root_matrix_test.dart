import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_analytics_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_dashboard_screen.dart';

import '../helpers/screen_matrix.dart';

/// A PrintingRepository backed by an unconfigured Dio (never actually called).
final _stubRepo = PrintingRepository(Dio());

const _filament = FilamentOut(
  id: 'fil-1',
  name: 'Galaxy Black PLA',
  material: 'PLA',
  colorName: 'Black',
);

const _spool = SpoolOut(
  id: 'spool-1',
  weightTotal: 1000,
  weightUsed: 950,
  weightRemaining: 50,
  percentRemaining: 5,
  price: 24.99,
  filament: _filament,
);

/// Fake spools controller: starts loaded with one low-stock spool so both
/// the spool grid and the low-stock section render real content — never
/// calls the repository.
class _FakeSpoolsController extends PrintingSpoolsController {
  _FakeSpoolsController()
    : super(repository: _stubRepo, cancelToken: CancelToken()) {
    state = state.copyWith(
      status: PrintingSpoolsStatus.loaded,
      allSpools: const [_spool],
      filteredSpools: const [_spool],
      lowStockSpools: const [_spool],
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

/// Fake analytics controller: starts loaded with non-empty analytics data
/// so the chart sections render real content — never calls the repository.
class _FakeAnalyticsController extends PrintingAnalyticsController {
  _FakeAnalyticsController()
    : super(repository: _stubRepo, cancelToken: CancelToken()) {
    state = state.copyWith(
      status: PrintingAnalyticsStatus.loaded,
      summary: const AnalyticsSummary(
        totalSpools: 12,
        activeSpools: 9,
        totalSpend: 240.5,
        totalVolumeMl: 1500,
        totalWeightG: 9000,
        totalJobs: 40,
        completedJobs: 35,
        failedJobs: 2,
      ),
      consumption: const ConsumptionResponse(
        months: [
          ConsumptionMonth(
            month: '2026-07',
            weightUsedG: 400,
            volumeUsedMl: 320,
          ),
          ConsumptionMonth(
            month: '2026-08',
            weightUsedG: 520,
            volumeUsedMl: 410,
          ),
        ],
      ),
      breakdown: const BreakdownResponse(
        byMaterial: [
          MaterialBreakdown(material: 'PLA', spoolCount: 6, weightG: 4200),
          MaterialBreakdown(material: 'PETG', spoolCount: 3, weightG: 2100),
        ],
        spendByQuarter: [
          QuarterlySpend(quarter: '2026-Q2', amount: 90),
          QuarterlySpend(quarter: '2026-Q3', amount: 150.5),
        ],
      ),
      time: const TimeBreakdownResponse(
        byMaterial: [
          TimeBreakdownItem(
            material: 'PLA',
            totalJobs: 20,
            totalDurationMins: 600,
            avgDurationMins: 30,
          ),
        ],
        byPrinter: [
          PrinterTimeBreakdownItem(
            printerId: 'printer-1',
            printerName: 'Bambu X1C',
            totalJobs: 15,
            totalDurationMins: 500,
          ),
        ],
        hasPrinters: true,
      ),
      cost: const CostBreakdownResponse(
        byMaterial: [
          CostBreakdownItem(
            material: 'PLA',
            spoolCount: 6,
            totalSpend: 120,
            avgCostPerGram: 0.03,
          ),
        ],
      ),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() => load();
}

List<Override> _loadedOverrides() => [
  printingSpoolsControllerProvider.overrideWith(
    (ref) => _FakeSpoolsController(),
  ),
  printingAnalyticsControllerProvider.overrideWith(
    (ref) => _FakeAnalyticsController(),
  ),
];

void main() {
  testWidgets(
    'PrintingDashboardScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const PrintingDashboardScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets(
    'PrintingDashboardScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const PrintingDashboardScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      // 44 px design tap target (`SecTitle` actions, `HIconButton`); the
      // Wave 07/08 a11y precedent.
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
