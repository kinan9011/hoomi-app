import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_form_screen.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _TestItemFormController extends ItemFormController {
  _TestItemFormController({
    required super.args,
    required ItemFormState initialState,
  }) : super(repository: _FakeItemsRepository()) {
    state = initialState;
  }

  @override
  Future<void> load() async {}
}

class _TestTaxonomyController extends TaxonomyController {
  _TestTaxonomyController()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
      ) {
    state = TaxonomyState(
      locationTree: const [LocationTreeNode(id: 'loc-1', name: 'Garage')],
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
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

void main() {
  Future<void> pumpForm(
    WidgetTester tester, {
    required ItemFormArgs args,
    required ItemFormState state,
  }) async {
    final controller = _TestItemFormController(args: args, initialState: state);
    final taxonomyController = _TestTaxonomyController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemFormControllerProvider(args).overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ItemFormScreen(args: args),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('create mode renders single-scroll form shell', (tester) async {
    const args = ItemFormArgs.create();
    await pumpForm(
      tester,
      args: args,
      state: ItemFormState.initial(args).copyWith(status: ItemFormStatus.ready),
    );

    expect(find.text('Create Item'), findsWidgets);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(find.text('Location'), findsOneWidget);
  });

  testWidgets('validation messages render inline', (tester) async {
    const args = ItemFormArgs.create();
    await pumpForm(
      tester,
      args: args,
      state: ItemFormState.initial(args).copyWith(
        status: ItemFormStatus.ready,
        validationErrors: const ItemFormValidationErrors(
          name: ItemFormValidationError.requiredName,
          locationId: ItemFormValidationError.requiredLocation,
          quantity: ItemFormValidationError.requiredQuantity,
          value: ItemFormValidationError.requiredValue,
        ),
      ),
    );

    expect(find.text('Enter an item name before saving.'), findsOneWidget);
    expect(
      find.text('Choose a location before saving this item.'),
      findsOneWidget,
    );
    expect(
      find.text('Enter a quantity before saving this item.'),
      findsOneWidget,
    );
    expect(find.text('Enter a value before saving this item.'), findsOneWidget);
  });

  testWidgets('edit mode renders save title and queued media warning', (
    tester,
  ) async {
    const args = ItemFormArgs.edit('item-1');
    await pumpForm(
      tester,
      args: args,
      state: ItemFormState.initial(args).copyWith(
        status: ItemFormStatus.ready,
        itemId: 'item-1',
        name: 'Workshop Lamp',
        locationId: 'loc-1',
        quantityText: '2',
        valueText: '45.5',
        queuedMedia: const [
          ItemMediaUploadDraft(
            name: 'photo.jpg',
            filePath: '/tmp/photo.jpg',
            type: 'photo',
            primary: true,
          ),
        ],
      ),
    );

    expect(find.text('Edit Item'), findsOneWidget);
    expect(find.text('Save Item Changes'), findsOneWidget);
    expect(find.text('Save the item to upload queued media.'), findsOneWidget);
    expect(find.text('Purchase'), findsOneWidget);
    expect(find.text('Warranty'), findsOneWidget);
  });
}
