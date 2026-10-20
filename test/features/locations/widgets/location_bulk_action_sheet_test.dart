import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_action_sheet.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  Future<_StubController> pumpSheet(
    WidgetTester tester, {
    VoidCallback? onExport,
  }) async {
    final stub = _StubController();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith((ref, id) => stub),
          taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // Hosted in a real modal sheet so pops and snackbars behave as in
          // the app.
          home: Scaffold(
            // Keeps the autoDispose controller alive like the detail screen.
            body: Consumer(
              builder: (context, ref, _) {
                ref.watch(locationDetailControllerProvider('loc-1'));
                return Center(
                  child: TextButton(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => LocationBulkActionSheet(
                        locationId: 'loc-1',
                        selectedCount: 2,
                        onExport: onExport,
                      ),
                    ),
                    child: const Text('open'),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return stub;
  }

  testWidgets('lists every action as a one-tap tile', (tester) async {
    await pumpSheet(tester);
    expect(find.text('Export selected'), findsNothing);
    for (final label in [
      'Move to location',
      'Add Tags to Items',
      'Remove Tags from Items',
      'Set quantity',
      'Add maintenance entry',
      'Duplicate',
      'Delete',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
  });

  testWidgets('export is offered when a handler is given', (tester) async {
    await pumpSheet(tester, onExport: () {});
    expect(find.text('Export selected'), findsOneWidget);
  });

  testWidgets('Move opens LocationSingleSelectPicker and applies the choice', (
    tester,
  ) async {
    final stub = await pumpSheet(tester);

    await tester.tap(find.text('Move to location'));
    await tester.pumpAndSettle();
    // The picker opens straight away; the seeded "Garage" is listed.
    expect(find.text('Garage'), findsOneWidget);
    await tester.tap(find.text('Garage'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply Bulk Edit').last);
    await tester.pumpAndSettle();

    // Back on the input step with Garage chosen.
    await tester.tap(find.byKey(const Key('bulkApplyButton')));
    await tester.pumpAndSettle();
    expect(stub.lastBulkSetLocationId, 'loc-garage');
    expect(find.text('2 items processed'), findsOneWidget);
  });

  testWidgets('Set quantity validates whole numbers', (tester) async {
    final stub = await pumpSheet(tester);

    await tester.tap(find.text('Set quantity'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('bulkQuantityField')), '-3');
    await tester.pump();
    await tester.tap(find.byKey(const Key('bulkApplyButton')));
    await tester.pump();
    expect(find.text('Enter a whole number of 0 or more.'), findsOneWidget);
    expect(stub.lastQuantity, isNull);

    await tester.enterText(find.byKey(const Key('bulkQuantityField')), '4');
    await tester.pump();
    await tester.tap(find.byKey(const Key('bulkApplyButton')));
    await tester.pumpAndSettle();
    expect(stub.lastQuantity, '4');
  });

  testWidgets('Delete asks for confirmation before deleting', (tester) async {
    final stub = await pumpSheet(tester);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete 2 items?'), findsOneWidget);
    await tester.tap(find.text('Keep'));
    await tester.pumpAndSettle();
    expect(stub.deleteCalls, 0);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(stub.deleteCalls, 1);
  });

  testWidgets('a failed bulk edit keeps the sheet open and says so', (
    tester,
  ) async {
    final stub = await pumpSheet(tester);
    stub.failEdits = true;

    await tester.tap(find.text('Set quantity'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('bulkQuantityField')), '1');
    await tester.pump();
    await tester.tap(find.byKey(const Key('bulkApplyButton')));
    await tester.pumpAndSettle();

    expect(find.text('Bulk action could not be completed.'), findsOneWidget);
    expect(find.byKey(const Key('bulkQuantityField')), findsOneWidget);
  });
}

class _StubController extends LocationDetailController {
  _StubController()
    : super(
        locationId: 'loc-1',
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      );

  String? lastBulkSetLocationId;
  String? lastQuantity;
  int deleteCalls = 0;
  bool failEdits = false;

  BulkOutcome get _editOutcome => failEdits
      ? const BulkOutcome(succeeded: 0, failed: 2)
      : const BulkOutcome(succeeded: 2, failed: 0);

  @override
  Future<BulkOutcome> bulkSetLocation(String locationId) async {
    lastBulkSetLocationId = locationId;
    return _editOutcome;
  }

  @override
  Future<BulkOutcome> bulkSetField(String quantityValue) async {
    lastQuantity = quantityValue;
    return _editOutcome;
  }

  @override
  Future<BulkOutcome> bulkDelete() async {
    deleteCalls++;
    return const BulkOutcome(succeeded: 2, failed: 0);
  }
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: const [
        LocationTreeNode(
          id: 'loc-root',
          name: 'Home',
          recursiveItemCount: 1,
          children: [
            LocationTreeNode(
              id: 'loc-garage',
              name: 'Garage',
              recursiveItemCount: 1,
            ),
          ],
        ),
      ],
      tags: const <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      expandedLocationIds: const <String>{},
      mutationStatus: TaxonomyMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}
