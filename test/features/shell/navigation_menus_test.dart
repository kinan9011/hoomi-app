import 'package:flutter/material.dart';
import 'dart:ui' show Tristate;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shell/widgets/desk_sidebar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_drawer.dart';
import 'package:hoomi_app/features/shell/widgets/nav_rows.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:dio/dio.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _FakeStore implements ShellLayoutStore {
  @override
  Future<ShellLayout?> read() async => null;

  @override
  Future<void> write(ShellLayout l) async {}

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

class _FakeSettingsRepo extends SettingsRepository {
  _FakeSettingsRepo() : super(Dio());

  @override
  Future<List<GroupInfo>> fetchAllGroups({CancelToken? cancelToken}) async =>
      const [GroupInfo(id: 'g1', name: 'Becker home')];
}

const _modules = {
  'inventory',
  'locations',
  'tags',
  'scanner',
  'food',
  'supplies',
  'shopping',
  'recipes',
  'printing',
  'utilities',
  'subscriptionTracker',
  'expenses',
  'calendar',
  'templates',
};

late GoRouter _router;

String get _location => _router.routerDelegate.currentConfiguration.uri.path;

/// Shell-like harness: a Scaffold with the drawer (and the sidebar beside
/// the content from 600 px) around a catch-all route.
Future<ShellLayoutController> _pump(
  WidgetTester tester, {
  double width = 390,
  double height = 1600,
  String initial = '/dashboard',
  ShellLayout? layout,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final controller = ShellLayoutController(_FakeStore());
  await controller.load();
  if (layout != null) controller.replaceAll(layout);

  Widget page(BuildContext context, GoRouterState s) =>
      Text('page ${s.uri.path}');
  _router = GoRouter(
    initialLocation: initial,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final route = state.uri.path;
          return Scaffold(
            drawer: GlassDrawer(currentRoute: route),
            body: Row(
              children: [
                if (width >= 600)
                  DeskSidebar(currentRoute: route, collapsed: width < 900),
                Expanded(
                  child: Column(
                    children: [
                      Builder(
                        builder: (context) => TextButton(
                          onPressed: () => Scaffold.of(context).openDrawer(),
                          child: const Text('open drawer'),
                        ),
                      ),
                      Expanded(child: child),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/:a',
            builder: page,
            routes: [
              GoRoute(
                path: ':b',
                builder: page,
                routes: [GoRoute(path: ':c', builder: page)],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  addTearDown(_router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        shellModulesProvider.overrideWithValue(_modules),
        shellLayoutControllerProvider.overrideWith((ref) => controller),
        activeGroupNotifierProvider.overrideWith(
          (ref) =>
              ActiveGroupNotifier()
                ..state = const GroupInfo(id: 'g1', name: 'Becker home'),
        ),
        activeGroupIdProvider.overrideWith((ref) => 'g1'),
        settingsRepositoryProvider.overrideWithValue(_FakeSettingsRepo()),
      ],
      child: MaterialApp.router(
        theme: glassTheme(),
        routerConfig: _router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) =>
            Directionality(textDirection: direction, child: child!),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

Future<void> _openDrawer(WidgetTester tester) async {
  await tester.tap(find.text('open drawer'));
  await tester.pumpAndSettle();
}

Finder _inDrawer(Finder f) =>
    find.descendant(of: find.byType(GlassDrawer), matching: f);

double _top(WidgetTester tester, String text) =>
    tester.getTopLeft(_inDrawer(find.text(text))).dy;

bool _selected(WidgetTester tester, String label) =>
    tester
        .getSemantics(find.bySemanticsLabel(label).last)
        .flagsCollection
        .isSelected ==
    Tristate.isTrue;

void main() {
  testWidgets('drawer lists pins before other apps and omits hidden', (
    tester,
  ) async {
    await _pump(
      tester,
      layout: defaultShellLayout().copyWith(
        sidebarPins: ['expenses', 'calendar'],
        sidebarHidden: ['templates'],
      ),
    );
    await _openDrawer(tester);

    expect(_inDrawer(find.text('Your apps')), findsOneWidget);
    // Fixed rows first, then pins in pin order, then the rest.
    expect(_top(tester, 'Rooms'), lessThan(_top(tester, 'Money')));
    expect(_top(tester, 'Money'), lessThan(_top(tester, 'Calendar')));
    expect(_top(tester, 'Calendar'), lessThan(_top(tester, 'Pantry')));
    expect(_inDrawer(find.text('Templates')), findsNothing);
    // The scanner has no app row; it lives on the bottom bar.
    expect(_inDrawer(find.text('Scan')), findsNothing);
  });

  testWidgets(
    'drawer expand chevron reveals expenses sub-pages and tapping one navigates',
    (tester) async {
      await _pump(tester);
      await _openDrawer(tester);

      expect(_inDrawer(find.text('Categories')), findsNothing);
      final money = find.ancestor(
        of: _inDrawer(find.text('Money')),
        matching: find.byType(Column),
      );
      await tester.tap(
        find.descendant(of: money.first, matching: find.byTooltip('Expand')),
      );
      await tester.pumpAndSettle();
      // Chevron only expands; it doesn't navigate.
      expect(_location, '/dashboard');
      for (final label in [
        'Accounts',
        'Transactions',
        'Categories',
        'Budgets',
        'Templates',
        'Format',
      ]) {
        expect(_inDrawer(find.text(label)), findsWidgets, reason: label);
      }

      await tester.ensureVisible(_inDrawer(find.text('Categories')));
      await tester.tap(_inDrawer(find.text('Categories')));
      await tester.pumpAndSettle();
      expect(_location, '/expenses/categories');
      expect(find.byType(GlassDrawer), findsNothing);
    },
  );

  testWidgets('3D printing, Shopping and Pantry keep their sub-pages', (
    tester,
  ) async {
    await _pump(tester);
    await _openDrawer(tester);

    Future<void> expand(String module) async {
      final row = find.ancestor(
        of: _inDrawer(find.text(module)),
        matching: find.byType(Column),
      );
      await tester.ensureVisible(_inDrawer(find.text(module)));
      await tester.tap(
        find.descendant(of: row.first, matching: find.byTooltip('Expand')),
      );
      await tester.pumpAndSettle();
    }

    await expand('3D printing');
    expect(_inDrawer(find.text('Printers')), findsOneWidget);
    await expand('Shopping');
    expect(_inDrawer(find.text('Stores')), findsOneWidget);
    // Pantry opens the Pantry screen; the food list is its sub-page.
    await expand('Pantry');
    expect(_inDrawer(find.text('Food')), findsOneWidget);
    expect(_inDrawer(find.text('Overview')), findsNothing);
  });

  testWidgets('module row opens its root page; chevron only toggles', (
    tester,
  ) async {
    await _pump(tester);
    await _openDrawer(tester);

    await tester.tap(_inDrawer(find.text('Money')));
    await tester.pumpAndSettle();
    expect(_location, '/expenses');

    await _openDrawer(tester);
    // Navigating in expanded the group; the chevron collapses it.
    expect(_inDrawer(find.text('Accounts')), findsOneWidget);
    await tester.tap(_inDrawer(find.byTooltip('Collapse')).first);
    await tester.pumpAndSettle();
    expect(_inDrawer(find.text('Accounts')), findsNothing);
    expect(_location, '/expenses');
  });

  testWidgets('deep route keeps its sub-page highlighted', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester, initial: '/expenses/wallets/42');
    await _openDrawer(tester);

    expect(_selected(tester, 'Accounts'), isTrue);
    expect(_selected(tester, 'Transactions'), isFalse);
    expect(_selected(tester, 'Money'), isFalse);
    handle.dispose();
  });

  testWidgets('All apps row opens the All apps sheet', (tester) async {
    await _pump(tester);
    await _openDrawer(tester);

    await tester.ensureVisible(_inDrawer(find.text('All apps')));
    await tester.tap(_inDrawer(find.text('All apps')));
    await tester.pumpAndSettle();
    expect(find.byType(GlassDrawer), findsNothing);
    expect(
      find.text('Choose up to 3 shortcuts for the bottom bar.'),
      findsOneWidget,
    );
  });

  testWidgets('expand chevron is its own semantics node', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester);
    await _openDrawer(tester);

    expect(find.bySemanticsLabel('Money'), findsOneWidget);
    expect(_inDrawer(find.bySemanticsLabel('Expand')), findsWidgets);
    handle.dispose();
  });

  testWidgets('Settings row goes to /more', (tester) async {
    await _pump(tester);
    await _openDrawer(tester);

    await tester.ensureVisible(_inDrawer(find.text('Settings')));
    await tester.tap(_inDrawer(find.text('Settings')));
    await tester.pumpAndSettle();
    expect(_location, '/more');
  });

  testWidgets('household header opens switcher sheet', (tester) async {
    await _pump(tester);
    await _openDrawer(tester);

    expect(_inDrawer(find.text('Becker home')), findsOneWidget);
    await tester.tap(_inDrawer(find.text('Becker home')));
    await tester.pumpAndSettle();
    expect(find.text('Switch Collection'), findsOneWidget);
  });

  testWidgets('sidebar shows Favourites and All apps sections at 1440', (
    tester,
  ) async {
    await _pump(
      tester,
      width: 1440,
      height: 900,
      layout: defaultShellLayout().copyWith(sidebarPins: ['expenses']),
    );

    final sidebar = find.byType(DeskSidebar);
    Finder inSidebar(String t) =>
        find.descendant(of: sidebar, matching: find.text(t));
    expect(tester.getSize(sidebar).width, 288);
    expect(inSidebar('Favourites'), findsOneWidget);
    expect(inSidebar('All apps'), findsOneWidget);
    expect(inSidebar('Scan a code'), findsOneWidget);
    expect(
      tester.getTopLeft(inSidebar('Money')).dy,
      lessThan(tester.getTopLeft(inSidebar('All apps')).dy),
    );
    expect(
      tester.getTopLeft(inSidebar('All apps')).dy,
      lessThan(tester.getTopLeft(inSidebar('Calendar')).dy),
    );

    await tester.tap(inSidebar('Calendar'));
    await tester.pumpAndSettle();
    expect(_location, '/calendar');
  });

  // NavRow puts `selected` on its Semantics node (asserted for drawer rows
  // in 'deep route keeps its sub-page highlighted'); the sidebar uses the
  // same rows.
  testWidgets('sidebar marks only the active row selected', (tester) async {
    await _pump(tester, width: 1440, height: 900, initial: '/calendar');

    bool selected(String label) => tester
        .widget<NavRow>(
          find.descendant(
            of: find.byType(DeskSidebar),
            matching: find.byWidgetPredicate(
              (w) => w is NavRow && w.label == label,
            ),
          ),
        )
        .selected;
    expect(selected('Calendar'), isTrue);
    expect(selected('Items'), isFalse);
    expect(selected('Home'), isFalse);
  });

  testWidgets('collapsed rail at 700 shows icons with tooltips', (
    tester,
  ) async {
    await _pump(tester, width: 700, height: 900);

    final rail = find.byType(DeskSidebar);
    expect(tester.getSize(rail).width, 76);
    // Icon-only: no visible labels, every row has a tooltip.
    expect(
      find.descendant(of: rail, matching: find.text('Money')),
      findsNothing,
    );
    for (final t in ['Home', 'Items', 'Rooms', 'Scan a code', 'Money']) {
      expect(
        find.descendant(of: rail, matching: find.byTooltip(t)),
        findsOneWidget,
        reason: t,
      );
    }
    await tester.tap(
      find.descendant(of: rail, matching: find.byTooltip('Money')),
    );
    await tester.pumpAndSettle();
    expect(_location, '/expenses');
  });

  testWidgets('landscape phone rail (700x300) scrolls without overflow', (
    tester,
  ) async {
    await _pump(tester, width: 700, height: 300);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.descendant(
        of: find.byType(DeskSidebar),
        matching: find.byTooltip('Settings'),
      ),
      100,
      scrollable: find
          .descendant(
            of: find.byType(DeskSidebar),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('RTL: drawer slides in from the right', (tester) async {
    await _pump(tester, direction: TextDirection.rtl);
    await _openDrawer(tester);

    final rect = tester.getRect(find.byType(GlassDrawer));
    expect(rect.right, 390);
    expect(rect.left, greaterThan(0));
  });
}
