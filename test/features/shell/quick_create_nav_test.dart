import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/shell/widgets/quick_create_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<GoRouter> _pumpSheet(WidgetTester tester) async {
  Widget page(GoRouterState s) => Scaffold(body: Text('at ${s.uri}'));
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                builder: (_) => const QuickCreateSheet(
                  canItems: true,
                  canLocations: true,
                  canTags: true,
                  canWardrobe: true,
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
      GoRoute(path: '/locations', builder: (_, s) => page(s)),
      GoRoute(path: '/tags', builder: (_, s) => page(s)),
      GoRoute(path: '/items/new', builder: (_, s) => page(s)),
      GoRoute(path: '/wardrobe/items/new', builder: (_, s) => page(s)),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('Tag opens tag create, not the locations list', (tester) async {
    await _pumpSheet(tester);
    await tester.tap(find.byIcon(Icons.label_outlined));
    await tester.pumpAndSettle();
    expect(find.text('at /tags?create=1'), findsOneWidget);
  });

  testWidgets('Location opens location create', (tester) async {
    await _pumpSheet(tester);
    await tester.tap(find.byIcon(Icons.location_on_outlined));
    await tester.pumpAndSettle();
    expect(find.text('at /locations?create=1'), findsOneWidget);
  });

  testWidgets('Item pushes so back returns to origin', (tester) async {
    final router = await _pumpSheet(tester);
    await tester.tap(find.byIcon(Icons.inventory_2_outlined));
    await tester.pumpAndSettle();
    expect(find.text('at /items/new'), findsOneWidget);
    expect(router.canPop(), isTrue);
  });

  testWidgets('Wardrobe item opens wardrobe item create (Wave 4)', (
    tester,
  ) async {
    final router = await _pumpSheet(tester);
    await tester.tap(find.byIcon(Icons.checkroom_outlined));
    await tester.pumpAndSettle();
    expect(find.text('at /wardrobe/items/new'), findsOneWidget);
    expect(router.canPop(), isTrue);
  });
}
