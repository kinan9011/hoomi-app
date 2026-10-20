import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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

class _Auth extends AuthController {
  _Auth(List<String> permissions, {required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: 'u1',
        name: 'U',
        email: 'u@example.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'g1',
        isOwner: false,
        permissions: permissions,
      ),
    );
  }

  @override
  Future<void> checkSession() async {}
}

late GoRouter _router;

String get _location => _router.routerDelegate.currentConfiguration.uri.path;

Future<void> _pump(
  WidgetTester tester, {
  List<String> slots = const ['locations', 'food', 'shopping'],
  Set<String> enabled = const {'inventory', 'locations', 'food', 'shopping'},
  List<String> permissions = const [],
  String initial = '/dashboard',
  HoomiBarStyle barStyle = HoomiBarStyle.floating,
  Locale? locale,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final controller = ShellLayoutController(_FakeStore());
  await controller.load();
  controller.setBarSlots(slots);

  Widget page(BuildContext context, GoRouterState s) => Scaffold(
    body: Text('page ${s.uri.path}'),
    bottomNavigationBar: GlassBottomBar(currentRoute: s.uri.path),
  );
  _router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: '/:a',
        builder: page,
        routes: [GoRoute(path: ':b', builder: page)],
      ),
    ],
  );
  addTearDown(_router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      // Fresh scope per pump: a second pump gets its own overrides.
      key: UniqueKey(),
      overrides: [
        shellLayoutControllerProvider.overrideWith((ref) => controller),
        enabledModulesProvider.overrideWithValue(enabled),
        usableModulesProvider.overrideWithValue(enabled),
        authControllerProvider.overrideWith(
          (ref) => _Auth(permissions, read: ref.read),
        ),
      ],
      child: MaterialApp.router(
        theme: glassTheme(AppearanceState(barStyle: barStyle)),
        routerConfig: _router,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _tab(String label) => find.descendant(
  of: find.byType(GlassBottomBar),
  matching: find.text(label),
);

bool _active(WidgetTester tester, String label) =>
    tester.widget<Text>(_tab(label)).style?.fontWeight == FontWeight.w800;

void main() {
  testWidgets('shows Home, user slots and More', (tester) async {
    await _pump(tester);

    final labels = ['Home', 'Rooms', 'Pantry', 'Shopping', 'More'];
    for (final l in labels) {
      expect(_tab(l), findsOneWidget, reason: l);
    }
    final xs = [for (final l in labels) tester.getCenter(_tab(l)).dx];
    expect(xs, [...xs]..sort());
  });

  testWidgets('disabled module slot is hidden', (tester) async {
    await _pump(tester, enabled: const {'inventory', 'locations', 'food'});

    expect(_tab('Shopping'), findsNothing);
    expect(_tab('Pantry'), findsOneWidget);
  });

  testWidgets('slot without permission (reports:view) is hidden', (
    tester,
  ) async {
    await _pump(
      tester,
      slots: const ['reports', 'food'],
      enabled: const {'reports', 'food'},
    );
    expect(_tab('Reports'), findsNothing);

    await _pump(
      tester,
      slots: const ['reports', 'food'],
      enabled: const {'reports', 'food'},
      permissions: const ['reports:view'],
    );
    expect(_tab('Reports'), findsOneWidget);
  });

  testWidgets('tapping a slot navigates to its root route', (tester) async {
    await _pump(tester);

    await tester.tap(_tab('Pantry'));
    await tester.pumpAndSettle();
    expect(_location, '/pantry/food');
    await tester.tap(_tab('Home'));
    await tester.pumpAndSettle();
    expect(_location, '/dashboard');
    await tester.tap(_tab('More'));
    await tester.pumpAndSettle();
    expect(_location, '/more');
  });

  testWidgets('active tab follows current route', (tester) async {
    await _pump(tester, initial: '/pantry/food');

    expect(_active(tester, 'Pantry'), isTrue);
    expect(_active(tester, 'Home'), isFalse);
    expect(
      tester
          .getSemantics(find.bySemanticsLabel('Pantry'))
          .flagsCollection
          .isSelected
          .toBoolOrNull(),
      isTrue,
    );
  });

  testWidgets('floating vs docked layout', (tester) async {
    await _pump(tester);
    final scan = find.bySemanticsLabel('Scan a code');
    // Floating: pill inset 12, Scan at the end, 26 from the bottom.
    var scanRect = tester.getRect(scan);
    expect(scanRect.right, 390 - 12);
    // Centred on the ~65 px pill, so ~1.5 px above the 26 px inset.
    expect(scanRect.bottom, closeTo(844 - 26, 4));
    final pill = tester.getRect(
      find
          .descendant(
            of: find.byType(GlassBottomBar),
            matching: find.byType(GlassSurface),
          )
          .first,
    );
    expect(pill.left, 12);

    await _pump(tester, barStyle: HoomiBarStyle.docked);
    final docked = tester.getRect(
      find
          .descendant(
            of: find.byType(GlassBottomBar),
            matching: find.byType(GlassSurface),
          )
          .first,
    );
    expect(docked.left, 0);
    expect(docked.right, 390);
    expect(docked.bottom, 844);
    scanRect = tester.getRect(scan);
    // Raised: the Scan button pokes above the bar.
    expect(scanRect.top, lessThan(docked.top));
  });

  testWidgets('scan button pushes /scan', (tester) async {
    await _pump(tester);

    await tester.tap(find.byTooltip('Scan a code'));
    await tester.pumpAndSettle();
    expect(find.text('page /scan'), findsOneWidget);
  });

  testWidgets('semantic label "Scan a code"', (tester) async {
    final handle = tester.ensureSemantics();
    await _pump(tester);

    expect(find.bySemanticsLabel('Scan a code'), findsOneWidget);
    expect(find.byTooltip('Scan a code'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('RTL mirrors the order (Home at the start)', (tester) async {
    const ar = Locale('ar');
    final l10n = lookupAppLocalizations(ar);
    await _pump(tester, locale: ar);
    expect(
      tester.getCenter(_tab(l10n.home)).dx,
      greaterThan(tester.getCenter(_tab(l10n.more)).dx),
    );
    // Scan sits at the end, which is the left in RTL.
    expect(tester.getRect(find.byTooltip(l10n.shellScanCode)).left, 12);
  });
}
