// Wave 10 (Task 10.3, slice S3): the glass Wardrobe home — keep-list of
// every action the home had before the redesign (Step 0), today's outfit,
// type chips, the Outfits segment and the tools menu that reaches every
// Wardrobe sub-screen. Plus the restyled Today screen at 320 px / 2x.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_today_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_format.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_item_card.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_section_card.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_rules_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wardrobe_home_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements WardrobeItemsRepository {}

class _FakePlanningRepository extends WardrobePlanningRepository {
  _FakePlanningRepository() : super(Dio());

  @override
  Future<WardrobeRulesListResponse> fetchRules({
    CancelToken? cancelToken,
  }) async => const WardrobeRulesListResponse();
}

class _ItemsController extends WardrobeItemsController {
  _ItemsController(WardrobeItemsRepository repository, List<WardrobeItem> items)
    : super(repository: repository, cancelToken: CancelToken()) {
    state = WardrobeItemsState(
      status: items.isEmpty
          ? WardrobeItemsStatus.empty
          : WardrobeItemsStatus.loaded,
      items: items,
      typeFilter: null,
      isRefreshing: false,
      pendingDeleteIds: const {},
      createStatus: WardrobeMutationStatus.idle,
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.idle,
      searchHits: const [],
      isSearchingMore: false,
      savedViews: const [],
      savedViewsLoading: false,
      savedViewMutationStatus: WardrobeMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> loadSavedViews() async {}

  @override
  void scheduleQuietReload({Duration delay = Duration.zero}) {}
}

class _LooksController extends WardrobeLooksController {
  _LooksController(List<WardrobeLookSummary> looks)
    : super(repository: _FakePlanningRepository(), cancelToken: CancelToken()) {
    state = const WardrobeLooksState.initial().copyWith(
      status: looks.isEmpty
          ? WardrobeLooksListStatus.empty
          : WardrobeLooksListStatus.loaded,
      looks: looks,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

WardrobeItem _item(String id, String name, String type, {String? color}) =>
    WardrobeItem(
      id: id,
      groupId: 'g',
      name: name,
      attributes: WardrobeItemAttributes(
        wardrobeType: type,
        primaryColor: color,
      ),
    );

final _shirt = _item('i1', 'Oxford shirt', 'clothing', color: 'white');
final _jeans = _item('i2', 'Blue jeans', 'clothing', color: 'blue');
final _sneakers = _item('i3', 'Running shoes', 'shoes', color: 'black');
final _scarf = _item('i4', 'Wool scarf', 'accessory');

WardrobeTodayItem _today(WardrobeItem item, {int worn = 0, int times = 4}) =>
    WardrobeTodayItem(
      profileId: 'p-${item.id}',
      itemId: item.id,
      name: item.name,
      timesWorn: times,
      wornTodayCount: worn,
    );

const _allCaps = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

const _memberCaps = WardrobeCapabilities(
  canRead: true,
  canManageItems: false,
  canManageLifecycle: false,
  canManagePlanning: false,
  canManageSharing: false,
  canManageAI: false,
);

/// Every destination route the tools menu opens, by menu label.
const _destinations = {
  'Today': '/wardrobe/today',
  'Lending': '/wardrobe/lending',
  'Trips': '/wardrobe/trips',
  'Wishlist': '/wardrobe/wishlist',
  'AI stylist': '/wardrobe/ai',
  'Import': '/wardrobe/import',
  'Shared links': '/wardrobe/shares',
  'Reports': '/wardrobe/reports',
  'Calendar': '/wardrobe/calendar',
  'Care search': '/wardrobe/care/search',
  'AI settings': '/wardrobe/ai/settings',
};

void main() {
  setUpAll(() {
    registerFallbackValue(const WardrobeWearRequest());
  });

  late _MockItemsRepository repository;

  setUp(() {
    repository = _MockItemsRepository();
    when(
      () => repository.fetchUnknownLocations(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeUnknownLocationsResponse());
  });

  void stubToday(List<WardrobeTodayItem> items) {
    when(
      () => repository.fetchToday(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => WardrobeTodayResponse(
        items: items,
        itemsTotal: items.length,
        wornToday: items.where((i) => i.isWornToday).length,
      ),
    );
  }

  Future<GoRouter> pumpHome(
    WidgetTester tester, {
    List<WardrobeItem>? items,
    List<WardrobeTodayItem>? today,
    List<WardrobeLookSummary> looks = const [],
    WardrobeCapabilities capabilities = _allCaps,
    Size size = const Size(800, 2400),
    Locale locale = const Locale('en'),
    double textScale = 1,
    bool realToday = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final list = items ?? [_shirt, _jeans, _sneakers, _scarf];
    if (!realToday) {
      stubToday(today ?? [for (final item in list) _today(item)]);
    }

    final router = GoRouter(
      initialLocation: '/wardrobe',
      routes: [
        GoRoute(
          path: '/wardrobe',
          builder: (_, _) => const WardrobeHomeScreen(),
          routes: [
            if (realToday)
              GoRoute(
                path: 'today',
                builder: (_, _) => const WardrobeTodayScreen(),
              ),
            for (final path in {
              ..._destinations.values.where(
                (p) => !realToday || p != '/wardrobe/today',
              ),
              '/wardrobe/looks',
              '/wardrobe/items/new',
            })
              GoRoute(
                path: path.substring('/wardrobe/'.length),
                builder: (_, _) => Scaffold(body: Text('route:$path')),
              ),
            GoRoute(
              path: 'items/:id',
              builder: (_, s) =>
                  Scaffold(body: Text('route:item ${s.pathParameters['id']}')),
            ),
            GoRoute(
              path: 'looks/:id',
              builder: (_, s) =>
                  Scaffold(body: Text('route:look ${s.pathParameters['id']}')),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsRepositoryProvider.overrideWithValue(repository),
          wardrobePlanningRepositoryProvider.overrideWithValue(
            _FakePlanningRepository(),
          ),
          wardrobeItemsControllerProvider.overrideWith(
            (ref) => _ItemsController(repository, list),
          ),
          wardrobeLooksControllerProvider.overrideWith(
            (ref) => _LooksController(looks),
          ),
          wardrobeCapabilitiesProvider.overrideWithValue(capabilities),
          wsEventStreamProvider.overrideWith(
            (ref) => const Stream<WsEvent>.empty(),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: router,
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
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> openTools(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Wardrobe tools'));
    await tester.pumpAndSettle();
  }

  Finder inGrid(String name) => find.descendant(
    of: find.byType(WardrobeItemGridCard),
    matching: find.text(name),
  );

  group('keep-list (Step 0, DESIGN_HANDOFF.md:1783-1830)', () {
    testWidgets('the tools menu keeps every old menu entry for owners', (
      tester,
    ) async {
      await pumpHome(tester);
      await openTools(tester);

      for (final label in [
        'Saved views',
        'Care search',
        'Import',
        'Export CSV',
        'Shared links',
        'Duplicate detection settings',
        'Rebuild stats',
        'AI settings',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
    });

    testWidgets('the old quick actions stay reachable', (tester) async {
      await pumpHome(tester);
      await openTools(tester);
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
      // Looks → the Outfits segment's "All outfits".
      await tester.tap(find.text('Outfits'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('All outfits'));
      await tester.pumpAndSettle();
      expect(find.text('route:/wardrobe/looks'), findsOneWidget);
    });

    testWidgets('list controls: search, type chips, sort, view toggle, '
        'add, delete', (tester) async {
      await pumpHome(tester);

      expect(find.text('Search by name, brand, or notes'), findsOneWidget);
      expect(find.widgetWithText(HChip, 'All types'), findsOneWidget);
      expect(find.byTooltip('Sort items'), findsOneWidget);
      expect(find.byTooltip('List'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Add clothing'), findsOneWidget);
      // Grid tiles have no delete button (design); list rows keep it.
      expect(find.byTooltip('Delete'), findsNothing);

      await tester.tap(find.byTooltip('List'));
      await tester.pumpAndSettle();
      expect(find.byType(WardrobeItemCard), findsNWidgets(4));
      expect(find.byTooltip('Delete'), findsNWidgets(4));
      expect(find.byTooltip('Grid'), findsOneWidget);
    });

    testWidgets('long-press selection keeps share, move and delete', (
      tester,
    ) async {
      await pumpHome(tester);

      await tester.longPress(inGrid('Wool scarf'));
      await tester.pumpAndSettle();

      expect(find.text('1 item selected'), findsOneWidget);
      expect(find.byTooltip('Close'), findsOneWidget);
      expect(find.byIcon(Icons.ios_share_outlined), findsOneWidget);
      expect(find.byIcon(Icons.drive_file_move_outline), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
      expect(find.byType(HFab), findsNothing);
    });

    testWidgets('members get the read-only notice and no write controls', (
      tester,
    ) async {
      await pumpHome(tester, capabilities: _memberCaps);

      expect(
        find.text(
          'You have read-only access to Wardrobe in this group. Ask an '
          'owner for edit access.',
        ),
        findsOneWidget,
      );
      expect(find.byType(HFab), findsNothing);
      expect(find.byTooltip('Delete'), findsNothing);
      expect(find.text('Wear this'), findsNothing);
      await openTools(tester);
      expect(find.text('Import'), findsNothing);
      expect(find.text('AI stylist'), findsNothing);
      expect(find.text('Shared links'), findsNothing);
    });

    testWidgets('the unknown-location banner opens the queue', (tester) async {
      when(
        () => repository.fetchUnknownLocations(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeUnknownLocationsResponse(
          items: [
            WardrobeUnknownLocationItem(
              profileId: 'p-i4',
              itemId: 'i4',
              name: 'Wool scarf',
            ),
          ],
        ),
      );
      await pumpHome(tester);

      expect(find.text('1 item needs a location'), findsOneWidget);
      await tester.tap(find.text('1 item needs a location'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
    });
  });

  testWidgets('BigTitle shows "{n} pieces · {m} outfits"', (tester) async {
    await pumpHome(
      tester,
      looks: const [WardrobeLookSummary(id: 'l1', name: 'Office Monday')],
    );

    expect(find.text('Wardrobe'), findsOneWidget);
    expect(find.text('4 pieces · 1 outfit'), findsOneWidget);
  });

  testWidgets('Wear this logs wear and toasts', (tester) async {
    when(
      () => repository.logWear(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeLogWearResult(idempotent: true));
    await pumpHome(
      tester,
      today: [
        _today(_shirt),
        _today(_jeans, worn: 1),
        _today(_sneakers),
        _today(_scarf),
      ],
    );

    expect(find.text("Today's outfit"), findsOneWidget);
    expect(find.text('1 worn today'), findsOneWidget);
    await tester.tap(find.text('Wear this'));
    await tester.pump();

    // Only the outfit's pieces not yet worn today (the first three).
    verify(
      () => repository.logWear(
        'i1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => repository.logWear(
        'i3',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verifyNever(
      () => repository.logWear(
        'i2',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    verifyNever(
      () => repository.logWear(
        'i4',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Saved as worn today'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  group('the outfit card stays current after wears logged elsewhere', () {
    var wornIds = <String>{};
    final outfit = [_shirt, _jeans, _sneakers];

    setUp(() {
      wornIds = <String>{};
      // Home (with a cancel token) and the Today screen (without) share it.
      when(
        () => repository.fetchToday(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeTodayResponse(
          items: [
            for (final item in outfit)
              _today(item, worn: wornIds.contains(item.id) ? 1 : 0),
          ],
          wornToday: wornIds.length,
        ),
      );
      when(
        () => repository.logWear(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        wornIds.add(inv.positionalArguments.first as String);
        return const WardrobeLogWearResult(idempotent: true);
      });
    });

    testWidgets('wears logged on the Today screen refresh the home card', (
      tester,
    ) async {
      final router = await pumpHome(tester, items: outfit, realToday: true);
      expect(find.text('Wear this'), findsOneWidget);
      expect(find.text('0 worn today'), findsOneWidget);

      // Reached without the home's own push (e.g. from the Home dashboard):
      // the Today screen itself must invalidate the home's data.
      unawaited(router.push('/wardrobe/today'));
      await tester.pumpAndSettle();
      for (var i = 0; i < outfit.length; i++) {
        await tester.tap(find.widgetWithText(HButton, 'Wore it').at(i));
        await tester.pumpAndSettle();
      }
      expect(wornIds, {'i1', 'i2', 'i3'});
      router.pop();
      await tester.pumpAndSettle();

      expect(find.text('Wear this'), findsNothing);
      expect(find.text('Worn today'), findsOneWidget);
      expect(find.text('3 worn today'), findsOneWidget);
    });

    testWidgets('coming back from an item detail reloads the card', (
      tester,
    ) async {
      // realToday: keep this group's fetchToday stub.
      final router = await pumpHome(tester, items: outfit, realToday: true);
      expect(find.text('Wear this'), findsOneWidget);

      await tester.tap(inGrid('Oxford shirt'));
      await tester.pumpAndSettle();
      expect(find.text('route:item i1'), findsOneWidget);
      // e.g. "I'm wearing this today" on the clothing detail.
      wornIds.addAll(['i1', 'i2', 'i3']);
      router.pop();
      await tester.pumpAndSettle();

      expect(find.text('Wear this'), findsNothing);
      expect(find.text('Worn today'), findsOneWidget);
    });

    // FINAL review Important 2: the Outfits segment's rows and "See all"
    // use the same refresh-on-return push as the rest of the home.
    testWidgets('coming back from an outfit reloads the card', (tester) async {
      final router = await pumpHome(
        tester,
        items: outfit,
        realToday: true,
        looks: const [WardrobeLookSummary(id: 'l1', name: 'Office Monday')],
      );
      await tester.tap(find.text('Outfits'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Office Monday'));
      await tester.pumpAndSettle();
      expect(find.text('route:look l1'), findsOneWidget);
      // "Wear this today" on the look detail.
      wornIds.addAll(['i1', 'i2', 'i3']);
      router.pop();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Clothes'));
      await tester.pumpAndSettle();
      expect(find.text('Wear this'), findsNothing);
      expect(find.text('Worn today'), findsOneWidget);
    });
  });

  testWidgets('a worn outfit shows "Worn today" instead of Wear this', (
    tester,
  ) async {
    await pumpHome(
      tester,
      today: [
        _today(_shirt, worn: 1),
        _today(_jeans, worn: 1),
        _today(_sneakers, worn: 1),
      ],
    );

    expect(find.text('Wear this'), findsNothing);
    expect(find.text('Worn today'), findsOneWidget);
  });

  testWidgets('"Another idea" is omitted: the API has no re-suggest (D8)', (
    tester,
  ) async {
    await pumpHome(tester);

    expect(find.text('Another idea'), findsNothing);
    expect(find.byIcon(Icons.shuffle), findsNothing);
  });

  testWidgets('category chip filters grid', (tester) async {
    await pumpHome(tester);
    expect(inGrid('Oxford shirt'), findsOneWidget);
    expect(inGrid('Running shoes'), findsOneWidget);

    await tester.tap(find.widgetWithText(HChip, 'Shoes'));
    await tester.pumpAndSettle();

    expect(inGrid('Running shoes'), findsOneWidget);
    expect(inGrid('Oxford shirt'), findsNothing);
    expect(inGrid('Wool scarf'), findsNothing);
    expect(
      tester.widget<HChip>(find.widgetWithText(HChip, 'Shoes')).selected,
      isTrue,
    );

    // Tapping the active chip clears the filter.
    await tester.tap(find.widgetWithText(HChip, 'Shoes'));
    await tester.pumpAndSettle();
    expect(inGrid('Oxford shirt'), findsOneWidget);
  });

  // FINAL review Important 4: one colour table, so a piece keeps its colour
  // between the home grid and its own detail page.
  testWidgets('home tile and detail swatch resolve the same colour', (
    tester,
  ) async {
    for (final name in ['khaki', 'teal', 'light blue', 'Burgundy', 'navy']) {
      final lch = wardrobeColorLch(name)!;
      expect(wardrobeSwatchTone(name), (l: lch.$1, c: lch.$2, h: lch.$3));
    }

    List<Color> gradientOf(Finder swatch) {
      final box = tester.widget<Container>(
        find.descendant(of: swatch, matching: find.byType(Container)).first,
      );
      return ((box.decoration! as BoxDecoration).gradient! as LinearGradient)
          .colors;
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        home: const Material(
          child: Column(
            children: [
              WardrobeSwatch(color: 'khaki', width: 80),
              WardrobeClothSwatch(color: 'khaki', height: 84),
            ],
          ),
        ),
      ),
    );
    final home = gradientOf(find.byType(WardrobeSwatch));
    expect(home, gradientOf(find.byType(WardrobeClothSwatch)));
    // Khaki is the table's olive-khaki, not the old home-only beige.
    expect(home.first, HoomiColors.oklch(0.6, 0.08, 110));
  });

  testWidgets('tiles show "Worn N×" from the daily list', (tester) async {
    await pumpHome(tester, today: [_today(_shirt, times: 7)]);

    expect(
      find.descendant(
        of: find.byType(WardrobeItemGridCard),
        matching: find.text('Worn 7×'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Outfits segment lists looks', (tester) async {
    final router = await pumpHome(
      tester,
      looks: const [
        WardrobeLookSummary(id: 'l1', name: 'Office Monday'),
        WardrobeLookSummary(id: 'l2'),
      ],
    );

    expect(find.text('Office Monday'), findsNothing);
    await tester.tap(find.text('Outfits'));
    await tester.pumpAndSettle();

    expect(find.text('Office Monday'), findsOneWidget);
    expect(find.text('Unnamed look'), findsOneWidget);
    // Clothes-only chrome is hidden on this segment.
    expect(find.byType(WardrobeItemGridCard), findsNothing);
    expect(find.byType(HFab), findsNothing);

    await tester.tap(find.text('Office Monday'));
    await tester.pumpAndSettle();
    expect(find.text('route:look l1'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
  });

  testWidgets('overflow reaches all wardrobe sub-screens', (tester) async {
    final router = await pumpHome(tester);

    for (final MapEntry(key: label, value: path) in _destinations.entries) {
      await openTools(tester);
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.text('route:$path'), findsOneWidget, reason: label);
      router.pop();
      await tester.pumpAndSettle();
    }

    // Rules have no manifest route: pushed like the Looks screen does.
    await openTools(tester);
    await tester.tap(find.text('Rules'));
    await tester.pumpAndSettle();
    expect(find.byType(WardrobeRulesScreen), findsOneWidget);
  });

  testWidgets('320 px, German and Arabic, 2x text: no overflow', (
    tester,
  ) async {
    for (final locale in const [Locale('de'), Locale('ar')]) {
      await pumpHome(
        tester,
        size: const Size(320, 640),
        locale: locale,
        textScale: 2,
        looks: const [
          WardrobeLookSummary(id: 'l1', name: 'A very long outfit name'),
        ],
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -4000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale clothes');

      final l10n = await AppLocalizations.delegate.load(locale);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, 4000));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(l10n.wardrobeHomeOutfitsTab));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale outfits');
    }
  });

  testWidgets('Today screen at 320 px / Arabic / 2x keeps its bar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    when(() => repository.fetchToday()).thenAnswer(
      (_) async => WardrobeTodayResponse(
        items: [_today(_shirt, worn: 1), _today(_jeans)],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsRepositoryProvider.overrideWithValue(repository),
          wardrobeCapabilitiesProvider.overrideWithValue(_allCaps),
        ],
        child: MaterialApp(
          locale: const Locale('ar'),
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: const WardrobeTodayScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = await AppLocalizations.delegate.load(const Locale('ar'));
    expect(find.text(l10n.wardrobeTodayAction), findsOneWidget);
    expect(find.byType(GlassCard), findsWidgets);
    // Wave 12: button labels wrap instead of being cut, so at 2x the second
    // card sits below the lazy list's cache extent until scrolled to.
    await tester.scrollUntilVisible(
      find.text('Blue jeans'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Blue jeans'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
