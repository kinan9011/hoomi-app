import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/tags/ui/widgets/tag_board_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _TagBoardController extends TaxonomyController {
  _TagBoardController({required TaxonomyState initialState})
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

void main() {
  Future<void> pumpBoard(WidgetTester tester, TaxonomyState state) async {
    final controller = _TagBoardController(initialState: state);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => controller),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: TagBoardSection()),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('empty state shows Create First Tag', (tester) async {
    await pumpBoard(
      tester,
      const TaxonomyState(
        locationTree: <LocationTreeNode>[],
        tags: <InventoryTag>[],
        locationsStatus: TaxonomyLoadStatus.empty,
        tagsStatus: TaxonomyLoadStatus.empty,
        isRefreshing: false,
        mutationStatus: TaxonomyMutationStatus.idle,
        expandedLocationIds: <String>{},
      ),
    );

    expect(find.text('Create First Tag'), findsOneWidget);
  });

  testWidgets('board renders chips and inline editor affordance', (
    tester,
  ) async {
    await pumpBoard(
      tester,
      TaxonomyState(
        locationTree: const <LocationTreeNode>[],
        tags: [
          InventoryTag(
            id: 'tag-1',
            name: 'Lighting',
            description: '',
            color: '#FFAA00',
            itemCount: 2,
            createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
          ),
        ],
        locationsStatus: TaxonomyLoadStatus.empty,
        tagsStatus: TaxonomyLoadStatus.loaded,
        isRefreshing: false,
        mutationStatus: TaxonomyMutationStatus.idle,
        expandedLocationIds: const <String>{},
      ),
    );

    expect(find.byType(Wrap), findsOneWidget);
    expect(find.textContaining('Lighting'), findsOneWidget);

    await tester.tap(find.text('Create Tag'));
    await tester.pump();
    expect(find.text('New Tag'), findsOneWidget);
  });

  testWidgets('invalid hex shows inline error', (tester) async {
    await pumpBoard(
      tester,
      const TaxonomyState(
        locationTree: <LocationTreeNode>[],
        tags: <InventoryTag>[],
        locationsStatus: TaxonomyLoadStatus.empty,
        tagsStatus: TaxonomyLoadStatus.empty,
        isRefreshing: false,
        mutationStatus: TaxonomyMutationStatus.idle,
        expandedLocationIds: <String>{},
      ),
    );

    await tester.tap(find.text('Create First Tag'));
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Tag Name'), 'Tools');
    await tester.enterText(
      find.widgetWithText(TextField, 'Custom Hex Color'),
      'bad',
    );
    await tester.tap(find.text('Create Tag').last);
    await tester.pump();

    expect(find.text('Invalid hex'), findsOneWidget);
  });
}
