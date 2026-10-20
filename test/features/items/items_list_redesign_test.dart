// Wave 7 items list: keep-list (every action from DESIGN_HANDOFF.md:687-724
// stays reachable) plus the glass redesign's new behaviour.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_tab_permissions.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/conflict_review_providers.dart';
import 'package:hoomi_app/features/items/ui/conflict_review_sheet.dart';
import 'package:hoomi_app/features/items/ui/items_list_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/active_filter_chips.dart';
import 'package:hoomi_app/features/items/ui/widgets/bulk_action_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/bulk_selection_bar.dart';
import 'package:hoomi_app/features/items/ui/widgets/duplicate_item_dialog.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_card.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_filter_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_search_tips_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_table_view.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/room_identity.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _Controller extends ItemsController {
  _Controller(ItemsState initial)
    : super(repository: _MockItemsRepository(), cancelToken: CancelToken()) {
    state = initial;
  }

  List<String>? lastLocationIds;
  List<String>? lastTagIds;
  bool clearedFilters = false;
  final sorts = <ItemsSort>[];
  int loadMoreCalls = 0;
  String? savedTemplateId;
  ItemSummary? assetHit;

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> retry() async {}
  @override
  Future<void> loadMore() async => loadMoreCalls++;
  @override
  void updateSearch(String value) {}
  @override
  Future<void> applySort(ItemsSort sort) async => sorts.add(sort);
  @override
  Future<void> setViewMode(ItemsViewMode mode) async =>
      state = state.copyWith(viewMode: mode);
  @override
  Future<bool> saveAsTemplate(String itemId) async {
    savedTemplateId = itemId;
    return true;
  }

  @override
  Future<void> clearFilters() async => clearedFilters = true;

  @override
  Future<ItemSummary?> lookupByAssetId(String assetId) async => assetHit;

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
    lastLocationIds = locationIds;
    lastTagIds = tagIds;
    if (locationIds != null) {
      state = state.copyWith(
        query: state.query.copyWith(locationIds: locationIds),
      );
    }
  }
}

class _Taxonomy extends TaxonomyController {
  _Taxonomy(TaxonomyState initial)
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
}

LocationTreeNode _room(
  String id,
  String name,
  int count, [
  List<LocationTreeNode> children = const [],
]) => LocationTreeNode(
  id: id,
  name: name,
  recursiveItemCount: count,
  children: children,
);

final _rooms = [
  _room('r-garage', 'Garage', 3),
  _room('r-kitchen', 'Kitchen', 40, [_room('s-pantry', 'Pantry shelf', 5)]),
  _room('r-living', 'Living room', 20),
  _room('r-bath', 'Bathroom', 8),
  _room('r-office', 'Office', 12),
  _room('r-attic', 'Attic', 1),
];

TaxonomyState _taxonomy([List<LocationTreeNode> tree = const []]) =>
    TaxonomyState(
      locationTree: tree,
      tags: const <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
      parentOfId: const {'s-pantry': 'r-kitchen'},
    );

ItemSummary _item({
  String id = 'item-1',
  String name = 'Workshop Lamp',
  ItemLocationSummary? location = const ItemLocationSummary(
    id: 's-pantry',
    name: 'Pantry shelf',
  ),
  DateTime? warrantyExpires,
}) => ItemSummary(
  id: id,
  assetId: 'A-101',
  name: name,
  quantity: 1,
  createdAt: DateTime.utc(2026, 5),
  updatedAt: DateTime.utc(2026, 5),
  location: location,
  warrantyExpires: warrantyExpires,
);

ItemsState _state({
  List<ItemSummary>? items,
  int? total,
  ItemsStatus status = ItemsStatus.loaded,
  ItemsQuery query = const ItemsQuery(),
  Set<String> selected = const <String>{},
  ItemsViewMode viewMode = ItemsViewMode.grid,
}) {
  final list = items ?? [_item()];
  return ItemsState(
    query: query,
    items: list,
    total: total ?? list.length,
    status: status,
    isRefreshing: false,
    isLoadingMore: false,
    selectedItemIds: selected,
    bulkEditStatus: BulkEditStatus.idle,
    viewMode: viewMode,
  );
}

const _allowAll = (view: true, create: true, edit: true, delete: true);
const _readOnly = (view: true, create: false, edit: false, delete: false);
const _deleteOnly = (view: true, create: false, edit: false, delete: true);

late AppLocalizations l10n;

Future<_Controller> _pump(
  WidgetTester tester, {
  ItemsState? state,
  TaxonomyState? taxonomy,
  ItemTabPermissions perms = _allowAll,
  Size size = const Size(390, 844),
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final controller = _Controller(state ?? _state());
  final router = GoRouter(
    initialLocation: Routes.items_,
    routes: [
      GoRoute(path: Routes.items_, builder: (_, _) => const ItemsListScreen()),
      GoRoute(
        path: Routes.itemsNew_,
        builder: (_, _) => const Text('New item form'),
      ),
      GoRoute(
        path: '/items/:id',
        builder: (_, s) => Text('Detail ${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: Routes.trash_,
        builder: (_, _) => const Text('Trash route'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemsControllerProvider.overrideWith((ref) => controller),
        taxonomyControllerProvider.overrideWith(
          (ref) => _Taxonomy(taxonomy ?? _taxonomy(_rooms)),
        ),
        itemTabPermissionsProvider.overrideWith((ref, _) => perms),
        ...overrides,
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

void main() {
  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  group('new', () {
    testWidgets('rows show room and status pill', (tester) async {
      await _pump(
        tester,
        state: _state(
          items: [
            _item(
              warrantyExpires: DateTime.now().add(const Duration(days: 10)),
            ),
          ],
        ),
      );
      expect(find.text('Kitchen · Pantry shelf'), findsOneWidget);
      expect(find.text(l10n.itemStatusWarrantySoon), findsOneWidget);
      expect(find.text(l10n.items), findsOneWidget);
      expect(find.text(l10n.itemsListSubtitle(1)), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
    });

    testWidgets('room chip applies location filter', (tester) async {
      // Wide enough that the lazy chip row builds every chip.
      final controller = await _pump(tester, size: const Size(1400, 900));
      // Top 5 rooms by item count; the sixth (Attic, 1 item) is left out.
      for (final name in [
        'Kitchen',
        'Living room',
        'Office',
        'Bathroom',
        'Garage',
      ]) {
        expect(find.text(name), findsOneWidget, reason: name);
      }
      expect(find.text('Attic'), findsNothing);

      await tester.tap(find.text('Living room'));
      await tester.pumpAndSettle();
      expect(controller.lastLocationIds, ['r-living']);

      await tester.tap(find.text(l10n.itemsListFilterAll));
      await tester.pumpAndSettle();
      expect(controller.lastLocationIds, isEmpty);
    });

    testWidgets('grid toggle shows tiles', (tester) async {
      await _pump(tester);
      expect(
        tester.widget<ItemCard>(find.byType(ItemCard)).layout,
        ItemCardLayout.row,
      );
      await tester.tap(find.byTooltip(l10n.itemsViewToggleGrid));
      await tester.pumpAndSettle();
      expect(
        tester.widget<ItemCard>(find.byType(ItemCard)).layout,
        ItemCardLayout.grid,
      );
      expect(find.text('Workshop Lamp'), findsOneWidget);
    });

    testWidgets('FAB opens item form', (tester) async {
      await _pump(tester);
      await tester.tap(find.text(l10n.itemsListAddItem));
      await tester.pumpAndSettle();
      expect(find.text('New item form'), findsOneWidget);
    });

    testWidgets('empty state Add your first item', (tester) async {
      await _pump(
        tester,
        state: _state(items: const [], status: ItemsStatus.empty),
      );
      await tester.tap(find.text(l10n.itemsListAddFirstItem));
      await tester.pumpAndSettle();
      expect(find.text('New item form'), findsOneWidget);
    });
  });

  group('keep-list', () {
    testWidgets('search tips sheet opens', (tester) async {
      await _pump(tester);
      await tester.tap(find.byTooltip(l10n.itemsSearchTipsTitle));
      await tester.pumpAndSettle();
      expect(find.byType(ItemsSearchTipsSheet), findsOneWidget);
    });

    testWidgets('# asset id jumps to the item', (tester) async {
      final controller = await _pump(tester);
      controller.assetHit = _item(id: 'item-9');
      await tester.enterText(find.byType(TextField).first, '#A-109');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.text('Detail item-9'), findsOneWidget);
    });

    testWidgets('filter button opens the filter sheet', (tester) async {
      final repo = _MockItemsRepository();
      when(
        () =>
            repo.fetchCustomFieldNames(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <String>[]);
      await _pump(
        tester,
        state: _state(query: const ItemsQuery(includeArchived: true)),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );
      await tester.tap(find.byTooltip(l10n.itemsFilterTooltip));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ItemsFilterSheet), findsOneWidget);
    });

    testWidgets('every sort option applies', (tester) async {
      final controller = await _pump(tester);
      final options = {
        l10n.itemsSortNewest: ItemsSort.newest,
        l10n.itemsSortUpdated: ItemsSort.updated,
        l10n.itemsSortName: ItemsSort.name,
        l10n.itemsSortValueHigh: ItemsSort.valueHigh,
        l10n.itemsSortValueLow: ItemsSort.valueLow,
      };
      for (final label in options.keys) {
        await tester.tap(find.byTooltip(l10n.itemsSortTooltip));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
      }
      expect(controller.sorts, options.values.toList());
    });

    testWidgets('table view is a third segment only at >= 600 px', (
      tester,
    ) async {
      await _pump(tester);
      expect(find.byTooltip(l10n.itemsViewToggleTable), findsNothing);
      expect(find.byTooltip(l10n.itemsListViewList), findsOneWidget);
    });

    testWidgets('table segment switches to the table at 800 px', (
      tester,
    ) async {
      final controller = await _pump(tester, size: const Size(800, 900));
      await tester.tap(find.byTooltip(l10n.itemsViewToggleTable));
      await tester.pumpAndSettle();
      expect(controller.state.viewMode, ItemsViewMode.table);
      expect(find.byType(ItemsTableView), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.itemsListViewList));
      await tester.pumpAndSettle();
      expect(controller.state.viewMode, ItemsViewMode.grid);
      expect(find.byType(ItemsTableView), findsNothing);
    });

    testWidgets('kebab keeps Import CSV, Export CSV and Trash', (tester) async {
      await _pump(tester);
      await tester.tap(find.byTooltip(l10n.commonMore).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemsImportCsv), findsOneWidget);
      expect(find.text(l10n.itemsExportCsv), findsOneWidget);
      await tester.tap(find.text(l10n.trashTitle));
      await tester.pumpAndSettle();
      expect(find.text('Trash route'), findsOneWidget);
    });

    testWidgets('long-press selects; bar has delete, select all and bulk '
        'edit with export', (tester) async {
      await _pump(
        tester,
        state: _state(
          items: [
            _item(),
            _item(id: 'item-2', name: 'Drill'),
          ],
        ),
      );
      await tester.longPress(find.text('Workshop Lamp'));
      await tester.pumpAndSettle();
      expect(find.byType(BulkSelectionBar), findsOneWidget);
      expect(find.text(l10n.itemsSelectedCount(1)), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
      expect(find.text(l10n.itemsListBulkDelete), findsOneWidget);
      expect(find.text(l10n.itemsListSelectAll), findsOneWidget);
      // Tap toggles in selection mode.
      await tester.tap(find.text('Drill'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemsSelectedCount(2)), findsOneWidget);

      await tester.tap(find.text(l10n.itemsListBulkEdit));
      await tester.pumpAndSettle();
      expect(find.byType(BulkActionSheet), findsOneWidget);
      expect(
        tester.widget<BulkActionSheet>(find.byType(BulkActionSheet)).onExport,
        isNotNull,
      );
    });

    testWidgets('bulk quantity accepts digits only', (tester) async {
      await _pump(tester, state: _state(items: [_item()]));
      await tester.longPress(find.text('Workshop Lamp'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.itemsListBulkEdit));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.itemsBulkSetField));
      await tester.pumpAndSettle();
      final field = find.descendant(
        of: find.byType(BulkActionSheet),
        matching: find.byType(TextField),
      );
      await tester.enterText(field, '0x10');
      await tester.pump();
      expect(find.text(l10n.itemsListQuantityInvalid), findsOneWidget);
      await tester.enterText(field, '12');
      await tester.pump();
      expect(find.text(l10n.itemsListQuantityHelper), findsOneWidget);
    });

    testWidgets('row menu keeps Select, Save as template and Duplicate', (
      tester,
    ) async {
      final controller = await _pump(tester);
      Future<void> openMenu() async {
        await tester.tap(find.byTooltip(l10n.commonMore).last);
        await tester.pumpAndSettle();
      }

      await openMenu();
      expect(find.text(l10n.itemsListSelectItem), findsOneWidget);
      await tester.tap(find.text(l10n.saveAsTemplateMenuLabel));
      await tester.pumpAndSettle();
      expect(controller.savedTemplateId, 'item-1');

      await openMenu();
      await tester.tap(find.text(l10n.duplicateItemMenuLabel));
      await tester.pumpAndSettle();
      expect(find.byType(DuplicateItemDialog), findsOneWidget);
    });

    testWidgets('conflict banner opens the conflict review sheet', (
      tester,
    ) async {
      await _pump(
        tester,
        overrides: [
          unreviewedConflictCountProvider.overrideWith((ref) async => 2),
          unreviewedConflictsForGroupProvider.overrideWith(
            (ref) async => const [],
          ),
        ],
      );
      expect(find.text(l10n.unreviewedConflictsBanner(2)), findsOneWidget);
      await tester.tap(find.text(l10n.syncBannerReview));
      await tester.pumpAndSettle();
      expect(find.byType(ConflictReviewSheet), findsOneWidget);
    });

    testWidgets('load more button fetches the next page', (tester) async {
      final controller = await _pump(tester, state: _state(total: 30));
      await tester.ensureVisible(find.text(l10n.itemsLoadMore));
      await tester.pumpAndSettle();
      final before = controller.loadMoreCalls;
      await tester.tap(find.text(l10n.itemsLoadMore));
      await tester.pumpAndSettle();
      expect(controller.loadMoreCalls, greaterThan(before));
    });

    testWidgets('read-only users get no add, selection or copy actions', (
      tester,
    ) async {
      await _pump(tester, perms: _readOnly);
      expect(find.text(l10n.itemsListAddItem), findsNothing);
      // No row menu at all: Select, Duplicate and Save as template need
      // edit/create.
      expect(find.byTooltip(l10n.commonMore), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.commonMore));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemsImportCsv), findsNothing);
      expect(find.text(l10n.itemsExportCsv), findsOneWidget);
      await tester.tapAt(Offset.zero);
      await tester.pumpAndSettle();
      // Long-press doesn't start a selection (it falls through to a tap).
      await tester.longPress(find.text('Workshop Lamp'));
      await tester.pumpAndSettle();
      expect(find.byType(BulkSelectionBar), findsNothing);
    });
  });

  group('fix round 1', () {
    testWidgets('Ctrl/Cmd+F focuses the search field', (tester) async {
      await _pump(tester);
      final field = find.byType(TextField).first;
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isFalse);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    });

    testWidgets('unknown # asset id shows "Asset ID not found"', (
      tester,
    ) async {
      await _pump(tester);
      await tester.enterText(find.byType(TextField).first, '#ZZZ-1');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(find.text(l10n.itemsAssetIdNotFound('ZZZ-1')), findsOneWidget);
    });

    testWidgets('active filter chip removes one facet; Clear all clears', (
      tester,
    ) async {
      final controller = await _pump(
        tester,
        state: _state(query: const ItemsQuery(tagIds: ['tag-1', 'tag-2'])),
      );
      expect(find.byType(ActiveFilterChips), findsOneWidget);
      final chip = find.widgetWithText(InputChip, 'Tag: tag-1');
      await tester.tap(
        find.descendant(of: chip, matching: find.byIcon(Icons.clear)),
      );
      await tester.pump();
      expect(controller.lastTagIds, ['tag-2']);
      await tester.tap(find.text(l10n.itemsClearAllFilters));
      await tester.pump();
      expect(controller.clearedFilters, isTrue);
    });

    testWidgets('list thumb without a photo shows the room hue tile', (
      tester,
    ) async {
      await _pump(tester);
      final card = find.byType(ItemCard);
      expect(
        find.descendant(of: card, matching: find.byIcon(kRoomIcon)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: card, matching: find.byType(HoomiNetworkImage)),
        findsNothing,
      );
    });

    testWidgets('list thumb with a broken photo falls back to an error tile', (
      tester,
    ) async {
      final item = _item().copyWith(thumbnailId: 'thumb-1');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentBaseUrlProvider.overrideWithValue('https://example.test'),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: ItemCard(
                item: item,
                isSelected: false,
                isSelectionMode: false,
                layout: ItemCardLayout.row,
              ),
            ),
          ),
        ),
      );
      final image = tester.widget<HoomiNetworkImage>(
        find.byType(HoomiNetworkImage),
      );
      expect(image.width, 50);
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: image.errorWidget!)),
      );
      expect(find.byIcon(Icons.broken_image_rounded), findsOneWidget);
    });

    testWidgets('persisted table view shows the list below 600 px', (
      tester,
    ) async {
      await _pump(tester, state: _state(viewMode: ItemsViewMode.table));
      expect(find.byType(ItemsTableView), findsNothing);
      expect(
        tester.widget<ItemCard>(find.byType(ItemCard)).layout,
        ItemCardLayout.row,
      );
      final toggle = tester.widget<HoomiViewToggle>(
        find.byWidgetPredicate((w) => w is HoomiViewToggle),
      );
      expect('${toggle.selected}', endsWith('.list'));
    });

    testWidgets('read-only users get no table checkboxes', (tester) async {
      await _pump(
        tester,
        perms: _readOnly,
        size: const Size(800, 900),
        state: _state(viewMode: ItemsViewMode.table),
      );
      expect(find.byType(ItemsTableView), findsOneWidget);
      expect(find.byType(Checkbox), findsNothing);
    });

    testWidgets('delete-only users can still export the selection', (
      tester,
    ) async {
      await _pump(tester, perms: _deleteOnly);
      await tester.longPress(find.text('Workshop Lamp'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.itemsBulkExportSelected), findsOneWidget);
      expect(find.text(l10n.itemsListBulkDelete), findsOneWidget);
      expect(find.text(l10n.itemsListBulkEdit), findsNothing);
    });
  });
}
