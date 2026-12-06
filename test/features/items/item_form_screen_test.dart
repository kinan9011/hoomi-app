import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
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
    this.saveError,
  }) : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = initialState;
  }

  /// When set, [save] fails with this error instead of calling the server.
  final Object? saveError;

  @override
  Future<void> load() async {}

  @override
  Future<void> save({
    String locale = 'en',
    bool skipDuplicateCheck = false,
  }) async {
    if (saveError == null) {
      return super.save(locale: locale, skipDuplicateCheck: skipDuplicateCheck);
    }
    state = state.copyWith(status: ItemFormStatus.failure, error: saveError);
  }
}

class _TestTaxonomyController extends TaxonomyController {
  _TestTaxonomyController()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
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
    Object? saveError,
  }) async {
    final controller = _TestItemFormController(
      args: args,
      initialState: state,
      saveError: saveError,
    );
    final taxonomyController = _TestTaxonomyController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemFormControllerProvider(args).overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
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

    expect(find.text('New item'), findsWidgets);
    expect(
      find.byWidgetPredicate(
        (w) => w is SingleChildScrollView && w.scrollDirection == Axis.vertical,
      ),
      findsOneWidget,
    );
    expect(find.text('Which room?'), findsOneWidget);
  });

  testWidgets('validation messages render inline', (tester) async {
    const args = ItemFormArgs.create();
    await pumpForm(
      tester,
      args: args,
      state: ItemFormState.initial(args).copyWith(
        status: ItemFormStatus.ready,
        validationErrors: const ItemFormValidationErrors({
          ItemFormField.name: ItemFormValidationError.requiredName,
          ItemFormField.location: ItemFormValidationError.requiredLocation,
          ItemFormField.quantity: ItemFormValidationError.requiredQuantity,
          ItemFormField.value: ItemFormValidationError.invalidNumber,
        }),
      ),
    );

    expect(find.text('Please give it a name'), findsOneWidget);
    expect(
      find.text('Choose a location before saving this item.'),
      findsOneWidget,
    );
    expect(
      find.text('Enter a quantity before saving this item.'),
      findsOneWidget,
    );
    expect(find.text('Enter a valid number of 0 or more.'), findsOneWidget);
  });

  testWidgets('edit mode renders save title and attachment section', (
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
      ),
    );

    expect(find.text('Edit item'), findsOneWidget);
    expect(find.text('Save Item Changes'), findsOneWidget);
    // ItemFormAttachmentSection renders an "Attachments" header
    expect(find.text('Attachments'), findsWidgets);
    expect(find.text('Purchase'), findsOneWidget);
    expect(find.text('Warranty'), findsOneWidget);
  });

  testWidgets('a 422 parentId says the parent sits below this item (IT14)', (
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
      ),
      saveError: const ValidationException(
        message: 'Validation Error',
        fieldErrors: {
          'parentId': ['an item cannot be its own parent'],
        },
      ),
    );

    await tester.tap(find.text('Save'));
    await tester.pump();

    expect(
      find.text(
        lookupAppLocalizations(const Locale('en')).itemFormParentIsDescendant,
      ),
      findsOneWidget,
    );
  });
}
