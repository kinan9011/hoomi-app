import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _Auth extends AuthController {
  _Auth({required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: 'u1',
        name: 'U',
        email: 'u@example.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'g1',
        isOwner: false,
        permissions: ['items:create'],
      ),
    );
  }

  @override
  Future<void> checkSession() async {}
}

/// [bar] as the app bar of a pushed page above a home page with a drawer.
Future<void> _pump(
  WidgetTester tester,
  PreferredSizeWidget Function(BuildContext) bar, {
  double width = 390,
  bool pushed = false,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => _Auth(read: ref.read)),
        usableModulesProvider.overrideWithValue(const {'inventory'}),
      ],
      child: MaterialApp(
        theme: glassTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            drawer: const Drawer(child: Text('the drawer')),
            appBar: pushed ? null : bar(context),
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => Scaffold(
                      appBar: bar(context),
                      body: const Text('child page'),
                    ),
                  ),
                ),
                child: const Text('push'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  if (pushed) {
    await tester.tap(find.text('push'));
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('compact shows menu, centred title, search', (tester) async {
    await _pump(tester, (_) => const GlassTopBar(title: Text('Money')));

    expect(find.byTooltip('Open menu'), findsOneWidget);
    expect(find.byTooltip('Search'), findsOneWidget);
    final title = tester.getCenter(find.text('Money'));
    final bar = tester.getRect(find.byType(GlassTopBar));
    // Centred between the 44 px menu and search buttons.
    expect((title.dx - bar.center.dx).abs(), lessThan(1));
    expect(find.text('Search anything'), findsNothing);

    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    expect(find.text('the drawer'), findsOneWidget);
  });

  testWidgets('menu is left out when no drawer is reachable', (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpGlass(
      tester,
      const GlassTopBar(title: Text('Money')),
      scroll: false,
    );
    expect(find.byTooltip('Open menu'), findsNothing);
  });

  testWidgets('back leading pops', (tester) async {
    await _pump(
      tester,
      (context) => shellTopBar(context, title: 'Detail'),
      pushed: true,
    );

    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byTooltip('Open menu'), findsNothing);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('child page'), findsNothing);
    // At the root nothing is below: shellTopBar picks the menu.
    expect(find.text('push'), findsOneWidget);
  });

  testWidgets('close leading uses onLeading', (tester) async {
    var closed = 0;
    await _pump(
      tester,
      (_) => GlassTopBar(
        leading: TopBarLeading.close,
        onLeading: () => closed++,
        title: const Text('New'),
      ),
    );
    await tester.tap(find.byTooltip('Close'));
    expect(closed, 1);
  });

  testWidgets('expanded shows search pill, bell, Add button', (tester) async {
    await _pump(
      tester,
      (_) =>
          const GlassTopBar(leading: TopBarLeading.back, title: Text('Money')),
      width: 1440,
    );

    expect(find.text('Search anything'), findsOneWidget);
    expect(find.text('Ctrl K'), findsOneWidget);
    expect(find.byTooltip('Notifications'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    // Desktop back is a labelled glass button; title is left-aligned.
    expect(find.text('Back'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Money')).dx,
      lessThan(tester.getTopLeft(find.text('Search anything')).dx),
    );
    expect(find.byTooltip('Open menu'), findsNothing);
    expect(tester.getSize(find.byType(ShellSearchPill)).width, 280);
  });

  testWidgets('macOS shows the ⌘K hint', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await _pump(tester, (_) => const GlassTopBar(), width: 1440);
    expect(find.text('⌘K'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('search pill opens search overlay', (tester) async {
    await _pump(tester, (_) => const GlassTopBar(), width: 1440);

    await tester.tap(find.byType(ShellSearchPill));
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsOneWidget);
  });

  testWidgets('Add opens quick add', (tester) async {
    await _pump(tester, (_) => const GlassTopBar(), width: 1440);

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.text('What do you want to add?'), findsOneWidget);
    expect(find.text('Something I own'), findsOneWidget);
  });

  testWidgets('Home add button opens quick add on phones', (tester) async {
    await _pump(tester, (_) => const GlassTopBar(actions: [ShellAddButton()]));

    await tester.tap(find.byTooltip('Add something'));
    await tester.pumpAndSettle();
    expect(find.text('What do you want to add?'), findsOneWidget);
  });
}
