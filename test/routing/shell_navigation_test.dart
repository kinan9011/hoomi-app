import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/core/routing/shell_factory.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';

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
      expect(find.byIcon(Icons.menu), findsOneWidget);
      expect(find.byType(BackButton), findsNothing);

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      expect(find.text('module drawer'), findsOneWidget);
    });

    testWidgets('pushed page gets a back button instead', (tester) async {
      await tester.pumpWidget(harness());
      await tester.tap(find.text('open child'));
      await tester.pumpAndSettle();

      expect(find.byType(BackButton), findsOneWidget);
      expect(find.byIcon(Icons.menu), findsNothing);
    });
  });
}
