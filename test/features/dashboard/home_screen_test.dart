import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _FakeStore implements ShellLayoutStore {
  _FakeStore(this.saved);

  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

class _MemoryStorage extends FlutterSecureStorage {
  final _store = <String, String>{};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => _store[key];
}

class _Auth extends AuthController {
  _Auth({required super.read, required String name})
    : super(tokenStore: AuthTokenStore(_MemoryStorage())) {
    state = AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: 'user-1',
        name: name,
        email: 'user@example.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'group-1',
        groupIds: const [],
        isOwner: false,
        oidcIssuer: null,
        oidcSubject: null,
        permissions: const [],
        groupRole: '',
      ),
    );
  }

  @override
  Future<void> checkSession() async {}
}

class _Dashboard extends DashboardController {
  _Dashboard()
    : super(
        repository: DashboardRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(
        const GroupStatistics(
          totalUsers: 1,
          totalItems: 48,
          totalLocations: 6,
          totalTags: 10,
          totalItemPrice: 100,
          totalWithWarranty: 0,
        ),
      ),
      recentItems: DashboardSection<List<RecentDashboardItem>>.empty(
        data: const [],
      ),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.empty(
        data: const [],
      ),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _Collection extends CollectionController {
  _Collection()
    : super(repository: SettingsRepository(Dio()), cancelToken: CancelToken()) {
    state = const CollectionState(
      groupInfo: AsyncData(
        GroupInfo(id: 'group-1', name: 'Home', currency: 'EUR'),
      ),
      isSaving: false,
    );
  }

  @override
  Future<void> load() async {}
}

/// Counts [reorderHome] writes (each one is a prefs write).
class _CountingLayout extends ShellLayoutController {
  _CountingLayout(super.store);

  int reorders = 0;

  @override
  void reorderHome(List<String> visibleIdsInOrder) {
    reorders++;
    super.reorderHome(visibleIdsInOrder);
  }
}

class _Spools extends PrintingSpoolsController {
  _Spools()
    : super(repository: PrintingRepository(Dio()), cancelToken: CancelToken());

  int refreshes = 0;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => refreshes++;
}

final _l10n = lookupAppLocalizations(const Locale('en'));

String _label(HoomiModule m) => m.shortLabel(_l10n);

/// Pumps Home over a loaded layout of [home]; [usable] stands in for the
/// shell's usable modules. Reduce-motion is on so edit mode can settle.
Future<_CountingLayout> _pump(
  WidgetTester tester, {
  required List<HomeBlock> home,
  Set<String> usable = const {'food', 'shopping', 'expenses', 'calendar'},
  String name = 'Anna Maria',
  Size size = const Size(390, 1200),
  List<Override> overrides = const [],
  List<RouteBase> routes = const [],
}) async {
  SharedPreferences.setMockInitialValues(const {});
  final prefs = await SharedPreferences.getInstance();
  final controller = _CountingLayout(
    _FakeStore(defaultShellLayout().copyWith(home: home)),
  );
  await controller.load();
  late final ProviderContainer container;
  container = ProviderContainer(
    overrides: [
      shellLayoutControllerProvider.overrideWith((ref) => controller),
      shellModulesProvider.overrideWithValue(usable),
      sharedPreferencesProvider.overrideWithValue(prefs),
      authControllerProvider.overrideWith(
        (ref) => _Auth(read: container.read, name: name),
      ),
      dashboardControllerProvider.overrideWith((ref) => _Dashboard()),
      collectionControllerProvider.overrideWith((ref) => _Collection()),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: Routes.dashboard_,
    routes: [
      GoRoute(
        path: Routes.dashboard_,
        builder: (context, state) => const DashboardScreen(),
      ),
      ...routes,
    ],
  );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: glassTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pump();
  return controller;
}

/// Blocks drawn at the dragged-block opacity.
int _faded(WidgetTester tester) => tester
    .widgetList<Opacity>(find.byType(Opacity))
    .where((o) => o.opacity == 0.35)
    .length;

List<String> _ids(ShellLayoutController c) => [
  for (final b in c.state.home) b.id,
];

Future<void> _edit(WidgetTester tester) async {
  await tester.tap(find.text(_l10n.edit));
  await tester.pumpAndSettle();
}

final _icons = [
  HomeBlock.icon('food'),
  HomeBlock.icon('shopping'),
  HomeBlock.icon('expenses'),
  HomeBlock.icon('calendar'),
];

void main() {
  testWidgets('renders blocks in layout order with all-apps tile', (
    tester,
  ) async {
    await _pump(
      tester,
      home: [
        HomeBlock.icon('food'),
        HomeBlock.icon('shopping'),
        HomeBlock.widget('inventory'),
        HomeBlock.icon('expenses'),
      ],
      usable: const {'food', 'shopping', 'inventory', 'expenses'},
    );

    Offset at(String text) => tester.getCenter(find.text(text));
    final food = at(_label(HoomiModule.food));
    final shopping = at(_label(HoomiModule.shopping));
    final inventory = at(_label(HoomiModule.inventory));
    final expenses = at(_label(HoomiModule.expenses));
    final allApps = at(_l10n.shellAllApps);

    // Row 0: food, shopping, then the 2×2 widget; dense packing back-fills
    // row 1 with expenses and the All apps tile.
    expect(food.dy, shopping.dy);
    expect(food.dx, lessThan(shopping.dx));
    expect(inventory.dx, greaterThan(shopping.dx));
    expect(expenses.dy, greaterThan(food.dy));
    expect(expenses.dx, moreOrLessEquals(food.dx));
    expect(allApps.dy, expenses.dy);
    expect(allApps.dx, moreOrLessEquals(shopping.dx));
    // The widget card shows its body (inventory count).
    expect(find.text('48'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('edit mode shows remove badges and Done', (tester) async {
    await _pump(tester, home: _icons);
    expect(find.byTooltip(_l10n.homeRemoveFromHome), findsNothing);

    await _edit(tester);
    expect(find.byTooltip(_l10n.homeRemoveFromHome), findsNWidgets(4));
    expect(find.text(_l10n.homeEditHint), findsOneWidget);
    expect(find.text(_l10n.shellDone), findsOneWidget);
    expect(find.text(_l10n.edit), findsNothing);
    expect(find.text(_l10n.shellAllApps), findsNothing);
    expect(find.byType(Wiggle), findsNWidgets(4));
    // Badges are labelled 44 px targets (sizes: `remove badge` test).
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

    await tester.tap(find.text(_l10n.shellDone));
    await tester.pumpAndSettle();
    expect(find.byTooltip(_l10n.homeRemoveFromHome), findsNothing);
    expect(find.text(_l10n.shellAllApps), findsOneWidget);
    expect(find.text(_l10n.edit), findsOneWidget);
  });

  testWidgets('remove badge removes block', (tester) async {
    final c = await _pump(tester, home: _icons);
    await _edit(tester);

    final badge = find.byTooltip(_l10n.homeRemoveFromHome).first;
    expect(tester.getSize(badge).width, greaterThanOrEqualTo(44));
    await tester.tap(badge);
    await tester.pump();
    expect(_ids(c), ['shopping', 'expenses', 'calendar']);
    expect(find.text(_label(HoomiModule.food)), findsNothing);
    expect(
      find.text(_l10n.homeRemovedToast(_label(HoomiModule.food))),
      findsOneWidget,
    );
    // Let the toast time out.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('tap in edit opens block sheet', (tester) async {
    await _pump(tester, home: _icons);

    await _edit(tester);
    await tester.tap(find.text(_label(HoomiModule.shopping)));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeBlockSheetPrompt), findsOneWidget);
  });

  testWidgets('drag first icon onto third reorders', (tester) async {
    final c = await _pump(tester, home: _icons);
    await _edit(tester);

    final from = tester.getCenter(find.byType(ModIcon).at(0));
    final to = tester.getCenter(find.byType(ModIcon).at(2));
    final gesture = await tester.startGesture(from);
    // Edit mode picks a block up after a short hold.
    await tester.pump(const Duration(milliseconds: 200));
    await gesture.moveBy(const Offset(12, 0));
    await tester.pump();
    await gesture.moveTo(to);
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();

    expect(_ids(c), ['shopping', 'expenses', 'food', 'calendar']);
  });

  testWidgets('long-press drag outside edit mode enters edit mode', (
    tester,
  ) async {
    await _pump(tester, home: _icons);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(ModIcon).first),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_l10n.shellDone), findsOneWidget);
    await gesture.moveBy(const Offset(0, 20));
    await tester.pump();
    expect(_faded(tester), 1, reason: 'the dragged block is drawn at .35');
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.byTooltip(_l10n.homeRemoveFromHome), findsNWidgets(4));
    expect(_faded(tester), 0, reason: 'opacity is back after the drop');
  });

  testWidgets('a quick swipe over blocks in edit mode scrolls the page', (
    tester,
  ) async {
    await _pump(
      tester,
      home: [..._icons, HomeBlock.widget('inventory', HomeBlockSize.wide)],
      usable: const {'food', 'shopping', 'expenses', 'calendar', 'inventory'},
      size: const Size(390, 400),
    );
    await _edit(tester);

    final scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    expect(scrollable.position.pixels, 0);
    await tester.fling(find.byType(ModIcon).first, const Offset(0, -150), 1500);
    await tester.pumpAndSettle();
    expect(scrollable.position.pixels, greaterThan(0));
    expect(_faded(tester), 0);
  });

  testWidgets('dragging the corner handle resizes at once, page stays put', (
    tester,
  ) async {
    final c = await _pump(
      tester,
      home: [HomeBlock.widget('inventory'), ..._icons],
      usable: const {'food', 'shopping', 'expenses', 'calendar', 'inventory'},
      // Short enough that the page can scroll, tall enough to show the corner.
      size: const Size(390, 700),
    );
    await _edit(tester);

    final scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    // No hold: down, then straight down-and-right in a few moves.
    final gesture = await tester.startGesture(
      tester.getCenter(find.byIcon(Icons.open_in_full_rounded)),
    );
    for (var i = 0; i < 6; i++) {
      await gesture.moveBy(const Offset(8, 24));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();

    final b = c.state.home.firstWhere((b) => b.id == 'inventory');
    expect(b.grid, 2);
    expect(b.rows, greaterThan(4), reason: 'grew taller than the 4 default');
    expect(b.cols, greaterThan(4), reason: 'and wider than half the width');
    expect(scrollable.position.pixels, 0, reason: 'the page did not scroll');
  });

  testWidgets('hovering an icon over a wide block swaps once', (tester) async {
    final c = await _pump(
      tester,
      home: [
        HomeBlock.icon('food'),
        HomeBlock.icon('shopping'),
        HomeBlock.widget('inventory', HomeBlockSize.wide),
        HomeBlock.icon('expenses'),
      ],
      usable: const {'food', 'shopping', 'inventory', 'expenses'},
    );
    await _edit(tester);

    // Expenses back-fills row 0 either way, so the pointer stays over the
    // wide card after the swap; without the once-per-entry rule every move
    // would swap them back.
    final gesture = await tester.startGesture(
      tester.getCenter(find.text(_label(HoomiModule.expenses))),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await gesture.moveBy(const Offset(0, 12));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.text('48')));
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      await gesture.moveBy(const Offset(6, 0));
      await tester.pump();
    }
    await gesture.up();
    await tester.pumpAndSettle();

    expect(c.reorders, 1);
    expect(_ids(c), ['food', 'shopping', 'expenses', 'inventory']);
  });

  testWidgets('in edit mode a Today row opens the block sheet, no action', (
    tester,
  ) async {
    await _pump(
      tester,
      home: [HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide)],
      overrides: [
        todayAttentionProvider.overrideWith(
          (ref) async => [
            AttentionItem(
              id: 'a1',
              module: HoomiModule.food,
              title: 'Milk expires',
              subtitle: 'Fridge',
              actionLabel: 'Got it',
              kind: AttentionKind.acknowledge,
              due: DateTime.now(),
              overdue: false,
            ),
          ],
        ),
      ],
    );
    await tester.pump();
    // The card header says just "Today" (design), not the list's name.
    expect(find.text(_l10n.homeTodayTitle), findsOneWidget);
    expect(find.text(_l10n.todayBlockTitle), findsNothing);

    await _edit(tester);
    // The row ignores pointers in edit mode, so the tap lands on the card.
    await tester.tap(find.text('Milk expires'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeBlockSheetPrompt), findsOneWidget);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(DashboardScreen)),
    );
    expect(container.read(attentionDismissedProvider), isEmpty);
  });

  testWidgets('tablet width keeps the phone gaps', (tester) async {
    await _pump(
      tester,
      home: [
        for (final m in const [
          'food',
          'shopping',
          'expenses',
          'calendar',
          'inventory',
          'locations',
          'tags',
        ])
          HomeBlock.icon(m),
      ],
      usable: const {
        'food',
        'shopping',
        'expenses',
        'calendar',
        'inventory',
        'locations',
        'tags',
      },
      size: const Size(700, 1200),
    );

    final icons = find.byType(ModIcon);
    // 6 columns: the 7th icon starts row 1, 96 + 14 below row 0.
    expect(
      tester.getTopLeft(icons.at(6)).dy - tester.getTopLeft(icons.at(0)).dy,
      110,
    );
    // Columns 8 apart: 700 − 2 × 16 side padding = 668 for 6 cells + 5 gaps.
    final dx =
        tester.getTopLeft(icons.at(1)).dx - tester.getTopLeft(icons.at(0)).dx;
    expect(dx, moreOrLessEquals((668 - 5 * 8) / 6 + 8, epsilon: 0.01));
  });

  testWidgets('pull-to-refresh refreshes the printing block', (tester) async {
    final spools = _Spools();
    await _pump(
      tester,
      home: [HomeBlock.widget('printing')],
      usable: const {'printing'},
      overrides: [
        printingSpoolsControllerProvider.overrideWith((ref) => spools),
      ],
    );

    await tester.fling(find.byType(ListView), const Offset(0, 300), 1000);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(spools.refreshes, 1);
    // Let the real (offline) loads it also starts fail, then unmount.
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('the subscriptions block opens the module (D4 audit)', (
    tester,
  ) async {
    // The old dashboard widget's one action was "open Subscriptions"; the
    // block itself does that now.
    final id = HoomiModule.subscriptionTracker.id;
    await _pump(
      tester,
      home: [HomeBlock.widget(id, HomeBlockSize.wide)],
      usable: {id},
      overrides: [
        subscriptionTrackerStatsProvider.overrideWith(
          (ref) => Completer<SubscriptionTrackerStats>().future,
        ),
      ],
      routes: [
        GoRoute(
          path: Routes.subscriptionTrackerRoot_,
          builder: (context, state) => const Text('at:subscriptions'),
        ),
      ],
    );

    await tester.tap(find.text(_label(HoomiModule.subscriptionTracker)));
    await tester.pumpAndSettle();
    expect(find.text('at:subscriptions'), findsOneWidget);
  });

  testWidgets('disabled module block is not rendered', (tester) async {
    final c = await _pump(
      tester,
      home: _icons,
      usable: const {'food', 'expenses', 'calendar'},
    );

    expect(find.text(_label(HoomiModule.shopping)), findsNothing);
    expect(find.text(_label(HoomiModule.food)), findsOneWidget);
    // The layout keeps it for when the module comes back.
    expect(_ids(c), contains('shopping'));
  });

  testWidgets('reports.overview is not rendered without Reports', (
    tester,
  ) async {
    final c = await _pump(
      tester,
      home: [
        ..._icons,
        HomeBlock.widget('reports.overview', HomeBlockSize.wide),
      ],
    );

    expect(find.text(_l10n.homeLegacyAnalytics), findsNothing);
    expect(find.text(_label(HoomiModule.food)), findsOneWidget);
    expect(_ids(c), contains('reports.overview'));
  });

  testWidgets('empty Home shows only All apps and Edit', (tester) async {
    await _pump(tester, home: const []);

    expect(find.byType(ModIcon), findsNothing);
    expect(find.text(_l10n.shellAllApps), findsOneWidget);
    expect(find.text(_l10n.edit), findsOneWidget);
  });

  testWidgets('greeting uses first name', (tester) async {
    final now = DateTime.now();
    await _pump(tester, home: _icons);

    expect(find.text(dashboardGreeting(_l10n, 'Anna', now)), findsOneWidget);
    expect(find.text(DateFormat.MMMMEEEEd('en').format(now)), findsOneWidget);
  });
}
