// Wave 11 Task 11.6 Step 1 — every settings / profile route builds.
//
// Table over the manifest routes of module `settings` (the root and its
// children), `profile` (root + security) plus `apiKeys` and `syncDiagnostics`
// (read from the generated manifest, so a new route id fails here until it is
// covered). Each route is pumped at its path through the real route tree in
// the test shell of `shell_route_harness.dart` (standalone routes through the
// same router, as the app registers them), signed in as an owner. Per route:
// no exception, a top bar (the shell's or the screen's own `shellTopBar`) and
// the page's primary action. The first pass answers every read; the second
// lets every read fail (503) — the error state keeps its bar and a retry.
// Back from a pushed child returns to the page it was pushed over.

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_api_paths.dart';
import 'package:hoomi_app/core/api/group_api_paths.dart';
import 'package:hoomi_app/core/api/notifications_api_paths.dart';
import 'package:hoomi_app/core/api/settings_api_paths.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/shell_route_harness.dart';
import '../../helpers/still_background.dart';

final _en = lookupAppLocalizations(const Locale('en'));

final _created = DateTime.utc(2026, 3, 4, 10).toIso8601String();

/// What the settings, profile and security pages read, keyed by path.
final _fixtures = <String, Object>{
  SettingsApiPaths.groups: {
    'id': 'g',
    'name': 'Home',
    'currency': 'eur',
    'warrantyAlertDays': 30,
  },
  SettingsApiPaths.groupsStorage: {
    'usedBytes': 1048576,
    'limitBytes': 10485760,
    'percentUsed': 10,
  },
  SettingsApiPaths.groupsMembers: [
    {'id': 'me', 'name': 'Mara', 'email': 'mara@example.com'},
    {'id': 'u2', 'name': 'Jonas', 'email': 'jonas@example.com'},
  ],
  SettingsApiPaths.groupsMembersRoles: [
    {'userId': 'me', 'roleId': 'r1', 'roleName': 'Owner'},
    {'userId': 'u2', 'roleId': 'r2', 'roleName': 'Member'},
  ],
  SettingsApiPaths.groupsInvitations: [
    {'id': 'i1', 'token': 'tok-1', 'role': 'Member', 'createdAt': _created},
  ],
  SettingsApiPaths.roles: [
    {
      'id': 'r2',
      'name': 'Helper',
      'description': 'Can add items',
      'permissions': ['items:view'],
      'isSystem': false,
      'groupId': 'g',
      'userCount': 1,
    },
  ],
  SettingsApiPaths.permissions: [
    {
      'name': 'items',
      'permissions': ['items:view', 'items:edit'],
    },
  ],
  SettingsApiPaths.notifiers: [
    {
      'id': 'n1',
      'userId': 'me',
      'groupId': 'g',
      'createdAt': _created,
      'updatedAt': _created,
      'name': 'Family chat',
      'isActive': true,
      'url': 'https://hooks.example/x',
    },
  ],
  SettingsApiPaths.shares: [
    {
      'id': 's1',
      'shareToken': 'share-1',
      'createdAt': _created,
      'groupId': 'g',
    },
  ],
  SettingsApiPaths.usersSelfSubscription: {
    'tierSlug': 'premium',
    'status': 'active',
    'maxCollections': 3,
  },
  SettingsApiPaths.usersSelfUsage: {'collectionCount': 1},
  SettingsApiPaths.usersSelfPayments: <Object>[],
  SettingsApiPaths.trash: [
    {'id': 't1', 'name': 'Old lamp', 'deletedAt': _created},
  ],
  SettingsApiPaths.apiKeys: [
    {
      'id': 'k1',
      'name': 'Home Assistant',
      'created_at': _created,
      'key_prefix': 'hm_ab12',
    },
  ],
  NotificationsApiPaths.log: [
    {
      'id': 'l1',
      'eventTopic': 'inventory.item.created',
      'moduleId': 'inventory',
      'notifierId': 'n1',
      'status': 'failed',
      'sentAt': _created,
    },
  ],
  NotificationsApiPaths.logTopics: ['inventory.item.created'],
  AuthApiPaths.twoFaStatus: {
    'totpEnabled': false,
    'webauthnCount': 0,
    'recoveryCodesRemaining': 0,
  },
  AuthApiPaths.webauthnList: {'items': <Object>[]},
  AuthApiPaths.authLinksAvailable: {'items': <Object>[]},
  GroupApiPaths.userAuthLinks: {'items': <Object>[]},
  GroupApiPaths.userSessions: {'items': <Object>[]},
  GroupApiPaths.userSecurityEvents: {'items': <Object>[]},
  NotificationsApiPaths.notificationChannels: {'pushEnabled': true},
};

/// The routes under test: settings + profile modules, api keys, sync
/// diagnostics. `settingsModules` is "Your apps" (wave 11 S2) and
/// `settingsNotificationChannels` the notification settings link.
final _routes = [
  for (final r in routeManifest)
    if (r.module == 'settings' ||
        r.module == 'profile' ||
        r.id == 'apiKeys' ||
        r.id == 'syncDiagnostics')
      r,
];

/// What proves the page's primary action (or, for a list, its first row) is
/// on screen once it has loaded, per route id.
final Map<String, Finder Function()> _primary = {
  'settings': () => find.widgetWithText(HButton, _en.profile),
  'settingsModules': () => find.byType(HToggle),
  'settingsChangePassword': () =>
      find.widgetWithText(HButton, _en.updatePassword),
  'settingsEditProfile': () =>
      find.widgetWithText(HButton, _en.saveProfileChanges),
  'settingsAbout': () => find.text(_en.openSourceLicensesLabel),
  'settingsSupport': () => find.text(_en.supportBuyMeACoffee),
  'settingsCollection': () =>
      find.widgetWithText(HButton, _en.collectionSaveButton),
  'settingsMembers': () => find.text('Jonas'),
  'settingsInvites': () => find.widgetWithText(HFab, _en.inviteCreate),
  'settingsRoles': () => find.widgetWithText(HFab, _en.roleCreate),
  'settingsNotifiers': () => find.widgetWithText(HFab, _en.notifierCreate),
  'settingsShares': () => find.widgetWithText(HFab, _en.shareCreate),
  'settingsTools': () => find.text(_en.importsTile),
  'settingsSubscription': () =>
      find.widgetWithText(HButton, _en.subscriptionCancelTitle),
  'settingsTrash': () => find.widgetWithText(HFab, _en.trashRestoreAll),
  'settingsImports': () =>
      find.widgetWithText(HButton, _en.importsExportAction),
  'settingsNotificationLog': () => find.text('inventory.item.created'),
  'settingsNotificationChannels': () =>
      find.widgetWithText(HButton, _en.commonSave),
  'apiKeys': () => find.widgetWithText(HFab, _en.apiKeyCreate),
  'profileRoot': () => find.text(_en.securityTitle),
  'profileSecurity': () => find.widgetWithText(HButton, _en.securityTotpSetup),
  'syncDiagnostics': () =>
      find.widgetWithText(HButton, _en.syncDiagnosticsSyncNow),
};

/// Pages that load nothing from the server (forms, static pages, local
/// state): when every read fails they look the same, so there is no retry.
const _noRemoteRead = {
  'settings',
  'settingsModules',
  'settingsChangePassword',
  'settingsEditProfile',
  'settingsAbout',
  'settingsSupport',
  'settingsTools',
  'settingsImports',
  'profileRoot',
  'syncDiagnostics',
};

/// Settings children sit under `/settings`; the standalone pages are
/// registered next to the shell by the app, so the harness gets them as
/// extra routes.
List<RouteBase> get _standalone => [
  syncDiagnosticsRoute,
  ...standaloneTopLevelRoutes.whereType<GoRoute>().where(
    (r) => r.path == Routes.apiKeys_ || r.path == Routes.profileRoot_,
  ),
];

/// The harness owner with the permissions every settings page gates on, so
/// the create / edit / delete controls are present.
final _owner = harnessUser.copyWith(
  permissions: const [
    'items:view',
    'items:create',
    'items:edit',
    'items:delete',
    'users:view',
    'users:invite',
    'users:remove',
    'roles:create',
    'roles:edit',
    'roles:delete',
    'shares:create',
    'shares:delete',
    'settings:edit',
    'notifications:view',
    'notifications:manage',
    'api_keys:create',
    'backups:view',
  ],
);

Future<GoRouter> _pump(
  WidgetTester tester,
  String path, {
  Map<String, Object> fixtures = const {},
}) async {
  final router = harnessRouter(initialLocation: path, extra: _standalone);
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  await pumpHarness(tester, router, [
    ...await harnessOverrides(user: _owner, fixtures: fixtures),
    appDatabaseProvider.overrideWithValue(db),
  ]);
  return router;
}

/// Pumps [spec]'s branch root, pushes [spec] over it, checks the bar and
/// taps Back. [loaded] answers every read; otherwise every read fails.
Future<void> _pushAndBack(
  WidgetTester tester,
  RouteSpec spec, {
  required bool loaded,
}) async {
  // Standalone pages (profile, API keys, sync diagnostics) are pushed over
  // the settings root, which is where the More hub links to them.
  final root = isShellRoute(spec.path) ? rootPathOf(spec) : Routes.settings_;
  final router = await _pump(
    tester,
    root,
    fixtures: loaded ? _fixtures : const {},
  );
  expect(tester.takeException(), isNull);

  if (spec.path != root) {
    router.push(concretePath(spec));
    await pumpFrames(tester);
  }
  expect(tester.takeException(), isNull, reason: spec.id);
  expect(routerPath(router), concretePath(spec));
  expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
  if (loaded) {
    expect(_primary[spec.id]!(), findsWidgets, reason: '${spec.id} action');
  } else if (!_noRemoteRead.contains(spec.id)) {
    expect(find.text(_en.commonRetry), findsWidgets, reason: spec.id);
  }

  if (spec.path == root) return;
  final context = tester.element(find.byType(Navigator).last);
  final back = backControl(_en, MaterialLocalizations.of(context));
  expect(back, findsWidgets, reason: '${spec.id} has no Back');
  await tester.tap(back.last, warnIfMissed: false);
  await pumpFrames(tester, 8);
  expect(tester.takeException(), isNull, reason: spec.id);
  expect(routerPath(router), root, reason: 'Back on ${spec.id}');
}

void main() {
  setUp(stillGlassBackground);

  test('settings route table covers every manifest id', () {
    expect(_routes.map((r) => r.id).toSet(), _primary.keys.toSet());
  });

  group(
    'every settings / profile route builds loaded, with bar and action',
    () {
      for (final spec in _routes) {
        testWidgets('route ${spec.id}', (tester) async {
          await _pushAndBack(tester, spec, loaded: true);
        });
      }
    },
  );

  group('every settings / profile route keeps its bar when reads fail', () {
    for (final spec in _routes) {
      testWidgets('route ${spec.id} (offline)', (tester) async {
        await _pushAndBack(tester, spec, loaded: false);
      });
    }
  });
}
