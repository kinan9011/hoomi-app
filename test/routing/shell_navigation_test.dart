import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';
import 'package:hoomi_app/core/routing/bottom_nav_destinations.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';

String _concrete(String path) =>
    path.split('/').map((s) => s.startsWith(':') ? 'abc-123' : s).join('/');

void main() {
  group('manifest navigation integrity', () {
    test('no two routes share a path', () {
      final seen = <String, String>{};
      for (final r in routeManifest) {
        expect(
          seen.containsKey(r.path),
          isFalse,
          reason: '${r.id} duplicates ${seen[r.path]} at ${r.path}',
        );
        seen[r.path] = r.id;
      }
    });

    test('drawer never lists the same destination twice', () {
      final paths = drawerEntries().map((r) => r.path).toList();
      expect(paths.toSet().length, paths.length);
    });

    test('every child path sits under its parent path', () {
      final byId = {for (final r in routeManifest) r.id: r};
      for (final r in routeManifest.where((r) => r.parent != null)) {
        final parent = byId[r.parent];
        expect(parent, isNotNull, reason: '${r.id} parent ${r.parent}');
        expect(
          r.path.startsWith('${parent!.path}/'),
          isTrue,
          reason: '${r.id} (${r.path}) not under ${parent.path}',
        );
      }
    });

    test('every screen route resolves in the router (no silent bounce)', () {
      final router = GoRouter(
        routes: [
          buildShell(() => false, routeManifest),
          ...standaloneTopLevelRoutes,
          scanRoute,
          foodBarcodeRoute,
          printingQRScanRoute,
          appearanceRoute,
          syncDiagnosticsRoute,
        ],
      );
      addTearDown(router.dispose);

      final unresolved = <String>[];
      for (final r in routeManifest) {
        if (r.redirectTo != null) continue;
        // Auth/admin/public routes are registered separately in app_router.
        if (const {
          'loading', 'currenciesBootstrap', 'login', 'register', //
          'verifyTwoFactor', 'forgotPassword', 'blocked', 'onboarding',
          'scan', 'sharedView', 'signOut',
        }.contains(r.id)) {
          continue;
        }
        if (r.id.startsWith('admin')) continue;
        final match = router.configuration.findMatch(
          Uri.parse(_concrete(r.path)),
        );
        if (match.isError || match.matches.isEmpty) {
          unresolved.add('${r.id} (${r.path})');
        }
      }
      expect(unresolved, isEmpty);
    });
  });

  group('shellLeading', () {
    Widget harness() {
      final router = GoRouter(
        initialLocation: '/root',
        routes: [
          ShellRoute(
            builder: (context, state, child) => Scaffold(
              drawer: const Drawer(child: Text('module drawer')),
              body: child,
            ),
            routes: [
              GoRoute(
                path: '/root',
                builder: (context, state) => Scaffold(
                  appBar: AppBar(
                    leading: shellLeading(context),
                    title: const Text('Root'),
                  ),
                  body: TextButton(
                    onPressed: () => context.push('/root/child'),
                    child: const Text('open child'),
                  ),
                ),
                routes: [
                  GoRoute(
                    path: 'child',
                    builder: (context, state) => Scaffold(
                      appBar: AppBar(
                        leading: shellLeading(context),
                        title: const Text('Child'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      return MaterialApp.router(routerConfig: router);
    }

    testWidgets('branch root gets a menu button that opens the drawer', (
      tester,
    ) async {
      await tester.pumpWidget(harness());
      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
      expect(find.byType(BackButton), findsNothing);

      await tester.tap(find.byIcon(Icons.menu_rounded));
      await tester.pumpAndSettle();
      expect(find.text('module drawer'), findsOneWidget);
    });

    testWidgets('pushed page gets a back button instead', (tester) async {
      await tester.pumpWidget(harness());
      await tester.tap(find.text('open child'));
      await tester.pumpAndSettle();

      expect(find.byType(BackButton), findsOneWidget);
      expect(find.byIcon(Icons.menu_rounded), findsNothing);
    });
  });

  group('bottom bar tab set (D2)', () {
    test('Home, the user slots in order, then More', () {
      final routes = bottomNavFor(const [
        'locations',
        'food',
        'shopping',
      ]).map((d) => d.route).toList();
      expect(routes, [
        Routes.dashboard_,
        Routes.locations_,
        Routes.pantryRoot_,
        Routes.shoppingRoot_,
        Routes.more_,
      ]);
    });

    test('unknown slot ids are skipped', () {
      expect(bottomNavFor(const ['nope']).map((d) => d.route), [
        Routes.dashboard_,
        Routes.more_,
      ]);
    });

    test('every tab route is a tab root (bar, drawer swipe, back → Home)', () {
      final all = bottomNavFor([
        for (final m in HoomiModule.values)
          if (m.group != null) m.id,
      ]).map((d) => d.route);
      for (final r in all) {
        expect(isTabRoot(r), isTrue, reason: r);
      }
      // Supplies nests under /pantry in the manifest; the food list is a
      // sub-page of the Pantry tab (/pantry).
      expect(isBranchRoot(Routes.pantrySupplies_), isFalse);
      expect(isTabRoot(Routes.pantrySupplies_), isTrue);
      expect(isTabRoot(Routes.pantryRoot_), isTrue);
      expect(isTabRoot(Routes.pantryFood_), isFalse);
      expect(isTabRoot(Routes.expensesCategories_), isFalse);
    });

    test('active tab is the longest route prefix', () {
      final tabs = bottomNavFor(const ['food']);
      expect(activeDestination(tabs, '/pantry/food/42')?.route, '/pantry');
      expect(activeDestination(tabs, '/pantry/supplies')?.route, '/pantry');
      final both = bottomNavFor(const ['food', 'supplies']);
      expect(
        activeDestination(both, '/pantry/supplies/7')?.route,
        '/pantry/supplies',
      );
      expect(activeDestination(both, '/pantry/food/42')?.route, '/pantry');
      expect(activeDestination(tabs, Routes.dashboard_)?.route, '/dashboard');
      expect(activeDestination(tabs, '/settings'), isNull);
    });
  });
}
