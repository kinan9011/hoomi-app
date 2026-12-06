import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/items/data/item_form_controller.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_form_screen.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

final l10n = lookupAppLocalizations(const Locale('en'));
final _t = DateTime.parse('2026-05-01T08:30:00.000Z');

class _SpyItemsRepository extends ItemsRepository {
  _SpyItemsRepository() : super(Dio());

  int creates = 0;

  @override
  Future<ItemSummary> createItem(
    ItemCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    creates++;
    throw StateError('createItem must not be called');
  }
}

class _TestItemFormController extends ItemFormController {
  _TestItemFormController({
    required super.args,
    required ItemFormState initialState,
    required super.repository,
    this.duplicates,
    this.saveAs,
  }) : super(cancelToken: CancelToken()) {
    state = initialState;
  }

  /// When set, [save] reports these possible duplicates instead of saving.
  final List<ItemDuplicateMatch>? duplicates;

  /// When set, [save] ends in this state instead of calling the server.
  final ItemFormState Function(ItemFormState state)? saveAs;
  int saves = 0;
  int undos = 0;

  /// Drives the state the way the real controller would.
  void emit(ItemFormState Function(ItemFormState state) next) =>
      state = next(state);

  @override
  Future<void> load() async {}

  @override
  void undoOcrFill() {
    undos++;
    super.undoOcrFill();
  }

  @override
  Future<void> save({
    String locale = 'en',
    bool skipDuplicateCheck = false,
  }) async {
    saves++;
    if (saveAs != null) {
      state = saveAs!(state);
      return;
    }
    if (duplicates != null && !skipDuplicateCheck) {
      state = state.copyWith(
        status: ItemFormStatus.failure,
        duplicateMatches: duplicates,
      );
      return;
    }
    return super.save(locale: locale, skipDuplicateCheck: skipDuplicateCheck);
  }
}

/// Six levels: Kitchen › Pantry shelf › Box › Bag › Pouch › Envelope.
const _tree = [
  LocationTreeNode(
    id: 'kitchen',
    name: 'Kitchen',
    children: [
      LocationTreeNode(id: 'counter', name: 'Counter'),
      LocationTreeNode(
        id: 'shelf',
        name: 'Pantry shelf',
        children: [
          LocationTreeNode(
            id: 'box',
            name: 'Box',
            children: [
              LocationTreeNode(
                id: 'bag',
                name: 'Bag',
                children: [
                  LocationTreeNode(
                    id: 'pouch',
                    name: 'Pouch',
                    children: [
                      LocationTreeNode(id: 'envelope', name: 'Envelope'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  LocationTreeNode(id: 'garage', name: 'Garage'),
];

Map<String, String> _parents(List<LocationTreeNode> nodes, [String? parent]) {
  final out = <String, String>{};
  for (final n in nodes) {
    if (parent != null) out[n.id] = parent;
    out.addAll(_parents(n.children, n.id));
  }
  return out;
}

class _TestTaxonomyController extends TaxonomyController {
  _TestTaxonomyController()
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: _tree,
      parentOfId: _parents(_tree),
      tags: [
        InventoryTag(
          id: 'tag-1',
          name: 'Lighting',
          description: '',
          color: '#FFAA00',
          createdAt: _t,
          updatedAt: _t,
        ),
      ],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
    );
  }

  LocationCreateInput? created;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<bool> createLocation(
    LocationCreateInput input, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
  }) async {
    created = input;
    final child = LocationTreeNode(id: 'new-spot', name: input.name);
    final tree = [
      for (final n in state.locationTree)
        n.id == input.parentId
            ? n.copyWith(children: [...n.children, child])
            : n,
    ];
    state = state.copyWith(locationTree: tree, parentOfId: _parents(tree));
    return true;
  }
}

class _NoopItemsController extends ItemsController {
  _NoopItemsController()
    : super(repository: ItemsRepository(Dio()), cancelToken: CancelToken());

  @override
  Future<void> refreshAfterItemMutation() async {}
}

class _NoopDashboardController extends DashboardController {
  _NoopDashboardController()
    : super(repository: DashboardRepository(Dio()), cancelToken: CancelToken());

  @override
  Future<void> refresh() async {}
}

class _Harness {
  _Harness(this.controller, this.taxonomy, this.repository);
  final _TestItemFormController controller;
  final _TestTaxonomyController taxonomy;
  final _SpyItemsRepository repository;
}

Future<_Harness> _pump(
  WidgetTester tester, {
  required ItemFormArgs args,
  ItemFormState Function(ItemFormState initial)? state,
  List<ItemDuplicateMatch>? duplicates,
  ItemFormState Function(ItemFormState state)? saveAs,
  bool pushed = false,
  bool routed = false,
  Set<String> modules = const {'food'},
}) async {
  tester.view.physicalSize = const Size(420, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final repository = _SpyItemsRepository();
  final initial = ItemFormState.initial(
    args,
  ).copyWith(status: ItemFormStatus.ready);
  final controller = _TestItemFormController(
    args: args,
    initialState: state?.call(initial) ?? initial,
    repository: repository,
    duplicates: duplicates,
    saveAs: saveAs,
  );
  final taxonomy = _TestTaxonomyController();
  final form = ItemFormScreen(args: args);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemFormControllerProvider(args).overrideWith((ref) => controller),
        taxonomyControllerProvider.overrideWith((ref) => taxonomy),
        currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
        permittedModulesProvider.overrideWithValue(modules),
        itemsControllerProvider.overrideWith((ref) => _NoopItemsController()),
        dashboardControllerProvider.overrideWith(
          (ref) => _NoopDashboardController(),
        ),
      ],
      child: routed
          ? MaterialApp.router(
              theme: ThemeData.light().copyWith(
                extensions: [HoomiColors.light],
              ),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: GoRouter(
                initialLocation: '/items/new',
                routes: [
                  GoRoute(
                    path: '/items',
                    builder: (_, _) => const Scaffold(body: Text('items list')),
                    routes: [
                      GoRoute(path: 'new', builder: (_, _) => form),
                      GoRoute(
                        path: ':id',
                        builder: (_, _) =>
                            const Scaffold(body: Text('item detail')),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : MaterialApp(
              theme: ThemeData.light().copyWith(
                extensions: [HoomiColors.light],
              ),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: pushed
                  ? Builder(
                      builder: (context) => Scaffold(
                        body: TextButton(
                          onPressed: () => Navigator.of(
                            context,
                          ).push(MaterialPageRoute<void>(builder: (_) => form)),
                          child: const Text('open'),
                        ),
                      ),
                    )
                  : form,
            ),
    ),
  );
  await tester.pumpAndSettle();
  if (pushed) {
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }
  return _Harness(controller, taxonomy, repository);
}

Future<void> _tapText(WidgetTester tester, String text) async {
  final finder = find.text(text).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  group('keep-list (DESIGN_HANDOFF.md:760-782)', () {
    testWidgets('top bar has close, title and Save; bottom has Save item', (
      tester,
    ) async {
      const args = ItemFormArgs.create();
      await _pump(tester, args: args);

      expect(find.byTooltip(l10n.commonClose), findsOneWidget);
      expect(find.text(l10n.itemFormTitleNew), findsOneWidget);
      expect(find.text(l10n.commonSave), findsOneWidget);
      expect(find.byKey(const ValueKey('item-form-save')), findsOneWidget);
      expect(find.text(l10n.itemFormSaveItem), findsOneWidget);
    });

    testWidgets('close with unsaved changes asks before discarding', (
      tester,
    ) async {
      const args = ItemFormArgs.create();
      await _pump(tester, args: args, pushed: true);

      await tester.enterText(find.byType(TextFormField).first, 'Drill');
      await tester.pump();
      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemFormDiscardTitle), findsOneWidget);
      await tester.tap(find.text(l10n.itemFormKeepEditing));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemFormTitleNew), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.itemFormDiscardAction));
      await tester.pumpAndSettle();
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('possible duplicate dialog offers Save anyway', (tester) async {
      const args = ItemFormArgs.create();
      final h = await _pump(
        tester,
        args: args,
        state: (s) => s.copyWith(name: 'Drill', locationId: 'garage'),
        duplicates: const [ItemDuplicateMatch(id: 'item-9', name: 'Drill')],
      );

      await tester.tap(find.text(l10n.commonSave));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemFormDuplicateTitle), findsOneWidget);
      expect(find.text(l10n.itemFormDuplicateSaveAnyway), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(h.controller.saves, 1);
    });

    testWidgets('photo area, Take photo and Scan barcode are offered', (
      tester,
    ) async {
      const args = ItemFormArgs.create();
      await _pump(tester, args: args);

      expect(find.text(l10n.itemFormPhotoPlaceholder), findsOneWidget);
      expect(find.text(l10n.itemFormTakePhoto), findsOneWidget);
      expect(find.text(l10n.scanBarcode), findsOneWidget);
    });

    testWidgets('Other place… opens the location picker', (tester) async {
      const args = ItemFormArgs.create();
      await _pump(tester, args: args);

      await _tapText(tester, l10n.itemFormOtherPlace);
      expect(find.text(l10n.taxonomyPickerSelectLocation), findsOneWidget);
    });

    testWidgets('More details keeps every section and action', (tester) async {
      const args = ItemFormArgs.create();
      await _pump(tester, args: args);

      expect(find.text(l10n.itemFormMoreDetails), findsOneWidget);
      for (final title in [
        l10n.itemFormConditionLabel,
        l10n.itemFormTypeLabel,
        l10n.itemFormDescriptionLabel,
        l10n.itemFormTagsLabel,
        l10n.itemFormParentItemLabel,
        l10n.itemFormSectionIdentification,
        l10n.attachmentsSection,
        l10n.purchaseSection,
        l10n.warrantySection,
        l10n.insuranceSection,
        l10n.itemFormSoldDetailsSection,
        l10n.customFieldsSection,
        l10n.itemFormNotesLabel,
        l10n.itemFormStatusSection,
      ]) {
        expect(find.text(title), findsWidgets, reason: title);
      }

      // Condition chips.
      await _tapText(tester, l10n.itemFormConditionLabel);
      for (final c in [
        l10n.itemConditionNew,
        l10n.itemConditionGood,
        l10n.itemConditionFair,
        l10n.itemConditionPoor,
      ]) {
        expect(find.text(c), findsOneWidget);
      }
      // Item type chips + low-stock threshold for consumables.
      await _tapText(tester, l10n.itemFormTypeLabel);
      await _tapText(tester, l10n.itemFormTypeConsumable);
      expect(find.text(l10n.itemFormLowStockThresholdLabel), findsOneWidget);
      // Tags picker.
      await _tapText(tester, l10n.itemFormTagsLabel);
      expect(find.text(l10n.itemFormNoTagsSelected), findsOneWidget);
      // Parent item picker row.
      await _tapText(tester, l10n.itemFormParentItemLabel);
      expect(find.text(l10n.itemFormParentItemHint), findsOneWidget);
      // Identification fields.
      await _tapText(tester, l10n.itemFormSectionIdentification);
      expect(find.text(l10n.itemFormAssetIdLabel), findsOneWidget);
      expect(find.text(l10n.itemFormBarcodeLabel), findsOneWidget);
      // Attachments: Add attachment opens the category sheet.
      await _tapText(tester, l10n.itemFormAddAttachment);
      expect(find.text(l10n.attachmentCategoryReceipt), findsOneWidget);
    });

    testWidgets('locked parent shows the sub-item banner', (tester) async {
      const args = ItemFormArgs.create(parentId: 'p-1', parentName: 'Toolbox');
      await _pump(tester, args: args);

      expect(find.text(l10n.itemFormLockedParentBanner('Toolbox')), findsOne);
    });
  });

  testWidgets('room chip then spot chip sets location', (tester) async {
    const args = ItemFormArgs.create();
    final h = await _pump(tester, args: args);

    expect(find.text(l10n.itemFormWhichRoom), findsOneWidget);
    await _tapText(tester, 'Kitchen');
    expect(h.controller.state.locationId, 'kitchen');
    expect(find.text(l10n.itemFormWhereInRoom('Kitchen')), findsOneWidget);
    // Only direct children of the room.
    expect(find.text('Counter'), findsOneWidget);
    expect(find.text('Pantry shelf'), findsOneWidget);
    expect(find.text('Box'), findsNothing);

    await _tapText(tester, 'Pantry shelf');
    expect(h.controller.state.locationId, 'shelf');

    // A place six levels deep stays visible, not silently dropped.
    h.controller.updateForm(locationId: 'envelope');
    await tester.pumpAndSettle();
    expect(find.text('Envelope'), findsOneWidget);
    expect(find.text(l10n.itemFormWhereInRoom('Kitchen')), findsOneWidget);
  });

  testWidgets('New spot creates child location', (tester) async {
    const args = ItemFormArgs.create();
    final h = await _pump(tester, args: args);

    await _tapText(tester, 'Garage');
    await _tapText(tester, l10n.itemFormNewSpot);

    await tester.enterText(
      find
          .descendant(
            of: find.byType(BottomSheet),
            matching: find.byType(TextField),
          )
          .first,
      'Workbench',
    );
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pumpAndSettle();

    expect(h.taxonomy.created?.parentId, 'garage');
    expect(h.controller.state.locationId, 'new-spot');
    expect(find.text('Workbench'), findsOneWidget);
  });

  testWidgets('empty name shows error and does not save', (tester) async {
    const args = ItemFormArgs.create();
    final h = await _pump(
      tester,
      args: args,
      state: (s) => s.copyWith(locationId: 'garage'),
    );

    final save = find.byKey(const ValueKey('item-form-save'));
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(find.text(l10n.itemFormNameRequired), findsOneWidget);
    expect(h.repository.creates, 0);
    expect(h.controller.state.savedItemId, isNull);
    expect(find.text(l10n.itemFormTitleNew), findsOneWidget);
  });

  testWidgets('More details header shows filled count', (tester) async {
    const args = ItemFormArgs.create();
    final h = await _pump(tester, args: args);

    expect(find.text(l10n.itemFormFilledCount(1)), findsNothing);

    h.controller.updateForm(
      serialNumber: 'SN-1',
      manufacturer: 'Bosch',
      notes: 'Keep dry',
    );
    await tester.pumpAndSettle();

    // Header total, plus one badge per section.
    expect(find.text(l10n.itemFormFilledCount(3)), findsOneWidget);
    expect(find.text(l10n.itemFormFilledCount(2)), findsOneWidget);
    expect(find.text(l10n.itemFormFilledCount(1)), findsOneWidget);
  });

  testWidgets('edit mode prefills all sections', (tester) async {
    const args = ItemFormArgs.edit('item-1');
    await _pump(
      tester,
      args: args,
      state: (s) => s.copyWith(
        itemId: 'item-1',
        name: 'Workshop Lamp',
        locationId: 'counter',
        quantityText: '3',
        valueText: '45.5',
        condition: 'good',
        itemType: 'consumable',
        lowStockThresholdText: '2',
        description: 'Clamp lamp',
        tagIds: const ['tag-1'],
        parentId: 'p-2',
        parentName: 'Workbench kit',
        assetId: '000-123',
        barcode: '4006381333931',
        serialNumber: 'SN-77',
        modelNumber: 'L-200',
        manufacturer: 'Lumo',
        purchaseFrom: 'Hardware store',
        warrantyDetails: 'Two years',
        insured: true,
        insuranceProvider: 'Allianz',
        soldTo: 'Neighbour',
        customFields: const [
          ItemCustomField(type: 'text', name: 'Bulb', textValue: 'E27'),
        ],
        notes: 'Flickers sometimes',
        archived: true,
        savedAttachments: [
          ItemAttachment(
            id: 'att-1',
            createdAt: _t,
            updatedAt: _t,
            type: 'manual',
            path: '/m',
            title: 'Manual.pdf',
            mimeType: 'application/pdf',
          ),
        ],
      ),
    );

    expect(find.text(l10n.itemFormTitleEditItem), findsOneWidget);
    expect(find.text(l10n.saveItemChanges), findsOneWidget);
    for (final value in [
      'Workshop Lamp',
      '3',
      '45.5',
      'Clamp lamp',
      '2',
      'Lighting',
      'Workbench kit',
      '000-123',
      '4006381333931',
      'SN-77',
      'L-200',
      'Lumo',
      'Manual.pdf',
      'Hardware store',
      'Two years',
      'Allianz',
      'Neighbour',
      'Bulb',
      'Flickers sometimes',
    ]) {
      expect(find.text(value), findsWidgets, reason: value);
    }
    // Room + spot chips selected from the saved location.
    expect(find.text(l10n.itemFormWhereInRoom('Kitchen')), findsOneWidget);
    bool chipSelected(String label) =>
        tester.widget<HChip>(find.widgetWithText(HChip, label)).selected;
    expect(chipSelected(l10n.itemConditionGood), isTrue);
    expect(chipSelected(l10n.itemFormTypeConsumable), isTrue);
    expect(chipSelected('Kitchen'), isTrue);
    expect(chipSelected('Counter'), isTrue);
    expect(
      tester
          .widget<SwitchListTile>(
            find.widgetWithText(SwitchListTile, l10n.itemFormArchivedLabel),
          )
          .value,
      isTrue,
    );
  });

  testWidgets('typing after a failed save keeps focus in the field', (
    tester,
  ) async {
    const args = ItemFormArgs.create();
    final h = await _pump(
      tester,
      args: args,
      state: (s) => s.copyWith(
        name: 'Rice',
        locationId: 'garage',
        itemType: 'consumable',
        lowStockThresholdText: '5',
      ),
    );
    // What a failed save leaves behind.
    h.controller.emit(
      (s) => s.copyWith(
        validationErrors: const ItemFormValidationErrors({
          ItemFormField.lowStockThreshold:
              ItemFormValidationError.invalidWholeNumber,
        }),
      ),
    );
    await tester.pumpAndSettle();

    final field = find.widgetWithText(
      TextFormField,
      l10n.itemFormLowStockThresholdLabel,
    );
    await tester.ensureVisible(field);
    await tester.tap(field);
    await tester.pump();
    State<StatefulWidget> section() => tester.state(
      find.ancestor(of: field, matching: find.byType(ExpansionTile)),
    );
    final before = section();
    await tester.enterText(field, '7');
    await tester.pumpAndSettle();

    // The section was not remounted when its error cleared.
    expect(section(), same(before));

    expect(h.controller.state.validationErrors.hasAny, isFalse);
    final editable = tester.widget<EditableText>(
      find.descendant(of: field, matching: find.byType(EditableText)),
    );
    expect(editable.focusNode.hasFocus, isTrue);
  });

  testWidgets('a collapsed section re-opens when it gets an error', (
    tester,
  ) async {
    const args = ItemFormArgs.create();
    final h = await _pump(tester, args: args);
    expect(find.text(l10n.itemFormAssetIdLabel), findsNothing);

    h.controller.emit(
      (s) => s.copyWith(
        validationErrors: const ItemFormValidationErrors({
          ItemFormField.assetId: ItemFormValidationError.invalidAssetId,
        }),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(l10n.itemFormAssetIdLabel), findsOneWidget);
  });

  testWidgets('receipt OCR banner offers Undo and Dismiss', (tester) async {
    const args = ItemFormArgs.create();
    final h = await _pump(tester, args: args);

    h.controller.emit(
      (s) => s.copyWith(ocrSuccessResult: const OcrReceiptResult(vendor: 'A')),
    );
    await tester.pumpAndSettle();
    expect(find.text(l10n.ocrSuccessBannerText), findsOneWidget);
    await tester.tap(find.text(l10n.ocrSuccessBannerUndo));
    await tester.pumpAndSettle();
    expect(h.controller.undos, 1);
    expect(find.text(l10n.ocrSuccessBannerText), findsNothing);

    h.controller.emit(
      (s) => s.copyWith(ocrSuccessResult: const OcrReceiptResult(vendor: 'B')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.ocrSuccessBannerDismiss));
    await tester.pumpAndSettle();
    expect(find.text(l10n.ocrSuccessBannerText), findsNothing);
    expect(h.controller.state.ocrSuccessResult, isNull);

    h.controller.emit((s) => s.copyWith(ocrFailed: true));
    await tester.pumpAndSettle();
    expect(find.text(l10n.ocrFailureSnackbar), findsOneWidget);
    // Let the banners' 8 s auto-hide timers run out.
    await tester.pump(const Duration(seconds: 9));
  });

  testWidgets('partial media failure shows the warning and Retry saves again', (
    tester,
  ) async {
    const draft = ItemMediaUploadDraft(
      name: 'lamp.jpg',
      filePath: '',
      type: 'photo',
      draftId: 'd1',
    );
    const args = ItemFormArgs.create();
    final h = await _pump(
      tester,
      args: args,
      state: (s) => s.copyWith(
        name: 'Lamp',
        locationId: 'garage',
        queuedMediaByCategory: const {
          'photo': [draft],
        },
      ),
      saveAs: (s) => s.copyWith(
        status: ItemFormStatus.success,
        itemId: 'item-1',
        savedItemId: 'item-1',
        hasPartialMediaFailure: true,
        failedMedia: const [draft],
      ),
    );

    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    expect(find.text(l10n.itemPartialMediaFailure), findsOneWidget);
    expect(find.text(l10n.itemFormMediaFailed), findsOneWidget);

    await tester.tap(find.text(l10n.itemFormSaveRetry));
    await tester.pumpAndSettle();
    expect(h.controller.saves, 2);

    // The failed photo row retries too.
    await tester.tap(find.byTooltip(l10n.attachmentUploadFailedHint));
    await tester.pumpAndSettle();
    expect(h.controller.saves, 3);
  });

  testWidgets('offline create says Saved offline and returns to the list', (
    tester,
  ) async {
    const args = ItemFormArgs.create();
    await _pump(
      tester,
      args: args,
      routed: true,
      state: (s) => s.copyWith(name: 'Lamp', locationId: 'garage'),
      saveAs: (s) => s.copyWith(
        status: ItemFormStatus.success,
        savedItemId: 'offline-1',
        offlineCreateQueued: true,
      ),
    );

    await tester.tap(find.text(l10n.commonSave));
    await tester.pumpAndSettle();
    expect(find.text(l10n.itemFormSavedOfflinePartial), findsOneWidget);
    expect(find.text('items list'), findsOneWidget);
  });

  testWidgets('Scan barcode is hidden when the pantry module is off', (
    tester,
  ) async {
    const args = ItemFormArgs.create();
    await _pump(tester, args: args, modules: const {});
    expect(find.text(l10n.scanBarcode), findsNothing);
    expect(find.text(l10n.itemFormTakePhoto), findsOneWidget);
  });

  testWidgets('name and description keep an accessible name when filled', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    const args = ItemFormArgs.create();
    await _pump(
      tester,
      args: args,
      state: (s) => s.copyWith(name: 'Drill', description: 'Cordless'),
    );
    expect(find.bySemanticsLabel(RegExp(l10n.itemNameLabel)), findsWidgets);
    await _tapText(tester, l10n.itemFormDescriptionLabel);
    expect(
      find.bySemanticsLabel(RegExp(l10n.itemFormDescriptionLabel)),
      findsWidgets,
    );
    // The photo area is not a second "Take photo" button.
    expect(
      find.bySemanticsLabel(l10n.itemFormPhotoPlaceholder),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('/items/new passes parentId and locationId to the form', (
    tester,
  ) async {
    const args = ItemFormArgs.create(
      parentId: 'p-1',
      initialLocationId: 'shelf',
    );
    // The real initial state: the preset location is seeded there.
    final controller = _TestItemFormController(
      args: args,
      initialState: ItemFormState.initial(
        args,
      ).copyWith(status: ItemFormStatus.ready),
      repository: _SpyItemsRepository(),
    );
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemFormControllerProvider(args).overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith(
            (ref) => _TestTaxonomyController(),
          ),
          currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
          permittedModulesProvider.overrideWithValue(const {}),
        ],
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: GoRouter(
            initialLocation: '/items/new?parentId=p-1&locationId=shelf',
            routes: [
              GoRoute(
                path: '/items/new',
                builder: screenFactories['itemsNew']!,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final screen = tester.widget<ItemFormScreen>(find.byType(ItemFormScreen));
    expect(screen.args, args);
    expect(controller.state.locationId, 'shelf');
    expect(controller.hasUnsavedChanges, isFalse);
    bool chipSelected(String label) =>
        tester.widget<HChip>(find.widgetWithText(HChip, label)).selected;
    expect(chipSelected('Kitchen'), isTrue);
    expect(chipSelected('Pantry shelf'), isTrue);
    expect(find.text(l10n.itemFormLockedParentBanner('p-1')), findsOneWidget);
  });
}
