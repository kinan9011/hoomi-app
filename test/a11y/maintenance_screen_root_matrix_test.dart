import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/ui/maintenance_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/screen_matrix.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

final CancelToken _cancelToken = CancelToken();

const _entry = MaintenanceEntrySummary(
  id: 'maint-1',
  itemId: 'item-abc',
  name: 'Engine Check',
  itemName: 'My Car',
  cost: 49.99,
);

/// Creates a mock repository that returns a single non-empty page from
/// `fetchMaintenance` and no-ops on mutations, so real content renders.
List<Override> _loadedOverrides() {
  registerFallbackValue(const MaintenanceEntryUpdate(name: ''));
  final repo = _MockMaintenanceRepository();
  when(
    () => repo.fetchMaintenance(
      status: any(named: 'status'),
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => const MaintenancePage(items: [_entry], total: 1, page: 1),
  );
  when(
    () =>
        repo.updateEntry(any(), any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => const MaintenanceEntrySummary(
      id: 'maint-1',
      itemId: 'item-1',
      name: 'Done',
    ),
  );
  when(
    () => repo.deleteEntry(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});

  return [
    maintenanceControllerProvider.overrideWith(
      (ref) =>
          MaintenanceController(repository: repo, cancelToken: _cancelToken),
    ),
  ];
}

void main() {
  setUpAll(() {
    registerFallbackValue(CancelToken());
  });

  testWidgets(
    'MaintenanceScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const MaintenanceScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets(
    'MaintenanceScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const MaintenanceScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
