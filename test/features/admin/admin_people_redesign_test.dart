// Wave 11 / S8a: admin shell (Hub pattern) + the four people screens.
//
// Step 0 keep-list (DESIGN_HANDOFF.md:593-674): every action of the admin
// shell, users, unblock requests, subscriptions and collections is still
// reachable after the glass restyle. The shell tests pump `AdminShell` in a
// real GoRouter `ShellRoute` over all 13 admin route ids.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/controllers/users_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/ui/admin_collections_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_shell.dart';
import 'package:hoomi_app/features/admin/ui/admin_subscriptions_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_unblock_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_users_screen.dart';
import 'package:hoomi_app/features/admin/ui/widgets/admin_form_helpers.dart';
import 'package:hoomi_app/features/admin/ui/widgets/user_tier_list_tile.dart';
import 'package:hoomi_app/features/shell/widgets/nav_rows.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/screen_matrix.dart';

const _name = 'Maximilian Alexander von Hohenzollern-Sigmaringen';

/// Every admin route id: the 11 menu pages plus the two aliases.
const _menuRoutes = <String>[
  Routes.adminUsers_,
  Routes.adminUnblockRequests_,
  Routes.adminSubscriptions_,
  Routes.adminCollections_,
  Routes.adminBranding_,
  Routes.adminLandingPage_,
  Routes.adminAuth_,
  Routes.adminAi_,
  Routes.adminBackup_,
  Routes.adminModules_,
  Routes.adminInstanceSettings_,
];
const _aliasRoutes = <String, String>{
  Routes.adminSupportLinks_: Routes.adminBranding_,
  Routes.adminMcpConfig_: Routes.adminAi_,
};

final _routes = <String, Object?>{
  'GET /api/v1/admin/unblock-requests/count': {'count': 120},
  'GET /api/v1/admin/users': [
    for (final (user, blocked, superuser) in [
      ('me', false, true),
      ('u1', false, false),
      ('u2', true, false),
    ])
      {
        'id': 'm-$user',
        'userId': user,
        'userName': user == 'u1' ? _name : 'User $user',
        'userEmail': '$user@example.test',
        'groupId': 'g',
        'groupName': 'Home',
        'roleId': 'r1',
        'roleName': 'Owner',
        'isSuperuser': superuser,
        'isBlocked': blocked,
        'has2fa': user != 'u2',
        'joinedAt': '2026-01-01T00:00:00Z',
      },
  ],
  'GET /api/v1/admin/subscription/tiers': [
    {
      'id': 't1',
      'name': 'Professional household plan',
      'slug': 'pro',
      'isDefault': true,
      'isActive': true,
      'priceCents': 999,
      'currency': 'eur',
      'billingInterval': 'monthly',
    },
  ],
  'GET /api/v1/admin/subscription/users': [
    {
      'userId': 'u1',
      'userName': _name,
      'userEmail': 'u1@example.test',
      'subscription': {'tierId': 't1', 'status': 'active'},
    },
    {
      'userId': 'u2',
      'userName': 'Bob',
      'userEmail': 'b@example.test',
      'subscription': null,
    },
  ],
  'GET /api/v1/admin/collections': [
    {
      'id': 'c1',
      'name': 'Holiday house',
      'createdAt': '2026-01-01T00:00:00Z',
      'memberCount': 1,
      'owners': ['Bob'],
      'require2fa': true,
    },
  ],
  'GET /api/v1/admin/collections/c1/members': [
    {
      'id': 'm1',
      'userId': 'u1',
      'userName': 'Alice',
      'userEmail': 'alice@example.test',
      'groupId': 'c1',
      'groupName': 'Holiday',
      'roleId': 'r1',
      'roleName': 'Owner',
      'joinedAt': '2026-01-01T00:00:00Z',
    },
  ],
  'GET /api/v1/admin/unblock-requests': [
    {
      'id': 'r1',
      'createdAt': '2026-01-01T10:00:00Z',
      'userId': 'u2',
      'userName': 'Bob',
      'userEmail': 'bob@example.test',
      'message': 'Blocked by mistake.',
      'status': 'pending',
      'adminReason': null,
    },
  ],
};

class _FakeBackend implements HttpClientAdapter {
  final calls = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final key = '${options.method} ${options.path}';
    if (options.method != 'GET') calls.add(key);
    final body = options.method == 'GET' ? _routes[key] : const {};
    return ResponseBody.fromBytes(
      utf8.encode(json.encode(body ?? const {})),
      body == null ? 404 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<_FakeBackend> _pumpPage(
  WidgetTester tester, {
  String initial = Routes.adminUsers_,
  double width = 1024,
  double height = 768,
  Locale locale = const Locale('en'),
  double textScale = 1.0,
}) => _pump(
  tester,
  _page,
  initial: initial,
  width: width,
  height: height,
  locale: locale,
  textScale: textScale,
  inShell: false,
);

Future<_FakeBackend> _pump(
  WidgetTester tester,
  Widget Function(String path) pageFor, {
  String initial = Routes.adminUsers_,
  double width = 1024,
  double height = 768,
  Locale locale = const Locale('en'),
  double textScale = 1.0,
  bool inShell = true,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(() => adminUnsavedChanges.value = false);

  final backend = _FakeBackend();
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            inShell ? AdminShell(child: child) : child,
        routes: [
          for (final path in [..._menuRoutes, ..._aliasRoutes.keys])
            GoRoute(path: path, builder: (_, _) => pageFor(path)),
        ],
      ),
      GoRoute(
        path: Routes.dashboard_,
        builder: (_, _) => const Text('DASHBOARD-PAGE'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        adminRepositoryProvider.overrideWithValue(
          AdminRepository(
            Dio(BaseOptions(baseUrl: 'https://test.local'))
              ..httpClientAdapter = backend,
          ),
        ),
        adminCurrentUserIdProvider.overrideWithValue('me'),
        appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return backend;
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(Scaffold).first))!;

NavRow _row(WidgetTester tester, String route) =>
    tester.widget<NavRow>(find.byKey(ValueKey('adminNav.$route')));

Widget _page(String path) => switch (path) {
  Routes.adminUsers_ => const AdminUsersScreen(),
  Routes.adminUnblockRequests_ => const AdminUnblockScreen(),
  Routes.adminSubscriptions_ => const AdminSubscriptionsScreen(),
  Routes.adminCollections_ => const AdminCollectionsScreen(),
  _ => _stub(path),
};

Widget _stub(String path) => Center(child: Text('PAGE $path'));

void main() {
  group('admin shell (Hub pattern)', () {
    testWidgets('sidebar lists all 11 pages in three groups on desktop', (
      tester,
    ) async {
      await _pump(tester, _stub);
      final l10n = _l10n(tester);
      expect(find.byType(NavRow), findsNWidgets(11));
      for (final route in _menuRoutes) {
        expect(find.byKey(ValueKey('adminNav.$route')), findsOneWidget);
      }
      for (final label in [
        l10n.adminShellGroupPeople,
        l10n.adminShellGroupContent,
        l10n.adminShellGroupInstance,
        l10n.adminUsersTitle,
        l10n.adminUnblockTitle,
        l10n.adminSubscriptionsTitle,
        l10n.adminCollectionsTitle,
        l10n.adminBrandingTitle,
        l10n.adminLandingPageTitle,
        l10n.adminAuthTitle,
        l10n.adminAiTitle,
        l10n.adminBackupTitle,
        l10n.adminModulesTitle,
        l10n.adminInstanceSettingsTitle,
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      // No Material NavigationDrawer / rail any more.
      expect(find.byType(NavigationDrawer), findsNothing);
      expect(find.byType(NavigationRail), findsNothing);
    });

    testWidgets('Arabic ≥900 px: the sidebar sits on the right, no overflow', (
      tester,
    ) async {
      for (final width in [900.0, 1280.0]) {
        await _pump(tester, _stub, width: width, locale: const Locale('ar'));
        expect(tester.takeException(), isNull, reason: '$width');
        final l10n = _l10n(tester);
        expect(l10n.localeName, 'ar');
        expect(
          Directionality.of(tester.element(find.byType(AdminShell))),
          TextDirection.rtl,
        );
        expect(find.byType(NavRow), findsNWidgets(11), reason: '$width');

        // Every row sits in the right half; the page content in the left.
        final users = find.byKey(
          const ValueKey('adminNav.${Routes.adminUsers_}'),
        );
        final rowRect = tester.getRect(users);
        final page = tester.getRect(find.text('PAGE ${Routes.adminUsers_}'));
        expect(rowRect.left, greaterThan(width / 2), reason: '$width');
        expect(rowRect.right, lessThanOrEqualTo(width), reason: '$width');
        expect(page.right, lessThan(rowRect.left), reason: '$width');
        for (final route in _menuRoutes) {
          final r = tester.getRect(find.byKey(ValueKey('adminNav.$route')));
          expect(r.left, greaterThanOrEqualTo(0), reason: route);
          expect(r.right, lessThanOrEqualTo(width), reason: route);
        }
        // The selected row's label is laid out right-aligned (start in RTL).
        final label = tester.getRect(
          find
              .descendant(of: users, matching: find.text(l10n.adminUsersTitle))
              .first,
        );
        final icon = tester.getRect(
          find.descendant(of: users, matching: find.byType(Icon)).first,
        );
        expect(icon.left, greaterThan(label.left), reason: '$width');
      }
    });

    testWidgets('unblock badge shows the pending count, capped at 99+', (
      tester,
    ) async {
      await _pump(tester, _stub);
      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets('tapping a page navigates and marks it selected', (
      tester,
    ) async {
      await _pump(tester, _stub);
      expect(_row(tester, Routes.adminUsers_).selected, isTrue);
      await tester.tap(find.byKey(ValueKey('adminNav.${Routes.adminAuth_}')));
      await tester.pumpAndSettle();
      expect(find.text('PAGE ${Routes.adminAuth_}'), findsOneWidget);
      expect(_row(tester, Routes.adminAuth_).selected, isTrue);
      expect(_row(tester, Routes.adminUsers_).selected, isFalse);
    });

    testWidgets('alias routes keep their parent page selected', (tester) async {
      for (final alias in _aliasRoutes.entries) {
        await _pump(tester, _stub, initial: alias.key);
        expect(
          _row(tester, alias.value).selected,
          isTrue,
          reason: '${alias.key} -> ${alias.value}',
        );
        expect(find.text('PAGE ${alias.key}'), findsOneWidget);
      }
    });

    testWidgets('Back to dashboard leaves the admin area (desktop)', (
      tester,
    ) async {
      await _pump(tester, _stub);
      await tester.tap(find.text(_l10n(tester).adminBackToDashboard));
      await tester.pumpAndSettle();
      expect(find.text('DASHBOARD-PAGE'), findsOneWidget);
    });

    testWidgets('phone: menu opens the section drawer; home leaves admin', (
      tester,
    ) async {
      await _pump(tester, _stub, width: 390, height: 844);
      final l10n = _l10n(tester);
      // Sections are hidden until the drawer opens.
      expect(find.byType(NavRow), findsNothing);
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      expect(find.byType(NavRow), findsWidgets);
      expect(find.text(l10n.adminShellGroupPeople), findsOneWidget);
      await tester.tap(
        find.byKey(ValueKey('adminNav.${Routes.adminCollections_}')),
      );
      await tester.pumpAndSettle();
      expect(find.text('PAGE ${Routes.adminCollections_}'), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.adminBackToDashboard));
      await tester.pumpAndSettle();
      expect(find.text('DASHBOARD-PAGE'), findsOneWidget);
    });

    testWidgets('dirty guard: unsaved edits block navigation until discarded', (
      tester,
    ) async {
      await _pump(tester, _stub);
      final l10n = _l10n(tester);
      adminUnsavedChanges.value = true;

      await tester.tap(find.byKey(ValueKey('adminNav.${Routes.adminAi_}')));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminUnsavedTitle), findsOneWidget);
      await tester.tap(find.text(l10n.adminKeepEditing));
      await tester.pumpAndSettle();
      expect(find.text('PAGE ${Routes.adminAi_}'), findsNothing);
      expect(_row(tester, Routes.adminUsers_).selected, isTrue);

      await tester.tap(find.byKey(ValueKey('adminNav.${Routes.adminAi_}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.adminDiscard));
      await tester.pumpAndSettle();
      expect(find.text('PAGE ${Routes.adminAi_}'), findsOneWidget);
    });

    testWidgets('dirty guard also covers Back to dashboard', (tester) async {
      await _pump(tester, _stub);
      final l10n = _l10n(tester);
      adminUnsavedChanges.value = true;
      await tester.tap(find.text(l10n.adminBackToDashboard));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminUnsavedTitle), findsOneWidget);
      expect(find.text('DASHBOARD-PAGE'), findsNothing);
    });

    testWidgets('fits 320 px at 2x text in Arabic (RTL)', (tester) async {
      await _pump(
        tester,
        _stub,
        width: 320,
        height: 640,
        locale: const Locale('ar'),
        textScale: 2.0,
      );
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.menu_rounded));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(NavRow), findsWidgets);
    });

    testWidgets('top-bar actions meet the 44 px tap target', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(tester, _stub, width: 390, height: 844);
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      handle.dispose();
    });
  });

  group('keep-list: users', () {
    testWidgets('search, filters, sort and row menu are present', (
      tester,
    ) async {
      await _pumpPage(tester, width: 1024);
      final l10n = _l10n(tester);
      expect(find.byType(HField), findsOneWidget);
      expect(find.text(l10n.adminFilterAll), findsOneWidget);
      expect(find.textContaining(l10n.adminUsersFilterBlocked), findsWidgets);
      expect(
        find.textContaining(l10n.adminUsersFilterSuperusers),
        findsWidgets,
      );
      expect(find.byTooltip(l10n.adminUsersSort), findsOneWidget);
      // The signed-in admin has no row menu; the other two do.
      expect(find.byTooltip(l10n.moreOptions), findsNWidgets(2));
      expect(find.text(_name), findsOneWidget);
    });

    testWidgets(
      'blocked filter narrows the list; row menu blocks via confirm',
      (tester) async {
        final backend = await _pumpPage(tester, width: 1024);
        final l10n = _l10n(tester);
        await tester.tap(
          find.textContaining(l10n.adminUsersFilterBlocked).first,
        );
        await tester.pumpAndSettle();
        expect(find.text(_name), findsNothing);
        expect(find.text('User u2'), findsOneWidget);

        await tester.tap(find.byTooltip(l10n.moreOptions));
        await tester.pumpAndSettle();
        expect(find.text(l10n.adminUnblock), findsOneWidget);
        expect(find.text(l10n.adminDelete), findsOneWidget);
        await tester.tap(find.text(l10n.adminUnblock));
        await tester.pumpAndSettle();
        // Confirmation dialog: Cancel + destructive/primary confirm.
        expect(find.text(l10n.cancel), findsOneWidget);
        await tester.tap(find.widgetWithText(HButton, l10n.adminUnblock));
        await tester.pumpAndSettle();
        expect(backend.calls, isNotEmpty);
      },
    );
  });

  group('keep-list: unblock requests', () {
    testWidgets('filters, approve and deny-with-reason are present', (
      tester,
    ) async {
      final backend = await _pumpPage(
        tester,
        initial: Routes.adminUnblockRequests_,
        width: 1024,
      );
      final l10n = _l10n(tester);
      for (final label in [
        l10n.adminUnblockFilterPending,
        l10n.adminUnblockFilterApproved,
        l10n.adminUnblockFilterDenied,
        l10n.adminFilterAll,
      ]) {
        expect(
          find.widgetWithText(HChip, label),
          findsOneWidget,
          reason: label,
        );
      }
      expect(find.text('Blocked by mistake.'), findsOneWidget);

      await tester.tap(find.widgetWithText(HButton, l10n.adminDeny));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminDenyTitle), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(HButton, l10n.adminApprove));
      await tester.pumpAndSettle();
      expect(
        backend.calls,
        contains('PUT /api/v1/admin/unblock-requests/r1/approve'),
      );
    });
  });

  group('keep-list: subscriptions', () {
    testWidgets('tiers view: switch, add tier, row menu edit/delete', (
      tester,
    ) async {
      await _pumpPage(tester, initial: Routes.adminSubscriptions_, width: 1024);
      final l10n = _l10n(tester);
      expect(find.text(l10n.adminTiersTab), findsOneWidget);
      expect(find.text(l10n.adminUsersTab), findsOneWidget);
      expect(find.text(l10n.adminAddTier), findsOneWidget);
      expect(find.text('Professional household plan'), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.moreOptions));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminEditTier), findsOneWidget);
      expect(find.text(l10n.adminDeleteTier), findsOneWidget);
      await tester.tap(find.text(l10n.adminEditTier));
      await tester.pumpAndSettle();
      // Tier form dialog opens with its save button.
      expect(find.widgetWithText(HButton, l10n.adminSaveChanges), findsOne);
    });

    testWidgets('users view: select, bulk bar, manage dialog', (tester) async {
      await _pumpPage(tester, initial: Routes.adminSubscriptions_, width: 1024);
      final l10n = _l10n(tester);
      await tester.tap(find.text(l10n.adminUsersTab));
      await tester.pumpAndSettle();
      expect(find.byType(UserTierListTile), findsNWidgets(2));
      expect(find.text(l10n.adminAddTier), findsNothing);
      expect(find.text(l10n.adminSelectAllVisible), findsOneWidget);

      // Selecting one user opens the bulk-assign bar.
      await tester.tap(find.byType(Checkbox).at(1));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminUsersSelected(1)), findsOneWidget);
      expect(find.text(l10n.adminAssignTier), findsOneWidget);
      expect(find.widgetWithText(HButton, l10n.adminApply), findsOneWidget);
      expect(find.byTooltip(l10n.adminClearSelection), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.adminClearSelection));
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminUsersSelected(1)), findsNothing);

      // The manage icon opens the dialog with its quick-extend chips.
      await tester.tap(find.byTooltip(l10n.adminManageSubscription).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.adminSubscriptionNotes), findsOneWidget);
      expect(find.widgetWithText(HButton, l10n.adminSaveChanges), findsOne);
    });

    testWidgets('view switch keeps a 44 px tap target on a phone', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await _pumpPage(
        tester,
        initial: Routes.adminSubscriptions_,
        width: 390,
        height: 844,
      );
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      handle.dispose();
    });
  });

  group('keep-list: collections', () {
    testWidgets('delete, expand to members, member menu', (tester) async {
      await _pumpPage(tester, initial: Routes.adminCollections_, width: 1024);
      final l10n = _l10n(tester);
      expect(find.byType(HField), findsOneWidget);
      expect(find.byTooltip(l10n.adminDeleteCollection), findsOneWidget);

      await tester.tap(find.text('Holiday house'));
      await tester.pumpAndSettle();
      expect(find.text('Alice'), findsOneWidget);
      expect(find.byTooltip(l10n.moreOptions), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.adminDeleteCollection));
      await tester.pumpAndSettle();
      expect(
        find.text(l10n.adminDeleteCollectionNamedTitle('Holiday house')),
        findsOneWidget,
      );
      expect(find.widgetWithText(HButton, l10n.adminDelete), findsOneWidget);
    });
  });

  group('320 px / 2x text, RTL and German', () {
    for (final (locale, route) in [
      (const Locale('de'), Routes.adminUsers_),
      (const Locale('ar'), Routes.adminUnblockRequests_),
      (const Locale('de'), Routes.adminSubscriptions_),
      (const Locale('ar'), Routes.adminCollections_),
    ]) {
      testWidgets('$route in ${locale.languageCode}', (tester) async {
        await _pumpPage(
          tester,
          initial: route,
          width: 320,
          height: 640,
          locale: locale,
          textScale: 2.0,
        );
        expect(tester.takeException(), isNull);
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });
}
