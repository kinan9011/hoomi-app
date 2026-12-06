// Wave 07 / Task 7.2: glass item detail (hero + sections instead of tabs).
// The "keep-list" group pins one expectation per action the old screen had
// (DESIGN_HANDOFF.md:726-758, :784-787).
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/item_tab_permissions.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_activity_screen.dart';
import 'package:hoomi_app/features/items/ui/item_detail_screen.dart';
import 'package:hoomi_app/features/items/ui/item_lending_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_photo_gallery.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../helpers/fake_network_image_http.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _StubDetailController extends ItemDetailController {
  _StubDetailController(ItemDetailState initial, ItemsRepository repository)
    : super(
        itemId: initial.itemId,
        repository: repository,
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

/// Empty, never-loading taxonomy (the screen always watches it for the room
/// hue; the real one would hit the network).
class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      );

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

const _all = (view: true, create: true, edit: true, delete: true);
const _none = (view: false, create: false, edit: false, delete: false);

final _detail = ItemDetail(
  id: 'item-1',
  assetId: '000-123',
  name: 'Coffee machine',
  quantity: 2,
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 2),
  location: const ItemLocationSummary(id: 'loc-2', name: 'Counter'),
  tags: const [ItemTagSummary(id: 't1', name: 'Kitchen')],
);

const _path = [
  ItemPathEntry(type: ItemPathEntryType.location, id: 'loc-1', name: 'Kitchen'),
  ItemPathEntry(type: ItemPathEntryType.location, id: 'loc-2', name: 'Counter'),
  ItemPathEntry(type: ItemPathEntryType.item, id: 'item-1', name: 'Coffee'),
];

_MockItemsRepository _repo({
  List<LendingRecord> lending = const [],
  List<MaintenanceEntrySummary> maintenance = const [],
  List<ActivityLogEntry> activity = const [],
  List<ConditionEntry> conditions = const [],
}) {
  final repo = _MockItemsRepository();
  when(
    () =>
        repo.fetchLendingRecords(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => lending);
  when(
    () => repo.fetchItemMaintenance(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => maintenance);
  when(
    () => repo.fetchActivity(
      any(),
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      eventType: any(named: 'eventType'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async =>
        ActivityLogPage(items: activity, total: activity.length, pageSize: 25),
  );
  when(
    () => repo.fetchConditionEntries(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => conditions);
  return repo;
}

/// Pumps [initial] (default `/items/item-1`) inside a GoRouter so pushes
/// land on stub pages.
Future<void> _pump(
  WidgetTester tester, {
  ItemDetail? detail,
  ItemTabPermissions Function(String resource)? perms,
  _MockItemsRepository? repo,
  Size size = const Size(390, 3200),
  String initial = '/items/item-1',
  ItemDetailStatus status = ItemDetailStatus.loaded,
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final repository = repo ?? _repo();
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: '/items/:id',
        builder: (_, s) => ItemDetailScreen(itemId: s.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'activity',
            builder: (_, s) =>
                ItemActivityScreen(itemId: s.pathParameters['id']!),
          ),
          GoRoute(
            path: 'lending',
            builder: (_, s) =>
                ItemLendingScreen(itemId: s.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(path: '/items', builder: (_, _) => const Text('items-list')),
      GoRoute(
        path: '/locations/:id',
        builder: (_, s) => Text('location-${s.pathParameters['id']}'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemsRepositoryProvider.overrideWithValue(repository),
        itemDetailControllerProvider('item-1').overrideWith(
          (ref) => _StubDetailController(
            ItemDetailState.initial('item-1').copyWith(
              status: status,
              detail: status == ItemDetailStatus.loaded
                  ? detail ?? _detail
                  : null,
              path: _path,
            ),
            repository,
          ),
        ),
        itemSubItemsProvider.overrideWith(
          (ref, itemId) async => const <ItemSummary>[],
        ),
        itemTabPermissionsProvider.overrideWith(
          (ref, resource) => (perms ?? (_) => _all)(resource),
        ),
        taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
      ],
      child: MaterialApp.router(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Future<void> _openOverflow(WidgetTester tester) async {
  await tester.tap(find.byTooltip('More actions').first);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    registerFallbackValue(CancelToken());
    registerFallbackValue(const LendingReturnBody());
    PathProviderPlatform.instance = FakePathProviderPlatform();
  });

  group('keep-list', () {
    testWidgets('top bar: back, share, edit, more actions', (tester) async {
      await _pump(tester);
      expect(find.byTooltip('Back'), findsOneWidget);
      expect(find.byTooltip('Edit'), findsOneWidget);
      expect(find.byTooltip('More actions'), findsWidgets);

      // "Copy item link" lives on Share now: same hoomi:// deep link.
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.byTooltip('Share'));
      await tester.pump();
      expect(copied, 'hoomi://items/item-1');
      expect(find.text('Share link copied'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('overflow menu keeps every item action', (tester) async {
      await _pump(tester);
      await _openOverflow(tester);
      expect(find.text('Show all fields'), findsOneWidget);
      expect(find.text('Duplicate Item'), findsOneWidget);
      expect(find.text('Create Sub-Item'), findsOneWidget);
      expect(find.text('Save as Template'), findsOneWidget);
      expect(find.text('Print label'), findsOneWidget);
      expect(find.text('Delete Item'), findsOneWidget);
    });

    testWidgets('delete asks first (Move to trash / Keep item)', (
      tester,
    ) async {
      await _pump(tester);
      await _openOverflow(tester);
      await tester.tap(find.text('Delete Item'));
      await tester.pumpAndSettle();
      expect(find.text('Move to trash'), findsOneWidget);
      expect(find.text('Keep item'), findsOneWidget);
    });

    testWidgets('hero and sections keep their actions', (tester) async {
      await _pump(tester);
      // Quantity stepper, photo, breadcrumb, quick actions.
      expect(find.byTooltip('Increase quantity'), findsOneWidget);
      expect(find.byTooltip('Decrease quantity'), findsOneWidget);
      expect(find.text('Add Item Photo'), findsOneWidget);
      expect(find.text('Kitchen'), findsWidgets);
      expect(find.text('Counter'), findsWidgets);
      for (final a in ['Move', 'Lend', 'Label', 'Copy']) {
        expect(find.text(a), findsOneWidget, reason: a);
      }
      // Attachments, maintenance and lending adders.
      expect(find.text('Add attachment'), findsWidgets);
      expect(find.text('Add Maintenance'), findsOneWidget);
      expect(find.text('Lend Item'), findsOneWidget);
      expect(find.text('See all'), findsOneWidget);
    });

    testWidgets('breadcrumb opens the parent location', (tester) async {
      await _pump(tester);
      await tester.tap(find.text('Counter').first);
      await tester.pumpAndSettle();
      expect(find.text('location-loc-2'), findsOneWidget);
    });

    testWidgets('lending screen keeps Lend Item', (tester) async {
      await _pump(tester, initial: '/items/item-1/lending');
      expect(find.byTooltip('Back'), findsOneWidget);
      expect(find.text('Lend Item'), findsOneWidget);
      expect(find.text('No lending records yet'), findsOneWidget);
    });

    testWidgets('activity screen keeps filters, load more, condition log', (
      tester,
    ) async {
      final repo = _repo(
        activity: [
          for (var i = 0; i < 3; i++)
            ActivityLogEntry(
              id: 'a$i',
              itemId: 'item-1',
              eventType: 'created',
              createdAt: DateTime.utc(2026, 1, i + 1),
            ),
        ],
        conditions: [
          ConditionEntry(
            id: 'c1',
            condition: 'fair',
            notes: 'Scratched lid',
            createdAt: DateTime.utc(2026, 2, 1),
          ),
        ],
      );
      when(
        () => repo.fetchActivity(
          any(),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          eventType: any(named: 'eventType'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ActivityLogPage(
          items: [
            ActivityLogEntry(
              id: 'a1',
              itemId: 'item-1',
              eventType: 'created',
              createdAt: DateTime.utc(2026, 1, 1),
            ),
          ],
          total: 40,
          pageSize: 25,
        ),
      );
      await _pump(tester, repo: repo, initial: '/items/item-1/activity');
      for (final chip in [
        'All',
        'Moves',
        'Field Changes',
        'Condition Changes',
      ]) {
        expect(find.text(chip), findsOneWidget, reason: chip);
      }
      expect(find.text('Load More Activity'), findsOneWidget);
      await tester.tap(find.text('Condition History'));
      await tester.pumpAndSettle();
      expect(find.text('Scratched lid'), findsOneWidget);
    });
  });

  testWidgets('lent item shows banner with Mark as returned', (tester) async {
    final repo = _repo(
      lending: [
        LendingRecord(
          id: 'l1',
          itemId: 'item-1',
          borrowerName: 'Sam',
          lentDate: DateTime.utc(2026, 10, 7),
        ),
      ],
    );
    when(
      () => repo.markLendingReturned(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => LendingRecord(
        id: 'l1',
        itemId: 'item-1',
        borrowerName: 'Sam',
        lentDate: DateTime.utc(2026, 10, 7),
        returnedDate: DateTime.utc(2026, 10, 20),
      ),
    );
    await _pump(tester, repo: repo);
    final banner = find.byType(HBanner);
    expect(banner, findsOneWidget);
    expect(
      find.descendant(of: banner, matching: find.text('Lent to Sam')),
      findsOneWidget,
    );
    final action = find.descendant(
      of: banner,
      matching: find.text('Mark as Returned'),
    );
    expect(action, findsOneWidget);
    // One open loan at a time: no Lend action while lent.
    expect(find.text('Lend'), findsNothing);
    expect(find.text('Lend Item'), findsNothing);

    await tester.tap(action);
    await tester.pumpAndSettle();
    // Same confirm as the lending list, then the banner goes away.
    // The sheet's confirm (the banner behind has the same label).
    await tester.tap(find.widgetWithText(HButton, 'Mark as Returned').last);
    await tester.pumpAndSettle();
    verify(
      () => repo.markLendingReturned(
        'l1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.byType(HBanner), findsNothing);
  });

  testWidgets('actions hidden without items:edit', (tester) async {
    await _pump(
      tester,
      perms: (resource) =>
          resource == 'items' || resource == 'attachments' ? _none : _all,
    );
    expect(find.byTooltip('Edit'), findsNothing);
    expect(find.text('Move'), findsNothing);
    expect(find.text('Lend'), findsNothing);
    // Review Focus 4: the Lending section's button follows the same gate.
    expect(find.text('Lend Item'), findsNothing);
    expect(find.text('Copy'), findsNothing);
    expect(find.byTooltip('Increase quantity'), findsNothing);
    expect(find.text('Add Item Photo'), findsNothing);
    // Read-only actions stay.
    expect(find.text('Label'), findsOneWidget);
    expect(find.byTooltip('Share'), findsOneWidget);
    expect(find.byKey(const Key('itemDetailQuantity')), findsOneWidget);
    await _openOverflow(tester);
    expect(find.text('Duplicate Item'), findsNothing);
    expect(find.text('Delete Item'), findsNothing);
    expect(find.text('Show all fields'), findsOneWidget);
  });

  testWidgets('lending screen hides Lend Item without items:edit', (
    tester,
  ) async {
    await _pump(
      tester,
      initial: '/items/item-1/lending',
      perms: (resource) => resource == 'items' ? _none : _all,
    );
    expect(find.text('No lending records yet'), findsOneWidget);
    expect(find.text('Lend Item'), findsNothing);
  });

  testWidgets('activity filter does not leak into the History preview', (
    tester,
  ) async {
    final moved = ActivityLogEntry(
      id: 'a1',
      itemId: 'item-1',
      eventType: 'move',
      oldValue: 'Garage',
      newValue: 'Kitchen',
      createdAt: DateTime.utc(2026, 6, 2),
    );
    final created = ActivityLogEntry(
      id: 'a0',
      itemId: 'item-1',
      eventType: 'created',
      createdAt: DateTime.utc(2026, 6, 1),
    );
    final repo = _repo();
    when(
      () => repo.fetchActivity(
        any(),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        eventType: any(named: 'eventType'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      final items = inv.namedArguments[#eventType] == 'move'
          ? [moved]
          : [moved, created];
      return ActivityLogPage(items: items, total: items.length, pageSize: 25);
    });
    await _pump(tester, repo: repo);
    expect(find.text('Item created'), findsOneWidget);

    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Moves'));
    await tester.pumpAndSettle();
    expect(find.text('Item created'), findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(find.byType(ItemActivityScreen), findsNothing);
    expect(find.text('Item created'), findsOneWidget);
  });

  testWidgets('History shows a condition change once', (tester) async {
    await _pump(
      tester,
      repo: _repo(
        activity: [
          ActivityLogEntry(
            id: 'a1',
            itemId: 'item-1',
            eventType: 'condition_change',
            oldValue: 'good',
            newValue: 'fair',
            createdAt: DateTime.utc(2026, 2, 1),
          ),
        ],
        conditions: [
          ConditionEntry(
            id: 'c1',
            condition: 'fair',
            notes: 'Scratched lid',
            createdAt: DateTime.utc(2026, 2, 1),
          ),
        ],
      ),
    );
    expect(find.text('Scratched lid'), findsOneWidget);
    expect(find.textContaining('Condition changed'), findsNothing);
  });

  testWidgets('non-loaded states fit 2x text on a short phone', (tester) async {
    for (final status in [
      ItemDetailStatus.loading,
      ItemDetailStatus.failure,
      ItemDetailStatus.notFound,
    ]) {
      await _pump(
        tester,
        status: status,
        size: const Size(320, 480),
        textScale: 2,
      );
      expect(tester.takeException(), isNull, reason: '$status');
      expect(find.byTooltip('Back'), findsOneWidget, reason: '$status');
    }
  });

  testWidgets('broken photo URL shows the broken-image glyph', (tester) async {
    // The gallery alone: the full screen's auth controller would surface
    // its secure-storage MissingPluginException once runAsync lets real
    // async work finish.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeAuthTokenProvider.overrideWith((_) => null),
          currentBaseUrlProvider.overrideWithValue('https://example.test'),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ItemPhotoGallery(
              itemId: 'item-1',
              photos: [
                ItemAttachment(
                  id: 'p1',
                  createdAt: DateTime.utc(2026),
                  updatedAt: DateTime.utc(2026),
                  type: 'photo',
                  primary: true,
                  path: 'p1.jpg',
                  title: 'p1.jpg',
                ),
              ],
            ),
          ),
        ),
      ),
    );
    // flutter_test answers every HTTP request with a 400.
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(
      find.descendant(
        of: find.byType(ItemPhotoGallery),
        matching: find.byIcon(Icons.broken_image_outlined),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    // Let the cache manager's housekeeping timer run out.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });

  testWidgets('sections render maintenance and lending lists', (tester) async {
    await _pump(
      tester,
      repo: _repo(
        maintenance: [
          MaintenanceEntrySummary(
            id: 'm1',
            itemId: 'item-1',
            name: 'Descale',
            scheduledDate: DateTime.utc(2099, 1, 1),
          ),
        ],
        lending: [
          LendingRecord(
            id: 'l2',
            itemId: 'item-1',
            borrowerName: 'Erika',
            lentDate: DateTime.utc(2025, 1, 1),
            returnedDate: DateTime.utc(2025, 2, 1),
          ),
        ],
      ),
    );
    expect(find.widgetWithText(SecTitle, 'Maintenance'), findsOneWidget);
    expect(find.text('Descale'), findsOneWidget);
    expect(find.widgetWithText(SecTitle, 'Lending'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('No active loans'), findsOneWidget);
    expect(find.text('History'), findsWidgets);
    expect(find.text('Erika'), findsOneWidget);
    expect(find.byType(TabBar), findsNothing);
  });

  testWidgets('See all opens activity', (tester) async {
    await _pump(
      tester,
      repo: _repo(
        activity: [
          ActivityLogEntry(
            id: 'a1',
            itemId: 'item-1',
            eventType: 'move',
            oldValue: 'Garage',
            newValue: 'Kitchen',
            createdAt: DateTime.utc(2026, 6, 2),
          ),
        ],
      ),
    );
    expect(find.text('Moved from Garage to Kitchen'), findsOneWidget);
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.byType(ItemActivityScreen), findsOneWidget);
  });

  testWidgets('desktop uses two columns', (tester) async {
    await _pump(tester, size: const Size(1280, 2400));
    expect(find.byType(DetailLayout), findsOneWidget);
    final name = tester.getRect(find.text('Coffee machine').first);
    final details = tester.getRect(find.widgetWithText(SecTitle, 'Details'));
    // Hero (name) on the start column, sections beside it.
    expect(name.right, lessThan(details.left));
    expect(details.top, lessThan(name.bottom + 200));
  });
}
