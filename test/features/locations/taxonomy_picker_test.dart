import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/taxonomy_picker.dart';
import 'package:hoomi_app/features/locations/ui/widgets/taxonomy_picker_field.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _PickerHarnessController extends TaxonomyController {
  _PickerHarnessController()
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
          recursiveItemCount: 3,
          children: [
            LocationTreeNode(
              id: 'loc-garage',
              name: 'Garage',
              recursiveItemCount: 1,
            ),
          ],
        ),
      ],
      tags: [
        InventoryTag(
          id: 'tag-1',
          name: 'Lighting',
          description: '',
          color: '#FFAA00',
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      ],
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

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<void> pumpPicker(WidgetTester tester, Widget child) async {
    final controller = _PickerHarnessController();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => controller),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: child),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('LocationMultiSelectPicker supports search and selected ids', (
    tester,
  ) async {
    List<String>? applied;

    await pumpPicker(
      tester,
      LocationMultiSelectPicker(
        initialSelectedIds: const ['loc-root'],
        onApply: (ids) => applied = ids,
      ),
    );

    expect(find.text('Select locations'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Garage'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'garage');
    await tester.pumpAndSettle();
    expect(find.text('Garage'), findsOneWidget);

    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(applied, contains('loc-root'));
  });

  testWidgets('TagMultiSelectPicker applies selected tag ids', (tester) async {
    List<String>? applied;

    await pumpPicker(
      tester,
      TagMultiSelectPicker(
        initialSelectedIds: const [],
        onApply: (ids) => applied = ids,
      ),
    );

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    expect(applied, ['tag-1']);
  });

  testWidgets(
    'TaxonomyPickerField renders removable chips and stale fallback',
    (tester) async {
      String? removedId;

      await pumpPicker(
        tester,
        TaxonomyPickerField(
          label: 'Locations',
          selectedItems: const [
            TaxonomyPickerSelection(id: 'loc-root', label: 'Home'),
            TaxonomyPickerSelection(
              id: 'loc-stale',
              label: 'loc-stale',
              isStale: true,
            ),
          ],
          onOpenPicker: () {},
          onRemove: (id) => removedId = id,
        ),
      );

      expect(find.byType(InputChip), findsNWidgets(2));
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('loc-stale'), findsOneWidget);
      expect(find.text('Select'), findsOneWidget);

      final firstChip = tester.widget<InputChip>(find.byType(InputChip).first);
      firstChip.onDeleted!.call();
      await tester.pump();
      expect(removedId, 'loc-root');
    },
  );
}
