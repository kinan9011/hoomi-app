// Wave 11 Task 11.7 Step 1 — every admin route builds through the router.
//
// Table over the manifest routes `admin` + `admin*` (read from the generated
// manifest, so a new admin route id fails here until it is covered). Each is
// pumped at its path through the real admin `ShellRoute` (`AdminShell`) with a
// superuser and a backend that answers the lists each page loads. Per route:
// no exception, the shell's top bar, the page's own title and its primary
// action. A second pass lets every read fail (503): the error state must keep
// the bar and a way to retry. The shell's phone drawer and desktop sidebar are
// checked once.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/ui/admin_shell.dart';
import 'package:hoomi_app/features/shell/widgets/nav_rows.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/shell_route_harness.dart';
import '../../helpers/still_background.dart';

final _en = lookupAppLocalizations(const Locale('en'));

const _branding = {
  'appName': 'Hoomi Test Instance',
  'logoUrl': '',
  'hasCustomLogo': false,
  'supportLinks': [
    {'label': 'First link', 'url': 'https://first.example', 'icon': 'heart'},
  ],
  'helpLinks': {
    'documentation': 'https://docs.example',
    'reportBug': '',
    'requestFeature': '',
  },
};

const _provider = {
  'id': 'p1',
  'slug': 'company-sso',
  'type': 'oidc',
  'preset': null,
  'enabled': true,
  'displayName': 'Company single sign-on',
  'clientId': 'client',
  'issuerUrl': 'https://idp.example',
  'scopes': ['openid'],
  'emailClaim': 'email',
  'nameClaim': 'name',
};

const _instance = {
  'registrationEnabled': true,
  'inviteOnly': false,
  'defaultCurrency': 'usd',
  'defaultTimezone': 'UTC',
  'maxCollectionsPerUser': 5,
  'defaultStorageLimit': 0,
  'maxMembersPerCollection': 10,
  'require2fa': false,
  'subscriptionsEnabled': false,
  'subscriptionGracePeriodHours': 72,
  'ownerRoleManagementEnabled': false,
  'selfSelectFreeTierEnabled': false,
  'landingPageEnabled': true,
  'maintenanceWindowEnabled': true,
  'maintenanceDayOfWeek': 0,
  'maintenanceTimeUtc': '02:00',
  'maintenanceShowBanner': true,
  'securityEventRetentionDays': 365,
  'securityEventExportBeforePurge': false,
};

/// What every admin page reads, keyed by path (GET only).
final _fixtures = <String, Object>{
  '/api/v1/admin/unblock-requests/count': {'count': 2},
  '/api/v1/admin/users': [
    for (final (user, blocked, superuser) in [
      ('me', false, true),
      ('u1', false, false),
      ('u2', true, false),
    ])
      {
        'id': 'm-$user',
        'userId': user,
        'userName': 'User $user',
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
  '/api/v1/admin/subscription/tiers': [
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
  '/api/v1/admin/subscription/users': [
    {
      'userId': 'u1',
      'userName': 'User u1',
      'userEmail': 'u1@example.test',
      'subscription': {'tierId': 't1', 'status': 'active'},
    },
  ],
  '/api/v1/admin/collections': [
    {
      'id': 'c1',
      'name': 'Holiday house',
      'createdAt': '2026-01-01T00:00:00Z',
      'memberCount': 1,
      'owners': ['Bob'],
      'require2fa': true,
    },
  ],
  '/api/v1/admin/unblock-requests': [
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
  '/api/v1/admin/settings': _instance,
  '/api/v1/branding': _branding,
  '/api/v1/admin/landing-page': {
    'mode': 'visual',
    'customHtml': '<h1>Hello</h1>',
    'hero': {'title': 'Keep me'},
  },
  '/api/v1/admin/auth/providers': {
    'items': [_provider],
  },
  '/api/v1/mcp/config': {
    'version': 1,
    'enabled': true,
    'access_level': 'read_only',
    'modules': <String, Object>{},
    'admin_operations': false,
  },
  '/api/v1/backups/files': [
    {
      'id': 'job-1',
      'type': 'export',
      'status': 'completed',
      'mode': 'full',
      'file_size': 5242880,
      'source': 'scheduled',
      'created_at': '2026-03-04T10:00:00Z',
    },
  ],
  '/api/v1/backups/jobs': <Object>[],
  '/api/v1/backups/schedules': <Object>[],
  '/api/v1/admin/modules': {
    'modules': [
      {
        'id': 'pantry',
        'name': 'Pantry',
        'description': 'Food stock and expiry tracking',
        'enabled': true,
        'allowed': true,
      },
    ],
  },
};

/// The admin route ids: the manifest's `admin` root and every `admin*` page.
final _routes = [
  for (final r in routeManifest)
    if (r.id == 'admin' || r.id.startsWith('admin')) r,
];

/// What proves the page's primary action (or, for a list, its search and
/// first row) is on screen once it has loaded, per route id.
final Map<String, Finder Function()> _primary = {
  'admin': () => find.text(_en.adminUsersSearch),
  'adminUsers': () => find.text(_en.adminUsersSearch),
  'adminUnblockRequests': () => find.widgetWithText(HButton, _en.adminApprove),
  'adminSubscriptions': () => find.widgetWithText(HButton, _en.adminAddTier),
  'adminCollections': () => find.text('Holiday house'),
  'adminBranding': () => find.widgetWithText(HButton, _en.adminSaveChanges),
  'adminLandingPage': () => find.widgetWithText(HButton, _en.adminSaveChanges),
  'adminAuth': () => find.widgetWithText(HFab, _en.adminAuthAddProvider),
  'adminAi': () => find.widgetWithText(HButton, _en.adminSaveChanges),
  'adminBackup': () => find.widgetWithText(HButton, _en.adminBackupExport),
  'adminModules': () => find.descendant(
    of: find.widgetWithText(HRow, 'Pantry'),
    matching: find.byType(HToggle),
  ),
  'adminSupportLinks': () =>
      find.widgetWithText(HButton, _en.adminAddSupportLink),
  'adminInstanceSettings': () =>
      find.widgetWithText(HButton, _en.adminSaveChanges),
  'adminMcpConfig': () => find.widgetWithText(HButton, _en.adminSaveChanges),
};

const _localAuthChannel = MethodChannel('plugins.flutter.io/local_auth');

/// `AdminInstanceSettingsScreen` sits behind `BiometricGate`; a device
/// without any authentication lets it through, so the platform channel says
/// the host has none.
void _deviceWithoutScreenLock() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_localAuthChannel, (call) async {
        return switch (call.method) {
          'getAvailableBiometrics' => <String>[],
          _ => false,
        };
      });
  addTearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_localAuthChannel, null),
  );
}

Future<GoRouter> _pump(
  WidgetTester tester,
  String path, {
  Map<String, Object> fixtures = const {},
}) async {
  final router = harnessRouter(initialLocation: path, extra: [adminShellRoute]);
  await pumpHarness(tester, router, await harnessOverrides(fixtures: fixtures));
  return router;
}

void main() {
  setUp(() {
    stillGlassBackground();
    _deviceWithoutScreenLock();
  });

  test('admin route table covers every admin manifest id', () {
    expect(_routes.length, 14);
    expect(_routes.map((r) => r.id).toSet(), _primary.keys.toSet());
  });

  group('every admin route builds loaded, with its bar, title and action', () {
    for (final spec in _routes) {
      testWidgets('admin route ${spec.id}', (tester) async {
        final router = await _pump(tester, spec.path, fixtures: _fixtures);
        expect(tester.takeException(), isNull, reason: spec.id);
        expect(routerPath(router), spec.path);
        // The shell's bar: title and the way out of the panel.
        expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
        expect(find.text(_en.adminPanelTitle), findsWidgets);
        expect(find.byType(AdminShell), findsOneWidget);
        expect(_primary[spec.id]!(), findsWidgets, reason: spec.id);
      });
    }
  });

  group('every admin route keeps its bar and a retry when reads fail', () {
    for (final spec in _routes) {
      testWidgets('admin route ${spec.id} (offline)', (tester) async {
        await _pump(tester, spec.path);
        expect(tester.takeException(), isNull, reason: spec.id);
        expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
        expect(find.text(_en.adminPanelTitle), findsWidgets);
        expect(find.text(_en.retry), findsWidgets, reason: spec.id);
      });
    }
  });

  testWidgets('phone: the section menu opens from the bar and lists 11 pages', (
    tester,
  ) async {
    await _pump(tester, '/admin/users', fixtures: _fixtures);
    expect(find.byType(NavRow), findsNothing);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await pumpFrames(tester);
    expect(find.byType(NavRow), findsNWidgets(11));
    expect(tester.takeException(), isNull);
  });

  testWidgets('desktop: the section sidebar sits beside the page', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = harnessRouter(
      initialLocation: '/admin/branding',
      extra: [adminShellRoute],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: await harnessOverrides(fixtures: _fixtures),
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.light,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await pumpFrames(tester);
    expect(tester.takeException(), isNull);
    expect(find.byType(NavRow), findsNWidgets(11));
    expect(find.widgetWithText(HButton, _en.adminSaveChanges), findsWidgets);
  });
}
