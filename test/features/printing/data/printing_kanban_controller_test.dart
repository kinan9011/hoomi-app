import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_kanban_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockLocations extends Mock implements LocationsRepository {}

class _MockItems extends Mock implements ItemsRepository {}

class _MockPrinting extends Mock implements PrintingRepository {}

void main() {
  setUpAll(() => registerFallbackValue(const SpoolUpdate()));

  test(
    'moveItem moves the spool via the spool PUT, not items bulk-edit',
    () async {
      // Kanban cards are spools; the items bulk-edit endpoint never matched
      // their ids, so moves silently reverted on the next refresh.
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final locations = _MockLocations();
      final items = _MockItems();
      final printing = _MockPrinting();
      when(
        () => locations.fetchLocationTree(
          cancelToken: any(named: 'cancelToken'),
          itemTypes: any(named: 'itemTypes'),
        ),
      ).thenAnswer(
        (_) async => const [
          LocationTreeNode(id: 'a', name: 'A', assignedModules: ['printing']),
          LocationTreeNode(id: 'b', name: 'B', assignedModules: ['printing']),
        ],
      );
      when(
        () => printing.fetchSpools(
          archived: any(named: 'archived'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const [SpoolOut(id: 's1', locationId: 'a')]);
      when(
        () => printing.updateSpool(any(), any()),
      ).thenAnswer((_) async => const SpoolOut(id: 's1', locationId: 'b'));

      final controller = PrintingKanbanController(
        locationsRepository: locations,
        itemsRepository: items,
        printingRepository: printing,
        prefs: prefs,
      );
      addTearDown(controller.dispose);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(await controller.moveItem('s1', 'a', 'b'), isTrue);

      final captured =
          verify(() => printing.updateSpool('s1', captureAny())).captured.single
              as SpoolUpdate;
      expect(captured.locationId, 'b');
      verifyZeroInteractions(items);
      expect(controller.state.columns[1].spools.single.id, 's1');
    },
  );

  test('a rejected move reverts the columns and reports failure', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final locations = _MockLocations();
    final printing = _MockPrinting();
    when(
      () => locations.fetchLocationTree(
        cancelToken: any(named: 'cancelToken'),
        itemTypes: any(named: 'itemTypes'),
      ),
    ).thenAnswer(
      (_) async => const [
        LocationTreeNode(id: 'a', name: 'A', assignedModules: ['printing']),
        LocationTreeNode(id: 'b', name: 'B', assignedModules: ['printing']),
      ],
    );
    when(
      () => printing.fetchSpools(
        archived: any(named: 'archived'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const [SpoolOut(id: 's1', locationId: 'a')]);
    when(() => printing.updateSpool(any(), any())).thenThrow(Exception('x'));

    final controller = PrintingKanbanController(
      locationsRepository: locations,
      itemsRepository: _MockItems(),
      printingRepository: printing,
      prefs: prefs,
    );
    addTearDown(controller.dispose);
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    expect(await controller.moveItem('s1', 'a', 'b'), isFalse);
    expect(controller.state.columns[0].spools.single.id, 's1');
    expect(controller.state.columns[1].spools, isEmpty);
    expect(controller.state.error, isNotNull);
  });
}
