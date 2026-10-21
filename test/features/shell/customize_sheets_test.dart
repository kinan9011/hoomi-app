import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shell/widgets/all_apps_sheet.dart';
import 'package:hoomi_app/features/shell/widgets/sidebar_editor_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _FakeStore implements ShellLayoutStore {
  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

class _FakePrefsRepo implements PreferencesRepository {
  UserPreferences server = const UserPreferences(locale: 'en', currency: 'EUR');

  @override
  Future<UserPreferences> get() async => server;

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async => server = prefs;

  @override
  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async => server = server.copyWith(dashboardLayout: layout);
}

class _Auth extends AuthController {
  _Auth(AuthUser user, {required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  @override
  Future<void> checkSession() async {}
}

AuthUser _user({List<String> permissions = const []}) => AuthUser(
  id: 'u1',
  name: 'U',
  email: 'u@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'g1',
  isOwner: false,
  permissions: permissions,
);

final _l10n = lookupAppLocalizations(const Locale('en'));
String _name(HoomiModule m) => m.shortLabel(_l10n);

late ProviderContainer _container;

/// Pumps a router app whose home has "apps" / "editor" buttons; real
/// enabled-modules + shell-layout providers over in-memory stores.
Future<void> _pump(
  WidgetTester tester, {
  List<String> enabled = const ['food', 'shopping', 'expenses', 'calendar'],
  List<String> permissions = const ['reports:view'],
}) async {
  SharedPreferences.setMockInitialValues({Env.keyEnabledModules: enabled});
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => Scaffold(
          body: Column(
            children: [
              TextButton(
                onPressed: () => showAllApps(context),
                child: const Text('apps'),
              ),
              TextButton(
                onPressed: () => showSidebarEditor(context),
                child: const Text('editor'),
              ),
            ],
          ),
        ),
      ),
      GoRoute(
        path: Routes.settingsModules_,
        builder: (_, _) => const Scaffold(body: Text('modules screen')),
      ),
    ],
    errorBuilder: (_, s) => Scaffold(body: Text('at ${s.uri.path}')),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        preferencesRepositoryProvider.overrideWithValue(_FakePrefsRepo()),
        shellLayoutStoreProvider.overrideWithValue(_FakeStore()),
        authControllerProvider.overrideWith(
          (ref) => _Auth(_user(permissions: permissions), read: ref.read),
        ),
        // No tier lookup in tests (payments are off: everything is usable).
        usableModulesProvider.overrideWith(
          (ref) => ref.watch(enabledModulesProvider),
        ),
      ],
      child: MaterialApp.router(
        theme: glassTheme(),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  _container = ProviderScope.containerOf(tester.element(find.text('apps')));
  await tester.pumpAndSettle();
}

Future<void> _open(WidgetTester tester, String button) async {
  await tester.tap(find.text(button));
  await tester.pumpAndSettle();
}

/// Lets the debounced server mirror and the toast timer run out.
Future<void> _drain(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 3));

ShellLayout get _layout => _container.read(shellLayoutControllerProvider);

Finder _rowOf(String title) =>
    find.ancestor(of: find.text(title), matching: find.byType(HRow));

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('pin mode toggles bar slots and toasts when full', (
    tester,
  ) async {
    await _pump(tester);
    await _open(tester, 'apps');
    expect(find.text(_l10n.shellPinBarIdle), findsOneWidget);
    expect(_layout.barSlots, kDefaultBarSlots);

    await tester.tap(find.text(_l10n.shellChoose));
    await tester.pump();
    expect(find.text(_l10n.shellPinBarActive(3)), findsOneWidget);

    // Full bar: Money can't be added.
    await tester.tap(find.text(_name(HoomiModule.expenses)));
    await tester.pump();
    expect(find.text(_l10n.shellBarFull), findsOneWidget);
    expect(_layout.barSlots, kDefaultBarSlots);

    // Remove Food, then Money fits.
    await tester.tap(find.text(_name(HoomiModule.food)));
    await tester.pump();
    expect(find.text(_l10n.shellPinBarActive(2)), findsOneWidget);
    await tester.tap(find.text(_name(HoomiModule.expenses)));
    await tester.pump();
    expect(_layout.barSlots, ['locations', 'shopping', 'expenses']);
    expect(
      find.bySemanticsLabel(
        '${_name(HoomiModule.expenses)}, ${_l10n.shellPinnedToBar}',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text(_l10n.shellDone));
    await tester.pump();
    expect(find.text(_l10n.shellPinBarIdle), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('turn on enables module and adds home icon', (tester) async {
    await _pump(tester);
    await _open(tester, 'apps');
    expect(_layout.home.any((b) => b.id == 'printing'), isFalse);

    final row = _rowOf(_name(HoomiModule.printing));
    final turnOn = find.descendant(
      of: row,
      matching: find.text(_l10n.moduleOffTurnOn),
    );
    await tester.ensureVisible(turnOn);
    await tester.pumpAndSettle();
    await tester.tap(turnOn);
    await tester.pumpAndSettle();

    expect(_container.read(enabledModulesProvider), contains('printing'));
    expect(_layout.home.last, HomeBlock.icon('printing'));
    expect(
      find.text(_l10n.shellTurnedOn(_name(HoomiModule.printing))),
      findsOneWidget,
    );
    // Moved from the "Not turned on" list into the grid.
    expect(_rowOf(_name(HoomiModule.printing)), findsNothing);
    expect(find.text(_name(HoomiModule.printing)), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('editor reorder persists sidebarOrder', (tester) async {
    await _pump(tester);
    await _open(tester, 'editor');
    final usable = _container.read(shellModulesProvider);
    final before = sidebarEditorIds(_layout, usable);
    expect(before, ['tags', 'calendar', 'expenses', 'food', 'shopping']);

    // Drag Shopping (last) above Tags (first).
    final handle = find.descendant(
      of: find.byKey(const ValueKey('shopping')),
      matching: find.byIcon(Icons.drag_indicator_rounded),
    );
    final gesture = await tester.startGesture(tester.getCenter(handle));
    await tester.pump();
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(const Offset(0, -40));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pumpAndSettle();

    // The shown apps take the new order; apps off in this collection keep
    // their stored places around them.
    expect(_layout.sidebarOrder.where(before.contains).toList(), [
      'shopping',
      'tags',
      'calendar',
      'expenses',
      'food',
    ]);
    expect(_layout.sidebarOrder.toSet(), {
      for (final m in HoomiModule.values) m.id,
    });
    // Food and Shopping are pinned by default; the rest follow the new order.
    expect(sidebarSections(_layout, usable).rest, [
      'tags',
      'calendar',
      'expenses',
    ]);
    await _drain(tester);
  });

  testWidgets('editor hides, promotes and demotes a sub-page', (tester) async {
    await _pump(tester);
    await _open(tester, 'editor');
    final node = _container
        .read(moduleNavTreeProvider)
        .firstWhere((n) => n.module == HoomiModule.expenses);
    final page = node.children.first;
    final pageName = page.label(_l10n);
    final parentName = _name(HoomiModule.expenses);

    await tester.tap(find.byTooltip(_l10n.shellShowSubpages(parentName)));
    await tester.pump();
    await tester.tap(find.byTooltip(_l10n.shellHideApp(pageName)));
    await tester.pump();
    expect(_layout.sidebarChildHidden, [page.route]);
    await tester.tap(find.byTooltip(_l10n.shellShowApp(pageName)));
    await tester.pump();
    expect(_layout.sidebarChildHidden, isEmpty);

    await tester.tap(find.byTooltip(_l10n.shellMoveToMain(pageName)));
    await tester.pump();
    expect(_layout.sidebarPromoted, [page.route]);
    final usable = _container.read(shellModulesProvider);
    final tree = _container.read(moduleNavTreeProvider);
    final rest = sidebarSections(_layout, usable, tree: tree).rest;
    expect(rest[rest.indexOf('expenses') + 1], page.route);
    expect(find.text(_l10n.shellInModule(parentName)), findsOneWidget);

    final back = find.byTooltip(_l10n.shellMoveUnder(pageName, parentName));
    await tester.ensureVisible(back);
    await tester.pump();
    await tester.tap(back);
    await tester.pump();
    expect(_layout.sidebarPromoted, isEmpty);
    expect(find.text(_l10n.shellInModule(parentName)), findsNothing);
    await _drain(tester);
  });

  testWidgets('hide removes from drawer', (tester) async {
    await _pump(tester);
    await _open(tester, 'editor');
    final usable = _container.read(shellModulesProvider);
    final calendar = _name(HoomiModule.calendar);
    expect(sidebarSections(_layout, usable).rest, contains('calendar'));

    await tester.tap(find.byTooltip(_l10n.shellHideApp(calendar)));
    await tester.pump();
    expect(_layout.sidebarHidden, ['calendar']);
    expect(sidebarSections(_layout, usable).rest, isNot(contains('calendar')));
    // Still listed in the editor so it can be shown again.
    await tester.tap(find.byTooltip(_l10n.shellShowApp(calendar)));
    await tester.pump();
    expect(sidebarSections(_layout, usable).rest, contains('calendar'));

    // Pin, then reset back to pins = bar shortcuts.
    await tester.tap(find.byTooltip(_l10n.shellPinApp(calendar)));
    await tester.pump();
    expect(sidebarSections(_layout, usable).pins, contains('calendar'));
    expect(find.byTooltip(_l10n.shellUnpinApp(calendar)), findsOneWidget);
    await tester.tap(find.byTooltip(_l10n.shellHideApp(calendar)));
    await tester.pump();
    await tester.ensureVisible(find.text(_l10n.shellReset));
    await tester.tap(find.text(_l10n.shellReset));
    await tester.pump();
    expect(_layout.sidebarPins, _layout.barSlots);
    expect(_layout.sidebarHidden, isEmpty);
    await _drain(tester);
  });

  testWidgets('tapping an app closes the sheet and opens it', (tester) async {
    await _pump(tester);
    await _open(tester, 'apps');
    await tester.tap(find.text(_name(HoomiModule.expenses)));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.shellAllApps), findsNothing);
    expect(find.text('at ${HoomiModule.expenses.rootRoute}'), findsOneWidget);
  });

  testWidgets('manage apps navigates to settings modules', (tester) async {
    await _pump(tester);
    await _open(tester, 'apps');
    final manage = find.text(_l10n.shellManageApps);
    await tester.ensureVisible(manage);
    await tester.pumpAndSettle();
    await tester.tap(manage);
    await tester.pumpAndSettle();
    expect(find.text('modules screen'), findsOneWidget);
  });

  testWidgets('no turn on without reports:view', (tester) async {
    await _pump(tester, permissions: const []);
    await _open(tester, 'apps');
    final reports = _rowOf(_name(HoomiModule.reports));
    await tester.ensureVisible(reports);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: reports, matching: find.text(_l10n.moduleOffTurnOn)),
      findsNothing,
    );
    expect(
      find.descendant(
        of: _rowOf(_name(HoomiModule.wardrobe)),
        matching: find.text(_l10n.moduleOffTurnOn),
      ),
      findsOneWidget,
    );
  });
}
