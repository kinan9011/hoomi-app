// Narrow-width / large-text / RTL regression tests for the items list
// partition: the "one letter per line" bug. Every case pumps at 320x640
// logical px with 2x text in German (long words) and Arabic (RTL), asserts
// no layout exception, and checks key labels render on a sane number of
// lines.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/item_tab_permissions.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/conflict_review_providers.dart';
import 'package:hoomi_app/features/items/ui/conflict_review_sheet.dart';
import 'package:hoomi_app/features/items/ui/items_list_screen.dart';
import 'package:hoomi_app/features/items/ui/trash_bin_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_filter_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_table_view.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _ScreenItemsController extends ItemsController {
  _ScreenItemsController(ItemsState initialState)
    : super(repository: _MockItemsRepository(), cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> loadMore() async {}

  @override
  void updateSearch(String value) {}
}

class _ScreenTaxonomyController extends TaxonomyController {
  _ScreenTaxonomyController()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: const [
        LocationTreeNode(
          id: 'location-1',
          name: 'Werkstattregal im Kellerabteil',
          recursiveItemCount: 1,
        ),
      ],
      tags: [
        InventoryTag(
          id: 'tag-1',
          name: 'Beleuchtungszubehör',
          description: '',
          color: '#FFAA00',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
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

final _items = [
  for (var i = 1; i <= 3; i++)
    ItemSummary(
      id: 'item-$i',
      assetId: '000-00$i',
      name: 'Akku-Schlagbohrschrauber mit Zubehörkoffer Nummer $i',
      quantity: 2,
      purchasePrice: 1249.99,
      createdAt: DateTime.utc(2026, 5, i),
      updatedAt: DateTime.utc(2026, 5, i),
      location: const ItemLocationSummary(
        id: 'location-1',
        name: 'Werkstattregal im Kellerabteil',
      ),
    ),
];

ItemsState _state({
  ItemsQuery query = const ItemsQuery(),
  List<ItemSummary>? items,
  ItemsStatus status = ItemsStatus.loaded,
  Set<String> selected = const <String>{},
  ItemsViewMode viewMode = ItemsViewMode.grid,
  int total = 10,
}) => ItemsState(
  query: query,
  items: items ?? _items,
  total: total,
  status: status,
  isRefreshing: false,
  isLoadingMore: false,
  selectedItemIds: selected,
  bulkEditStatus: BulkEditStatus.idle,
  viewMode: viewMode,
);

// Bulk delete / bulk edit / add are gated on `items:*` permissions.
final _allowAllItems = itemTabPermissionsProvider.overrideWith(
  (ref, _) => (view: true, create: true, edit: true, delete: true),
);

const _narrowLocales = [
  MatrixLocale(Locale('de'), 2.0),
  MatrixLocale(Locale('ar'), 2.0),
];

/// Number of visual lines [finder]'s single Text widget wrapped into.
int _lineCount(WidgetTester tester, Finder finder) {
  final paragraph = tester.renderObject<RenderParagraph>(finder);
  final text = paragraph.text.toPlainText();
  final boxes = paragraph.getBoxesForSelection(
    TextSelection(baseOffset: 0, extentOffset: text.length),
  );
  return boxes.map((b) => b.top.round()).toSet().length;
}

/// The test font renders every glyph as a square as wide as the font size,
/// so at 2x text a 288dp row holds only ~10 characters and long labels
/// legitimately wrap. The bug being guarded against is a label squeezed to a
/// sliver of width (1-2 characters per line); 4+ per line is a word wrap.
void _expectSaneLabel(
  WidgetTester tester,
  String label, {
  int minCharsPerLine = 4,
  String? reason,
}) {
  final finder = find.text(label);
  expect(finder, findsWidgets, reason: 'missing "$label" ($reason)');
  for (final element in finder.evaluate()) {
    final lines = _lineCount(tester, find.byWidget(element.widget).first);
    final perLine = label.length / lines;
    expect(
      perLine,
      greaterThanOrEqualTo(minCharsPerLine.clamp(1, label.length)),
      reason: '"$label" wrapped onto $lines lines ($reason)',
    );
  }
}

Future<void> _pumpList(
  WidgetTester tester,
  ItemsState state,
  MatrixLocale locale,
) async {
  await pumpScreenAt(
    tester,
    screenBuilder: () => const ItemsListScreen(),
    overrides: [
      itemsControllerProvider.overrideWith(
        (ref) => _ScreenItemsController(state),
      ),
      taxonomyControllerProvider.overrideWith(
        (ref) => _ScreenTaxonomyController(),
      ),
      _allowAllItems,
    ],
    width: 320,
    height: 640,
    locale: locale,
  );
}

Future<AppLocalizations> _l10n(Locale locale) =>
    AppLocalizations.delegate.load(locale);

Future<void> _pumpInApp(
  WidgetTester tester,
  Widget child,
  MatrixLocale locale, {
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(320, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(locale.textScale)),
          child: child!,
        ),
        home: child,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(
      const BulkEditRequest(
        itemIds: <String>[],
        action: BulkEditAction.delete,
        value: '',
      ),
    );
  });

  for (final locale in _narrowLocales) {
    testWidgets('loaded list with filters at 320dp $locale', (tester) async {
      final l10n = await _l10n(locale.locale);
      await _pumpList(
        tester,
        _state(
          query: const ItemsQuery(
            locationIds: ['location-1'],
            tagIds: ['tag-1'],
            includeArchived: true,
            photoFilter: PhotoFilter.withoutPhoto,
            sort: ItemsSort.valueHigh,
          ),
        ),
        locale,
      );
      expect(tester.takeException(), isNull);
      _expectSaneLabel(tester, l10n.itemsListShown(3), reason: '$locale');
      _expectSaneLabel(tester, l10n.itemsListArchivedChip, reason: '$locale');
      // Filter badge shows the count of active facets.
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('selection bar at 320dp $locale', (tester) async {
      final l10n = await _l10n(locale.locale);
      await _pumpList(tester, _state(selected: const {'item-1'}), locale);
      expect(tester.takeException(), isNull);
      for (final label in [
        l10n.commonClear,
        l10n.itemsListSelectAll,
        l10n.itemsListBulkDelete,
        l10n.itemsListBulkEdit,
      ]) {
        _expectSaneLabel(tester, label, reason: '$locale');
      }
    });

    testWidgets('first-run empty state has a CTA at 320dp $locale', (
      tester,
    ) async {
      final l10n = await _l10n(locale.locale);
      await _pumpList(
        tester,
        _state(items: const [], status: ItemsStatus.empty, total: 0),
        locale,
      );
      expect(tester.takeException(), isNull);
      expect(find.text(l10n.itemsEmptyTitle), findsOneWidget);
      _expectSaneLabel(tester, l10n.itemsListAddFirstItem, reason: '$locale');
    });

    testWidgets('table view at 320dp $locale', (tester) async {
      // The list screen shows rows below 600 px even with table mode
      // persisted, so the narrow table is pumped on its own.
      await _pumpInApp(
        tester,
        Scaffold(
          body: SingleChildScrollView(
            child: ItemsTableView(
              items: _items,
              sort: ItemsSort.newest,
              onSort: (_) {},
              onRowTap: (_) {},
              selectedItemIds: const {'item-2'},
              onToggleSelection: (_) {},
              onSelectAll: (_) {},
            ),
          ),
        ),
        locale,
      );
      expect(tester.takeException(), isNull);
      // Controlled selection: the selected row's checkbox is ticked.
      final checked = tester
          .widgetList<Checkbox>(find.byType(Checkbox))
          .where((c) => c.value == true);
      expect(checked, hasLength(1));
    });

    testWidgets('filter sheet at 320dp $locale', (tester) async {
      final l10n = await _l10n(locale.locale);
      final repository = _MockItemsRepository();
      when(
        () => repository.fetchCustomFieldNames(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => ['Seriennummer des Herstellers']);
      await _pumpInApp(
        tester,
        Scaffold(
          body: ItemsFilterSheet(
            initialQuery: const ItemsQuery(
              customFieldFilters: ['Seriennummer des Herstellers=ABC'],
            ),
            onApply:
                ({
                  required locationIds,
                  required tagIds,
                  required includeArchived,
                  required photoFilter,
                  required pageSize,
                  required negateTags,
                  required customFieldFilters,
                  required itemTypes,
                  required assignedModules,
                }) async {},
          ),
        ),
        locale,
        overrides: [
          itemsRepositoryProvider.overrideWithValue(repository),
          taxonomyControllerProvider.overrideWith(
            (ref) => _ScreenTaxonomyController(),
          ),
        ],
      );
      expect(tester.takeException(), isNull);
      for (final label in [
        l10n.itemsPhotoFilterAny,
        l10n.itemsHasPhotos,
        l10n.itemsWithoutPhotos,
      ]) {
        _expectSaneLabel(tester, label, reason: '$locale');
      }
      await tester.ensureVisible(find.text(l10n.itemsApplyFilters).first);
      await tester.pumpAndSettle();
      _expectSaneLabel(tester, l10n.itemsApplyFilters, reason: '$locale');
      _expectSaneLabel(tester, l10n.itemsListFilterReset, reason: '$locale');
    });

    testWidgets('trash list at 320dp $locale', (tester) async {
      final l10n = await _l10n(locale.locale);
      final repository = _MockItemsRepository();
      when(
        () =>
            repository.fetchTrashItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => TrashItemsResult(
          items: [
            ItemTrashOut(
              id: 'trash-1',
              name: 'Akku-Schlagbohrschrauber mit Zubehörkoffer',
              expiresAt: DateTime.now().add(const Duration(days: 12, hours: 1)),
              location: const ItemLocationSummary(
                id: 'location-1',
                name: 'Werkstattregal im Kellerabteil',
              ),
            ),
          ],
        ),
      );
      await _pumpInApp(
        tester,
        const TrashBinScreen(),
        locale,
        overrides: [itemsRepositoryProvider.overrideWithValue(repository)],
      );
      expect(tester.takeException(), isNull);
      expect(find.widgetWithText(HButton, l10n.trashRestore), findsOneWidget);
      expect(
        find.widgetWithText(HButton, l10n.itemsListTrashEmptyAction),
        findsOneWidget,
      );
      _expectSaneLabel(
        tester,
        'Akku-Schlagbohrschrauber mit Zubehörkoffer',
        reason: '$locale',
      );
    });

    testWidgets('conflict review sheet at 320dp $locale', (tester) async {
      final l10n = await _l10n(locale.locale);
      final summaries = [
        for (final id in ['c1', 'c2'])
          ConflictRecordSummary(
            id: id,
            kind: ConflictKind.serverDeletedLocalEdited,
            entityType: 'item',
            entityId: 'item-$id',
            winner: 'server',
            localSnapshotJson: '{"name":"Werkstattlampe $id"}',
            serverSnapshotJson: null,
            resolvedSnapshotJson: null,
            resolvedAt: DateTime.utc(2026, 10, 1, 12),
            outboxIdempotencyKey: null,
          ),
      ];
      await _pumpInApp(
        tester,
        const Scaffold(body: ConflictReviewSheet()),
        locale,
        overrides: [
          unreviewedConflictsForGroupProvider.overrideWith(
            (ref) async => summaries,
          ),
        ],
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Werkstattlampe c1'), findsOneWidget);
      _expectSaneLabel(
        tester,
        l10n.conflictReviewMarkReviewed,
        reason: '$locale',
      );
      _expectSaneLabel(
        tester,
        l10n.itemsListConflictMarkAll,
        reason: '$locale',
      );
      _expectSaneLabel(
        tester,
        l10n.conflictKindServerDeletedLocalEdited,
        reason: '$locale',
      );
    });
  }

  testWidgets('bulk delete asks for confirmation before deleting', (
    tester,
  ) async {
    final repository = _MockItemsRepository();
    when(
      () => repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const BulkEditResult(updated: 1, requested: 1));
    when(
      () =>
          repository.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async =>
          ItemsPage(page: 1, pageSize: 25, total: 2, items: _items.sublist(1)),
    );
    final controller = _RealController(
      repository,
      _state(selected: const {'item-1'}),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ItemsListScreen(),
      overrides: [
        itemsControllerProvider.overrideWith((ref) => controller),
        taxonomyControllerProvider.overrideWith(
          (ref) => _ScreenTaxonomyController(),
        ),
        _allowAllItems,
      ],
    );

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete 1 item?'), findsOneWidget);
    verifyNever(
      () => repository.bulkEdit(any(), cancelToken: any(named: 'cancelToken')),
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    final sent =
        verify(
              () => repository.bulkEdit(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as BulkEditRequest;
    expect(sent.action, BulkEditAction.delete);
    expect(sent.itemIds, ['item-1']);
    expect(find.text('1 item moved to trash'), findsOneWidget);
    expect(controller.state.selectedItemIds, isEmpty);
  });

  testWidgets('removing the archived chip clears only that facet', (
    tester,
  ) async {
    final controller = _RecordingController(
      _state(query: const ItemsQuery(includeArchived: true, tagIds: ['tag-1'])),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const ItemsListScreen(),
      overrides: [
        itemsControllerProvider.overrideWith((ref) => controller),
        taxonomyControllerProvider.overrideWith(
          (ref) => _ScreenTaxonomyController(),
        ),
      ],
    );
    final chip = find.widgetWithText(InputChip, 'Including archived');
    await tester.tap(
      find.descendant(of: chip, matching: find.byIcon(Icons.clear)),
    );
    await tester.pump();
    expect(controller.lastIncludeArchived, isFalse);
    expect(controller.clearFiltersCalled, isFalse);
  });
}

class _RecordingController extends _ScreenItemsController {
  _RecordingController(super.initialState);

  bool? lastIncludeArchived;
  bool clearFiltersCalled = false;

  @override
  Future<void> applyFilters({
    List<String>? locationIds,
    List<String>? tagIds,
    bool? includeArchived,
    PhotoFilter? photoFilter,
    int? pageSize,
    bool? negateTags,
    List<String>? customFieldFilters,
    List<String>? itemTypes,
    List<String>? assignedModules,
  }) async {
    lastIncludeArchived = includeArchived;
  }

  @override
  Future<void> clearFilters() async {
    clearFiltersCalled = true;
  }
}

class _RealController extends ItemsController {
  _RealController(ItemsRepository repository, ItemsState initialState)
    : super(repository: repository, cancelToken: CancelToken()) {
    state = initialState;
  }
}
