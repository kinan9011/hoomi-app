import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_dashboard_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_covers_provider.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/home/wardrobe_home_today.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_item_card.dart';
import 'package:hoomi_app/features/wardrobe/ui/wardrobe_home_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';

/// Never hits a real Dio adapter — only exists so
/// `wardrobeUnknownLocationCountProvider` (which watches the repository
/// provider directly, not the items controller) has something safe to call.
class _FakeWardrobeItemsRepository extends WardrobeItemsRepository {
  _FakeWardrobeItemsRepository({this.onRebuildStats}) : super(Dio());

  final WardrobeRebuildStatsResponse Function()? onRebuildStats;

  @override
  Future<WardrobeUnknownLocationsResponse> fetchUnknownLocations({
    CancelToken? cancelToken,
  }) async => const WardrobeUnknownLocationsResponse();

  @override
  Future<WardrobeRebuildStatsResponse> rebuildStats({
    CancelToken? cancelToken,
  }) async =>
      onRebuildStats?.call() ?? const WardrobeRebuildStatsResponse(stats: []);
}

/// path_provider has no platform side under `flutter_test` (its default
/// `MethodChannelPathProvider` hangs forever waiting for a native reply
/// that never comes) — fake the platform directly, the way the plugin's
/// own tests do.
class _FakePathProviderPlatform extends PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => Directory.systemTemp.path;
}

/// Same rationale as [_FakePathProviderPlatform] — share_plus's
/// `MethodChannelShare` has no native side under `flutter_test` either.
class _FakeSharePlatform extends SharePlatform {
  List<XFile>? lastSharedFiles;

  @override
  Future<ShareResult> shareXFiles(
    List<XFile> files, {
    String? subject,
    String? text,
    Rect? sharePositionOrigin,
    List<String>? fileNameOverrides,
  }) async {
    lastSharedFiles = files;
    return const ShareResult('ok', ShareResultStatus.success);
  }
}

class _FakeWardrobeTransferRepository extends WardrobeTransferRepository {
  _FakeWardrobeTransferRepository() : super(Dio());

  String? lastExportPath;

  @override
  Future<File> exportCsvToFile(
    String savePath, {
    CancelToken? cancelToken,
  }) async {
    lastExportPath = savePath;
    return File(savePath);
  }
}

class _ScreenItemsController extends WardrobeItemsController {
  _ScreenItemsController({required WardrobeItemsState initialState})
    : super(
        repository: _FakeWardrobeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}

  // The screen's initState kicks off loadSavedViews() against the real
  // repository/network — no-op it here like the other lifecycle methods.
  @override
  Future<void> loadSavedViews() async {}

  // initState refreshes an already-loaded list quietly.
  @override
  void scheduleQuietReload({Duration delay = Duration.zero}) {}

  WardrobeBulkResult? Function(String op, List<String> itemIds)? onBulkApply;

  @override
  Future<WardrobeBulkResult?> bulkApply(
    String op,
    List<String> itemIds, {
    WardrobeMoveRequest? move,
  }) async => onBulkApply?.call(op, itemIds);
}

class _ScreenDashboardController extends WardrobeDashboardController {
  _ScreenDashboardController({required WardrobeDashboardState initialState})
    : super(
        repository: _FakeWardrobeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

/// Wave 10: the Outfits segment / "{m} outfits" count read the looks list.
class _ScreenLooksController extends WardrobeLooksController {
  _ScreenLooksController()
    : super(
        repository: WardrobePlanningRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = const WardrobeLooksState.initial().copyWith(
      status: WardrobeLooksListStatus.empty,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

/// Wave 10: today's outfit + "worn today" come from `GET /wear/today`. The
/// piece is not in the item list, so item-name finders stay unique.
const _todayResponse = WardrobeTodayResponse(
  items: [
    WardrobeTodayItem(profileId: 'p9', itemId: 'item-9', name: 'Grey scarf'),
  ],
  wornToday: 0,
);

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(
    wardrobeType: 'clothing',
    category: 'outerwear',
  ),
);

void main() {
  PathProviderPlatform.instance = _FakePathProviderPlatform();
  final fakeSharePlatform = _FakeSharePlatform();
  SharePlatform.instance = fakeSharePlatform;

  Future<void> pumpHome(
    WidgetTester tester, {
    required WardrobeItemsState itemsState,
    WardrobeCapabilities capabilities = const WardrobeCapabilities(
      canRead: true,
      canManageItems: true,
      canManageLifecycle: true,
      canManagePlanning: true,
      canManageSharing: false,
      canManageAI: false,
    ),
    Size size = const Size(800, 2400),
    Locale locale = const Locale('en'),
    double textScale = 1,
    WardrobeBulkResult? Function(String op, List<String> itemIds)? onBulkApply,
    WardrobeRebuildStatsResponse Function()? onRebuildStats,
    _FakeWardrobeTransferRepository? transferRepository,
    bool settle = true,
  }) async {
    // The home screen is a single long CustomScrollView (status card, quick
    // actions, unknown-location banner, search/filter toolbar, item list,
    // destinations). The default 800x600 test surface clips most of the
    // item-list content below the fold, and `find.text`/`find.byIcon` skip
    // offstage matches by default — so widen the surface instead of
    // asserting against unrendered content.
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final itemsController = _ScreenItemsController(initialState: itemsState)
      ..onBulkApply = onBulkApply;
    final dashboardController = _ScreenDashboardController(
      initialState: const WardrobeDashboardState(
        status: WardrobeDashboardStatus.loaded,
        itemCount: 1,
        todayWornCount: 0,
        isRefreshing: false,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsControllerProvider.overrideWith(
            (ref) => itemsController,
          ),
          wardrobeDashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          wardrobeLooksControllerProvider.overrideWith(
            (ref) => _ScreenLooksController(),
          ),
          wardrobeHomeTodayProvider.overrideWith((ref) async => _todayResponse),
          wardrobeItemCoversProvider.overrideWith((ref) async => const {}),
          wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
          wardrobeItemsRepositoryProvider.overrideWithValue(
            _FakeWardrobeItemsRepository(onRebuildStats: onRebuildStats),
          ),
          wardrobeTransferRepositoryProvider.overrideWithValue(
            transferRepository ?? _FakeWardrobeTransferRepository(),
          ),
        ],
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const WardrobeHomeScreen(),
        ),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
  }

  WardrobeItemsState loadedItemsState() => const WardrobeItemsState(
    status: WardrobeItemsStatus.loaded,
    items: [_blazer],
    typeFilter: null,
    isRefreshing: false,
    pendingDeleteIds: {},
    createStatus: WardrobeMutationStatus.idle,
    searchQuery: '',
    searchStatus: WardrobeSearchStatus.idle,
    searchHits: [],
    isSearchingMore: false,
    savedViews: [],
    savedViewsLoading: false,
    savedViewMutationStatus: WardrobeMutationStatus.idle,
  );

  testWidgets('first item / empty state shows the add-item CTA', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: const WardrobeItemsState(
        status: WardrobeItemsStatus.empty,
        items: [],
        typeFilter: null,
        isRefreshing: false,
        pendingDeleteIds: {},
        createStatus: WardrobeMutationStatus.idle,
        searchQuery: '',
        searchStatus: WardrobeSearchStatus.idle,
        searchHits: [],
        isSearchingMore: false,
        savedViews: [],
        savedViewsLoading: false,
        savedViewMutationStatus: WardrobeMutationStatus.idle,
      ),
    );

    expect(find.text('No items yet'), findsOneWidget);
    expect(find.text('Add Item'), findsWidgets);
  });

  testWidgets('an existing item list renders a card for each item', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: const WardrobeItemsState(
        status: WardrobeItemsStatus.loaded,
        items: [_blazer],
        typeFilter: null,
        isRefreshing: false,
        pendingDeleteIds: {},
        createStatus: WardrobeMutationStatus.idle,
        searchQuery: '',
        searchStatus: WardrobeSearchStatus.idle,
        searchHits: [],
        isSearchingMore: false,
        savedViews: [],
        savedViewsLoading: false,
        savedViewMutationStatus: WardrobeMutationStatus.idle,
      ),
    );

    expect(find.text('Navy blazer'), findsOneWidget);
  });

  testWidgets('an active search with no hits shows the no-results copy', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: const WardrobeItemsState(
        status: WardrobeItemsStatus.loaded,
        items: [_blazer],
        typeFilter: null,
        isRefreshing: false,
        pendingDeleteIds: {},
        createStatus: WardrobeMutationStatus.idle,
        searchQuery: 'zzz-no-match',
        searchStatus: WardrobeSearchStatus.empty,
        searchHits: [],
        isSearchingMore: false,
        savedViews: [],
        savedViewsLoading: false,
        savedViewMutationStatus: WardrobeMutationStatus.idle,
      ),
    );

    expect(find.text('No matches'), findsOneWidget);
    expect(find.text('Navy blazer'), findsNothing);
  });

  testWidgets('member read-only mode hides the add-item FAB and per-item delete '
      'affordance', (tester) async {
    await pumpHome(
      tester,
      itemsState: const WardrobeItemsState(
        status: WardrobeItemsStatus.loaded,
        items: [_blazer],
        typeFilter: null,
        isRefreshing: false,
        pendingDeleteIds: {},
        createStatus: WardrobeMutationStatus.idle,
        searchQuery: '',
        searchStatus: WardrobeSearchStatus.idle,
        searchHits: [],
        isSearchingMore: false,
        savedViews: [],
        savedViewsLoading: false,
        savedViewMutationStatus: WardrobeMutationStatus.idle,
      ),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    expect(find.byType(HFab), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
    expect(
      find.text(
        'You have read-only access to Wardrobe in this group. Ask an owner for edit access.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('owner mode shows the add-item FAB and per-item delete action', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: const WardrobeItemsState(
        status: WardrobeItemsStatus.loaded,
        items: [_blazer],
        typeFilter: null,
        isRefreshing: false,
        pendingDeleteIds: {},
        createStatus: WardrobeMutationStatus.idle,
        searchQuery: '',
        searchStatus: WardrobeSearchStatus.idle,
        searchHits: [],
        isSearchingMore: false,
        savedViews: [],
        savedViewsLoading: false,
        savedViewMutationStatus: WardrobeMutationStatus.idle,
      ),
    );

    expect(find.byType(HFab), findsOneWidget);
    // Wave 10: per-item delete lives on the list rows (grid tiles have none).
    await tester.tap(find.byTooltip('List'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
  });

  // ─── Layout / RTL / text-scale coverage (plan section 9 verification) ─────

  testWidgets('compact 320-logical-pixel Arabic layout has no overflow', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      size: const Size(320, 900),
      locale: const Locale('ar'),
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('medium (600) and expanded (1024) layouts have no overflow', (
    tester,
  ) async {
    for (final size in [const Size(600, 900), const Size(1024, 900)]) {
      await pumpHome(tester, itemsState: loadedItemsState(), size: size);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('200% text scale has no overflow', (tester) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      size: const Size(390, 900),
      textScale: 2,
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  // ─── Saved views (Wave 5) ──────────────────────────────────────────────────

  // Named away from any `kWardrobeTypes` label (e.g. "Shoes") so the chip
  // finder below can't collide with the type-filter chips in `_ItemsToolbar`.
  const pinnedView = WardrobeSavedView(
    id: 'view-1',
    userId: 'u',
    groupId: 'g',
    name: 'Weekend picks',
    pinned: true,
  );

  testWidgets('a pinned saved view renders as a chip above the toolbar', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(savedViews: [pinnedView]),
    );

    expect(find.widgetWithText(HChip, 'Weekend picks'), findsOneWidget);
  });

  testWidgets('the applied saved view chip shows as selected/active', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(
        savedViews: [pinnedView],
        appliedSavedViewId: 'view-1',
      ),
    );

    final chip = tester.widget<HChip>(
      find.widgetWithText(HChip, 'Weekend picks'),
    );
    expect(chip.selected, isTrue);
  });

  testWidgets('the tools menu opens the saved views sheet', (tester) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(savedViews: [pinnedView]),
    );

    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved views').last);
    await tester.pumpAndSettle();

    // The sheet's own heading + the view row rendered inside it.
    expect(find.text('Saved views'), findsWidgets);
    expect(find.text('Weekend picks'), findsWidgets);
  });

  testWidgets('a member sees no rename/delete affordance on a saved view row', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(savedViews: [pinnedView]),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved views').last);
    await tester.pumpAndSettle();

    // The row's per-view rename/delete menu is owner-only; the sheet's
    // "save current search" action is too. The app bar's own tools menu
    // (already open, behind the sheet) stays visible to members.
    expect(find.text('Rename saved view'), findsNothing);
    expect(find.text('Save current search'), findsNothing);
  });

  // ─── Bulk selection (Wave 5) ────────────────────────────────────────────────

  testWidgets('owner long-press enters selection mode', (tester) async {
    await pumpHome(tester, itemsState: loadedItemsState());

    await tester.longPress(find.text('Navy blazer'));
    await tester.pumpAndSettle();

    expect(find.text('1 item selected'), findsOneWidget);
    expect(find.byIcon(Icons.close_rounded), findsOneWidget);
    expect(find.byType(HFab), findsNothing);
  });

  testWidgets('selection mode has no Share icon without canManageSharing '
      '(the default fixture)', (tester) async {
    await pumpHome(tester, itemsState: loadedItemsState());

    await tester.longPress(find.text('Navy blazer'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.ios_share_outlined), findsNothing);
  });

  testWidgets(
    'selection mode shows the Share icon when canManageSharing is true',
    (tester) async {
      await pumpHome(
        tester,
        itemsState: loadedItemsState(),
        capabilities: const WardrobeCapabilities(
          canRead: true,
          canManageItems: true,
          canManageLifecycle: true,
          canManagePlanning: true,
          canManageSharing: true,
          canManageAI: false,
        ),
      );

      await tester.longPress(find.text('Navy blazer'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.ios_share_outlined), findsOneWidget);
    },
  );

  testWidgets('a member has no long-press affordance into selection mode', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    // A genuine long-press with no onLongPress wired would fall through to
    // the tap (navigate) gesture, which needs a real GoRouter — assert on
    // the wiring directly instead of firing the gesture.
    final card = tester.widget<WardrobeItemGridCard>(
      find.byType(WardrobeItemGridCard).first,
    );
    expect(card.onLongPress, isNull);
  });

  testWidgets('tapping the only selected card again exits selection mode', (
    tester,
  ) async {
    await pumpHome(tester, itemsState: loadedItemsState());

    await tester.longPress(find.text('Navy blazer'));
    await tester.pumpAndSettle();
    expect(find.text('1 item selected'), findsOneWidget);

    await tester.tap(find.text('Navy blazer'));
    await tester.pumpAndSettle();

    expect(find.text('1 item selected'), findsNothing);
    expect(find.byType(HFab), findsOneWidget);
  });

  testWidgets(
    'bulk delete: confirm calls bulkApply(soft_delete) and shows the result',
    (tester) async {
      await pumpHome(
        tester,
        itemsState: loadedItemsState(),
        onBulkApply: (op, ids) {
          expect(op, 'soft_delete');
          expect(ids, ['item-1']);
          return const WardrobeBulkResult(applied: ['item-1']);
        },
      );

      await tester.longPress(find.text('Navy blazer'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      // Confirm dialog.
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.text('1 item updated'), findsOneWidget);
      // Selection mode exited afterwards.
      expect(find.text('1 item selected'), findsNothing);
    },
  );

  testWidgets('owner confirms rebuild stats and sees the result snackbar', (
    tester,
  ) async {
    var rebuildCalled = false;
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      onRebuildStats: () {
        rebuildCalled = true;
        return const WardrobeRebuildStatsResponse(
          stats: [WardrobeProfileStats(profileId: 'p1')],
        );
      },
    );

    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rebuild stats').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rebuild stats').last);
    await tester.pumpAndSettle();

    expect(rebuildCalled, isTrue);
    expect(find.text('Rebuilt stats for 1 item'), findsOneWidget);
  });

  // ─── Import (Wave 6) ────────────────────────────────────────────────────

  testWidgets('an owner sees the import menu item', (tester) async {
    await pumpHome(tester, itemsState: loadedItemsState());

    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();

    expect(find.text('Import'), findsOneWidget);
  });

  testWidgets(
    'export CSV streams to a temp file and hands it to the share sheet',
    (tester) async {
      final transferRepository = _FakeWardrobeTransferRepository();
      await pumpHome(
        tester,
        itemsState: loadedItemsState(),
        transferRepository: transferRepository,
      );

      await tester.tap(find.byTooltip('Wardrobe tools'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Export CSV'));
      // getTemporaryDirectory/File work completes on the real event loop.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();

      expect(transferRepository.lastExportPath, endsWith('.csv'));
      expect(
        fakeSharePlatform.lastSharedFiles?.single.path,
        transferRepository.lastExportPath,
      );
    },
  );

  testWidgets('a member has no import menu item', (tester) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: false,
        canManageLifecycle: false,
        canManagePlanning: false,
        canManageSharing: false,
        canManageAI: false,
      ),
    );

    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();

    expect(find.text('Import'), findsNothing);
    expect(find.text('Export CSV'), findsNothing);
    expect(
      find.text('Shared links'),
      findsNothing,
      reason: 'WR52: the share list is owner-only',
    );
    expect(
      find.text('AI stylist'),
      findsNothing,
      reason: 'WR52: the AI area is owner-only',
    );
  });

  // ─── Audit 2026-10-13 ──────────────────────────────────────────────────────

  testWidgets('the initial load shows a loading message, not the load error', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(
        status: WardrobeItemsStatus.loading,
        items: const [],
      ),
      // The spinner never settles.
      settle: false,
    );

    expect(find.text('Loading your wardrobe…'), findsOneWidget);
    expect(find.text("Couldn't load your items"), findsNothing);
  });

  testWidgets('quick actions link every Wardrobe destination exactly once', (
    tester,
  ) async {
    await pumpHome(
      tester,
      itemsState: loadedItemsState(),
      capabilities: const WardrobeCapabilities(
        canRead: true,
        canManageItems: true,
        canManageLifecycle: true,
        canManagePlanning: true,
        canManageSharing: true,
        canManageAI: true,
      ),
    );

    // Wave 10: the quick-action grid moved into the tools menu; Looks is
    // the Outfits segment's "All outfits" link.
    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();
    for (final label in [
      'Today',
      'Calendar',
      'Lending',
      'Trips',
      'Wishlist',
      'Reports',
      'AI stylist',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Outfits').first);
    await tester.pumpAndSettle();
    expect(find.text('All outfits'), findsOneWidget, reason: 'Looks');
    // The old duplicated "Browse Wardrobe" list is gone.
    expect(find.text('Browse Wardrobe'), findsNothing);
  });

  testWidgets('the overview counts items from the live item list', (
    tester,
  ) async {
    const shoes = WardrobeItem(
      id: 'item-2',
      groupId: 'g',
      name: 'Running shoes',
      attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
    );
    // The dashboard fixture says 1 item; the list has 2 (e.g. one created
    // since the dashboard loaded).
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(items: const [_blazer, shoes]),
    );

    expect(find.text('2 pieces · 0 outfits'), findsOneWidget);
    expect(find.text('0 worn today'), findsOneWidget);
  });

  testWidgets('the sort menu reorders the list', (tester) async {
    const alpine = WardrobeItem(
      id: 'item-0',
      groupId: 'g',
      name: 'Alpine coat',
      attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
    );
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(items: const [_blazer, alpine]),
    );

    // Wave 10: grid is the default; compare rows in the list view.
    await tester.tap(find.byTooltip('List'));
    await tester.pumpAndSettle();
    double top(String name) => tester.getTopLeft(find.text(name)).dy;
    expect(top('Alpine coat'), lessThan(top('Navy blazer')));

    await tester.tap(find.byTooltip('Sort items'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Name (Z–A)'));
    await tester.pumpAndSettle();

    expect(top('Navy blazer'), lessThan(top('Alpine coat')));
  });

  testWidgets('an applied saved view that is not pinned shows a clearable '
      'chip', (tester) async {
    const unpinned = WardrobeSavedView(
      id: 'view-2',
      userId: 'u',
      groupId: 'g',
      name: 'Summer',
    );
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(
        savedViews: const [unpinned],
        appliedSavedViewId: 'view-2',
        searchStatus: WardrobeSearchStatus.loaded,
        searchHits: const [
          WardrobeSearchHit(
            itemId: 'item-1',
            name: 'Navy blazer',
            wardrobeType: 'clothing',
          ),
        ],
      ),
    );

    expect(find.text('Saved view: Summer'), findsOneWidget);
    expect(find.byTooltip('Clear this saved view'), findsOneWidget);
  });

  testWidgets('grid view at 320 px, Arabic, 200% text has no overflow', (
    tester,
  ) async {
    final many = [
      for (var i = 0; i < 6; i++)
        WardrobeItem(
          id: 'item-$i',
          groupId: 'g',
          name: 'A rather long wardrobe item name number $i',
          attributes: const WardrobeItemAttributes(
            wardrobeType: 'accessory',
            category: 'outerwear',
          ),
        ),
    ];
    await pumpHome(
      tester,
      itemsState: loadedItemsState().copyWith(items: many),
      size: const Size(320, 1600),
      locale: const Locale('ar'),
      textScale: 2,
    );

    // Wave 10: the grid is the default view.
    expect(find.byType(WardrobeItemGridCard), findsWidgets);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -6000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
