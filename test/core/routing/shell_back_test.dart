import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';

/// Minimal StatefulShellRoute whose shell AppBar uses [shellBack], like
/// AdaptiveShell's back-button chrome.
GoRouter _router(String initialLocation) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => shellBack(context, shell)),
        ),
        body: shell,
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/root',
              builder: (_, _) => const Text('root page'),
              routes: [
                GoRoute(
                  path: 'child',
                  builder: (_, _) => const Text('child page'),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);

void main() {
  testWidgets('pops a page pushed inside the branch navigator', (
    tester,
  ) async {
    final router = _router('/root');
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.push('/root/child');
    await tester.pumpAndSettle();
    expect(find.text('child page'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('root page'), findsOneWidget);
    expect(find.text('child page'), findsNothing);
  });

  testWidgets('deep link with nothing beneath falls back to branch root', (
    tester,
  ) async {
    final router = _router('/root/child');
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('root page'), findsOneWidget);
  });
}
