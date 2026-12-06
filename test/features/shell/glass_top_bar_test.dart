import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart'
    show HButton, HIconButton;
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

  testWidgets('desktop bar keeps the search pill label readable at 2x German', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 900);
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
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Scaffold(
            body: Column(
              children: [
                GlassTopBar(
                  leading: TopBarLeading.none,
                  actions: [
                    HIconButton(
                      icon: Icons.refresh_rounded,
                      label: 'Refresh',
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    // The pill's label used to be squeezed to ~66 px at 2x text.
    expect(
      tester.getSize(find.text('Alles durchsuchen')).width,
      greaterThan(100),
    );
    // Still pushed to the trailing edge.
    expect(
      tester.getRect(find.byType(ShellSearchPill)).right,
      greaterThan(500),
    );
  });

  for (final title in [null, 'Detail']) {
    testWidgets('desktop back stays at the start (LTR), '
        '${title == null ? 'no title' : 'with title'}', (tester) async {
      await _pump(
        tester,
        (context) =>
            shellTopBar(context, title: title, leading: TopBarLeading.back),
        width: 1200,
        pushed: true,
      );
      final back = tester.getRect(find.widgetWithText(HButton, 'Back'));
      final pill = tester.getRect(find.byType(ShellSearchPill));
      // Back at the left edge, the search pill well after it.
      expect(back.left, lessThan(100));
      expect(pill.left, greaterThan(back.right + 100));
    });
  }

  testWidgets('desktop back is mirrored to the right edge in RTL', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final title in [null, 'Detail']) {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((ref) => _Auth(read: ref.read)),
            usableModulesProvider.overrideWithValue(const {'inventory'}),
          ],
          child: MaterialApp(
            theme: glassTheme(),
            locale: const Locale('ar'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Column(
                children: [
                  GlassTopBar(
                    leading: TopBarLeading.back,
                    title: title == null ? null : Text(title),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      final back = tester.getRect(find.byType(HButton).first);
      final pill = tester.getRect(find.byType(ShellSearchPill));
      expect(back.right, greaterThan(1100));
      expect(pill.right, lessThan(back.left - 100));
    }
  });

  group('shell actions opt-out', () {
    testWidgets('desktop close bar leaves out search, bell and Add', (
      tester,
    ) async {
      await _pump(
        tester,
        (context) => shellTopBar(
          context,
          title: 'New item',
          leading: TopBarLeading.close,
        ),
        width: 1440,
      );
      expect(find.byType(ShellSearchPill), findsNothing);
      expect(find.byTooltip('Notifications'), findsNothing);
      expect(find.text('Add'), findsNothing);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('phone close bar leaves out the search button', (tester) async {
      await _pump(
        tester,
        (_) => const GlassTopBar(
          leading: TopBarLeading.close,
          title: Text('New item'),
        ),
      );
      expect(find.byTooltip('Search'), findsNothing);
      expect(find.byTooltip('Close'), findsOneWidget);
    });

    testWidgets('showShellActions overrides the leading default', (
      tester,
    ) async {
      await _pump(
        tester,
        (_) => GlassTopBar(
          leading: TopBarLeading.back,
          showShellActions: false,
          actions: [
            HIconButton(icon: Icons.edit, label: 'Edit', onPressed: () {}),
          ],
        ),
        width: 1440,
      );
      expect(find.byType(ShellSearchPill), findsNothing);
      expect(find.byTooltip('Notifications'), findsNothing);
      expect(find.byTooltip('Edit'), findsOneWidget);

      await _pump(
        tester,
        (_) => const GlassTopBar(
          leading: TopBarLeading.close,
          showShellActions: true,
        ),
        width: 1440,
      );
      expect(find.byType(ShellSearchPill), findsOneWidget);
    });

    testWidgets('desktop layout starts at the expanded breakpoint (900)', (
      tester,
    ) async {
      await _pump(tester, (_) => const GlassTopBar(), width: 899);
      expect(find.byType(ShellSearchPill), findsNothing);
      await _pump(tester, (_) => const GlassTopBar(), width: 900);
      expect(find.byType(ShellSearchPill), findsOneWidget);
    });
  });

  group('GlassFormTopBar', () {
    testWidgets('phone: close, centred title, accent check Save', (
      tester,
    ) async {
      var saved = 0;
      await _pump(
        tester,
        (_) => GlassFormTopBar(
          title: 'New item',
          showSave: true,
          onSave: () => saved++,
        ),
      );
      final title = tester.getCenter(find.text('New item'));
      final bar = tester.getRect(find.byType(GlassFormTopBar));
      expect((title.dx - bar.center.dx).abs(), lessThan(1));
      expect(find.byTooltip('Search'), findsNothing);
      await tester.tap(find.byTooltip('Save'));
      expect(saved, 1);
    });

    testWidgets('desktop: small Save pill, no shell actions', (tester) async {
      var saved = 0;
      await _pump(
        tester,
        (_) => GlassFormTopBar(
          title: 'New item',
          showSave: true,
          saveLabel: 'Save item',
          onSave: () => saved++,
        ),
        width: 1440,
      );
      expect(find.byType(ShellSearchPill), findsNothing);
      expect(find.byTooltip('Notifications'), findsNothing);
      final save = find.widgetWithText(HButton, 'Save item');
      expect(save, findsOneWidget);
      expect(tester.getSize(save).height, greaterThanOrEqualTo(44));
      // Title start-aligned after Close.
      expect(
        tester.getTopLeft(find.text('New item')).dx,
        lessThan(tester.getTopLeft(save).dx),
      );
      await tester.tap(save);
      expect(saved, 1);
    });

    testWidgets('no Save without showSave; null onSave disables it', (
      tester,
    ) async {
      await _pump(
        tester,
        (_) => const GlassFormTopBar(title: 'Loading'),
        width: 1440,
      );
      expect(find.text('Save'), findsNothing);

      await _pump(
        tester,
        (_) => const GlassFormTopBar(title: 'Saving', showSave: true),
        width: 1440,
      );
      final button = tester.widget<HButton>(
        find.widgetWithText(HButton, 'Save'),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('close pops by default; onClose, closeEnabled, closeLabel', (
      tester,
    ) async {
      await _pump(
        tester,
        (_) => const GlassFormTopBar(title: 'Form'),
        pushed: true,
      );
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('child page'), findsNothing);

      var closed = 0;
      await _pump(
        tester,
        (_) => GlassFormTopBar(
          title: 'Form',
          closeLabel: 'Cancel recipe',
          onClose: () => closed++,
        ),
      );
      await tester.tap(find.byTooltip('Cancel recipe'));
      expect(closed, 1);

      await _pump(
        tester,
        (_) => GlassFormTopBar(
          title: 'Form',
          closeEnabled: false,
          onClose: () => closed++,
        ),
      );
      await tester.tap(find.byTooltip('Close'), warnIfMissed: false);
      expect(closed, 1);
    });

    testWidgets('action replaces the Save slot', (tester) async {
      await _pump(
        tester,
        (_) => GlassFormTopBar(
          title: 'Supply',
          showSave: true,
          action: HIconButton(
            icon: Icons.check_rounded,
            label: 'Save supply',
            accent: true,
            onPressed: () {},
          ),
        ),
        width: 1440,
      );
      expect(find.byTooltip('Save supply'), findsOneWidget);
      expect(find.widgetWithText(HButton, 'Save'), findsNothing);
    });
  });
}
