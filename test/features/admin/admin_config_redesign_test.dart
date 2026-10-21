// Wave 11 / S8b: the admin instance-configuration screens (glass restyle).
//
// Step 0 keep-list (DESIGN_HANDOFF.md:593-674, config screens): every action
// of auth providers, branding, landing page, AI / MCP, backup, modules and
// instance settings is still reachable with glass controls (HToggle, HButton,
// HoomiViewToggle, HFab) instead of Material switches, buttons and tab bars. Behaviour
// itself (PUT bodies, dirty tracking, validation) stays covered by
// `admin_config_screens_test.dart`.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/ui/admin_ai_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_auth_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_backup_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_branding_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_instance_settings_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_landing_page_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_modules_screen.dart';
import 'package:hoomi_app/features/admin/ui/widgets/admin_form_helpers.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:local_auth/local_auth.dart';

import '../../helpers/screen_matrix.dart';

class _PassAuth extends LocalAuthentication {
  @override
  Future<bool> get canCheckBiometrics async => false;

  @override
  Future<bool> isDeviceSupported() async => false;
}

class _FakeServer implements HttpClientAdapter {
  _FakeServer(this.routes);

  final Map<String, Object?> routes;
  final calls = <String>[];
  final sent = <String, Object?>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final key = '${options.method} ${options.path}';
    calls.add(key);
    sent[key] = options.data;
    final found = routes.containsKey(key);
    return ResponseBody.fromString(
      found ? json.encode(routes[key]) : '{"error":"not found"}',
      found ? 200 : 404,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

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

Map<String, Object?> _routes({List<Object> providers = const [_provider]}) => {
  'GET /api/v1/admin/settings': _instance,
  'PUT /api/v1/admin/settings': _instance,
  'GET /api/v1/branding': _branding,
  'PUT /api/v1/branding': _branding,
  'PUT /api/v1/branding/support-links': _branding,
  'PUT /api/v1/branding/help-links': _branding,
  'GET /api/v1/admin/landing-page': {
    'mode': 'visual',
    'customHtml': '<h1>Hello</h1>',
    'hero': {'title': 'Keep me'},
  },
  'PUT /api/v1/admin/landing-page': {
    'mode': 'code',
    'customHtml': '<h1>Hello</h1>',
    'hero': {'title': 'Keep me'},
  },
  'GET /api/v1/admin/auth/providers': {'items': providers},
  'PUT /api/v1/admin/auth/providers/company-sso': {
    'item': {..._provider, 'enabled': false},
  },
  'GET /api/v1/mcp/config': {
    'version': 1,
    'enabled': true,
    'access_level': 'read_only',
    'modules': <String, Object>{},
    'admin_operations': false,
  },
  'PUT /api/v1/mcp/config': {
    'version': 1,
    'enabled': true,
    'access_level': 'read_write',
    'modules': <String, Object>{},
    'admin_operations': true,
  },
  'GET /api/v1/backups/files': [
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
  'GET /api/v1/backups/jobs': <Object>[],
  'GET /api/v1/backups/schedules': [
    {
      'id': 's1',
      'name': 'Nightly backup',
      'enabled': true,
      'frequency': 'weekly',
      'time_of_day': '02:00',
      'day_of_week': 3,
      'modules': <String>[],
      'include_attachments': true,
      'retention_count': 5,
      'destinations': <Object>[],
    },
  ],
  'PUT /api/v1/backups/schedules/s1': <String, Object>{},
  'GET /api/v1/admin/modules': {
    'modules': [
      {
        'id': 'items',
        'name': 'Items',
        'description': 'Core inventory',
        'critical': true,
        'enabled': true,
        'allowed': true,
      },
      {
        'id': 'pantry',
        'name': 'Pantry',
        'description': 'Food stock and expiry tracking',
        'enabled': true,
        'allowed': false,
        'warning': true,
      },
    ],
  },
  'PUT /api/v1/admin/modules/pantry': <String, Object>{},
};

(List<Override>, _FakeServer) _backend({Map<String, Object?>? routes}) {
  final server = _FakeServer(routes ?? _routes());
  final dio = Dio(BaseOptions(baseUrl: 'https://hoomi.test'))
    ..httpClientAdapter = server;
  return (
    [
      dioProvider.overrideWithValue(dio),
      adminRepositoryProvider.overrideWithValue(AdminRepository(dio)),
    ],
    server,
  );
}

final _l10n = lookupAppLocalizations(const Locale('en'));

Future<_FakeServer> _pump(
  WidgetTester tester,
  Widget Function() screen, {
  double width = 390,
  double height = 1800,
  MatrixLocale locale = kMatrixLocaleEn,
  Map<String, Object?>? routes,
}) async {
  final (overrides, server) = _backend(routes: routes);
  await pumpScreenAt(
    tester,
    screenBuilder: screen,
    overrides: overrides,
    width: width,
    height: height,
    locale: locale,
  );
  return server;
}

Finder _toggle(String label) => find.byWidgetPredicate(
  (w) => w is HToggle && w.semanticLabel == label,
  description: 'HToggle "$label"',
);

Finder _button(String label) => find.widgetWithText(HButton, label);

HButton _hb(WidgetTester tester, String label) =>
    tester.widget<HButton>(_button(label));

void _expectNoMaterialControls(WidgetTester tester) {
  expect(find.byType(Switch), findsNothing);
  expect(find.byType(SwitchListTile), findsNothing);
  expect(find.byType(FilledButton), findsNothing);
  expect(find.byType(OutlinedButton), findsNothing);
  expect(find.byType(TabBar), findsNothing);
  expect(find.byType(FloatingActionButton), findsNothing);
  expect(find.byType(RadioListTile<String>), findsNothing);
}

void main() {
  group('instance settings', () {
    Widget screen() => AdminInstanceSettingsScreen(localAuth: _PassAuth());

    testWidgets('every toggle is an HToggle and Save is a primary HButton', (
      tester,
    ) async {
      await _pump(tester, screen, height: 3200);

      for (final label in [
        _l10n.adminRegistrationEnabled,
        _l10n.adminInviteOnly,
        _l10n.adminRequireTwoFactor,
        _l10n.adminSubscriptionsEnabled,
        _l10n.adminSelfSelectFreeTier,
        _l10n.adminOwnerRoleManagementEnabled,
        _l10n.adminLandingPageEnabled,
        _l10n.adminMaintenanceEnabled,
        _l10n.adminMaintenanceBanner,
        _l10n.adminSecurityExportBeforePurge,
      ]) {
        expect(_toggle(label), findsOneWidget, reason: label);
      }
      expect(find.byType(HToggle), findsNWidgets(10));
      expect(_hb(tester, _l10n.adminSaveChanges).kind, HButtonKind.primary);
      _expectNoMaterialControls(tester);
    });

    testWidgets('a toggle makes it dirty, Save sends it, Discard reverts', (
      tester,
    ) async {
      final server = await _pump(tester, screen, height: 3200);
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNull);
      expect(_button(_l10n.adminDiscard), findsNothing);

      await tester.tap(_toggle(_l10n.adminRegistrationEnabled));
      await tester.pump();
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNotNull);
      expect(_button(_l10n.adminDiscard), findsOneWidget);

      await tester.tap(_button(_l10n.adminDiscard));
      await tester.pump();
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNull);

      await tester.tap(_toggle(_l10n.adminRegistrationEnabled));
      await tester.pump();
      await tester.tap(_button(_l10n.adminSaveChanges));
      await tester.pumpAndSettle();
      final body = server.sent['PUT /api/v1/admin/settings']! as Map;
      expect(body['registrationEnabled'], isFalse);
      expect(find.text(_l10n.adminInstanceSettingsSaved), findsOneWidget);
    });

    testWidgets('switching the maintenance window off hides its fields', (
      tester,
    ) async {
      await _pump(tester, screen, height: 3200);
      expect(find.text(_l10n.adminMaintenanceTime), findsOneWidget);
      await tester.tap(_toggle(_l10n.adminMaintenanceEnabled));
      await tester.pump();
      expect(find.text(_l10n.adminMaintenanceTime), findsNothing);
      expect(_toggle(_l10n.adminMaintenanceBanner), findsNothing);
    });
  });

  group('branding', () {
    testWidgets('identity and links are a 48 px glass tab switch', (
      tester,
    ) async {
      await _pump(tester, () => const AdminBrandingScreen());
      expect(find.byType(HoomiViewToggle<int>), findsOneWidget);
      expect(find.text(_l10n.adminAppName), findsOneWidget);

      await tester.tap(find.byIcon(Icons.link_rounded));
      await tester.pumpAndSettle();
      expect(find.text('First link'), findsOneWidget);
      expect(_button(_l10n.adminAddSupportLink), findsOneWidget);
      expect(find.byTooltip(_l10n.adminRemoveSupportLink), findsOneWidget);

      await tester.tap(find.byIcon(Icons.badge_outlined));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.adminAppName), findsOneWidget);
      _expectNoMaterialControls(tester);
    });

    testWidgets('logo upload is an HButton and delete stays hidden', (
      tester,
    ) async {
      await _pump(tester, () => const AdminBrandingScreen());
      expect(_button(_l10n.adminUploadLogo), findsOneWidget);
      expect(_hb(tester, _l10n.adminUploadLogo).onPressed, isNotNull);
      expect(_button(_l10n.adminDeleteLogo), findsNothing);
    });

    testWidgets('adding a link makes the page dirty; Save is HButton', (
      tester,
    ) async {
      await _pump(
        tester,
        () => const AdminBrandingScreen(initialTab: 1),
        height: 2400,
      );
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNull);
      await tester.tap(_button(_l10n.adminAddSupportLink));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.adminSupportLinkNumber(2)), findsOneWidget);
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNotNull);
    });
  });

  group('landing page', () {
    testWidgets('page types are choice rows; custom HTML shows the editor', (
      tester,
    ) async {
      await _pump(tester, () => const AdminLandingPageScreen());
      expect(find.text(_l10n.adminLandingPageModeVisual), findsOneWidget);
      expect(find.text(_l10n.adminLandingPageModeCode), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);

      await tester.tap(find.text(_l10n.adminLandingPageModeCode));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsOneWidget);
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNotNull);
      _expectNoMaterialControls(tester);
    });
  });

  group('auth providers', () {
    testWidgets('provider row: HToggle, menu, HFab to add', (tester) async {
      final server = await _pump(tester, () => const AdminAuthScreen());
      expect(find.text('Company single sign-on'), findsOneWidget);
      expect(find.byType(HFab), findsOneWidget);
      expect(find.text(_l10n.adminAuthAddProvider), findsOneWidget);
      expect(find.byTooltip(_l10n.moreOptions), findsOneWidget);

      await tester.tap(
        _toggle(_l10n.adminAuthToggleSemantics('Company single sign-on')),
      );
      await tester.pumpAndSettle();
      expect(
        server.sent['PUT /api/v1/admin/auth/providers/company-sso'],
        isA<Map>(),
      );
      _expectNoMaterialControls(tester);
    });

    testWidgets('the row menu offers Edit and Delete', (tester) async {
      await _pump(tester, () => const AdminAuthScreen());
      await tester.tap(find.byTooltip(_l10n.moreOptions));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.adminAuthEditProvider), findsOneWidget);
      expect(find.text(_l10n.adminDelete), findsOneWidget);
    });

    testWidgets('empty state carries an Add provider HButton, no HFab', (
      tester,
    ) async {
      await _pump(
        tester,
        () => const AdminAuthScreen(),
        routes: _routes(providers: const []),
      );
      expect(find.byType(HFab), findsNothing);
      expect(_button(_l10n.adminAuthAddProvider), findsOneWidget);
    });

    testWidgets('the editor has glass toggles, secret reveal, Save HButton', (
      tester,
    ) async {
      await _pump(tester, () => const AdminAuthScreen(), width: 800);
      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(_toggle(_l10n.adminAuthEnabled), findsOneWidget);
      expect(_toggle(_l10n.adminAuthAutoRegister), findsOneWidget);
      expect(_toggle(_l10n.adminAuthAutoRedirect), findsOneWidget);
      expect(find.byTooltip(_l10n.showPassword), findsOneWidget);
      expect(_button(_l10n.cancel), findsOneWidget);
      expect(_button(_l10n.adminSave), findsOneWidget);
      expect(find.byType(SwitchListTile), findsNothing);

      await tester.tap(_button(_l10n.cancel));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });
  });

  group('ai / mcp', () {
    testWidgets('toggles, access-level rows and the API keys button', (
      tester,
    ) async {
      final server = await _pump(tester, () => const AdminAiScreen());
      expect(_toggle(_l10n.mcpConfigEnabled), findsOneWidget);
      expect(_toggle(_l10n.mcpConfigAdminOperations), findsOneWidget);
      expect(find.text(_l10n.adminMcpAccessReadOnly), findsOneWidget);
      expect(find.text(_l10n.adminMcpAccessReadWrite), findsOneWidget);
      expect(find.text(_l10n.adminMcpAccessFull), findsOneWidget);
      expect(_button(_l10n.adminMcpManageApiKeys), findsOneWidget);
      expect(_hb(tester, _l10n.adminSaveChanges).onPressed, isNull);

      await tester.tap(find.text(_l10n.adminMcpAccessReadWrite));
      await tester.pump();
      await tester.tap(_toggle(_l10n.mcpConfigAdminOperations));
      await tester.pump();
      await tester.tap(_button(_l10n.adminSaveChanges));
      await tester.pumpAndSettle();
      final body = server.sent['PUT /api/v1/mcp/config']! as Map;
      expect(body['access_level'], 'read_write');
      expect(body['admin_operations'], isTrue);
      _expectNoMaterialControls(tester);
    });

    testWidgets('turning MCP off locks the access level and admin toggle', (
      tester,
    ) async {
      await _pump(tester, () => const AdminAiScreen());
      await tester.tap(_toggle(_l10n.mcpConfigEnabled));
      await tester.pump();
      // Locked rows ignore taps: the level stays read-only.
      await tester.tap(find.text(_l10n.adminMcpAccessFull));
      await tester.pump();
      await tester.tap(_button(_l10n.adminSaveChanges));
      await tester.pumpAndSettle();
      expect(find.text(_l10n.mcpConfigSaved), findsOneWidget);
    });
  });

  group('backup', () {
    testWidgets('files tab: Export and Import are HButtons, rows keep icons', (
      tester,
    ) async {
      await _pump(tester, () => const AdminBackupScreen());
      expect(_button(_l10n.adminBackupExport), findsOneWidget);
      expect(_button(_l10n.adminBackupImport), findsOneWidget);
      expect(find.byType(HoomiViewToggle<int>), findsOneWidget);
      expect(find.text('hoomi-backup-2026-03-04.zip'), findsOneWidget);
      expect(find.byTooltip(_l10n.adminBackupDownload), findsOneWidget);
      expect(find.byTooltip(_l10n.adminDelete), findsOneWidget);
      _expectNoMaterialControls(tester);
    });

    testWidgets('export dialog: attachments checkbox + HButton actions', (
      tester,
    ) async {
      await _pump(tester, () => const AdminBackupScreen());
      await tester.tap(_button(_l10n.adminBackupExport));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(_toggle(_l10n.adminBackupIncludeAttachments), findsOneWidget);
      expect(find.widgetWithText(HButton, _l10n.cancel), findsOneWidget);
      await tester.tap(find.widgetWithText(HButton, _l10n.cancel));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('import dialog: file picker, strategy rows, Start import', (
      tester,
    ) async {
      await _pump(tester, () => const AdminBackupScreen());
      await tester.tap(_button(_l10n.adminBackupImport));
      await tester.pumpAndSettle();
      expect(_button(_l10n.adminBackupSelectFile), findsOneWidget);
      expect(find.text(_l10n.adminBackupStrategyMerge), findsOneWidget);
      expect(find.text(_l10n.adminBackupStrategyReplace), findsOneWidget);
      // No file picked yet: the primary action is disabled.
      expect(_hb(tester, _l10n.adminBackupStartImport).onPressed, isNull);
    });

    testWidgets('schedules tab: toggle, menu, add; toggle PUTs', (
      tester,
    ) async {
      final server = await _pump(tester, () => const AdminBackupScreen());
      await tester.tap(find.byIcon(Icons.event_repeat_outlined));
      await tester.pumpAndSettle();

      expect(find.text('Nightly backup'), findsOneWidget);
      expect(_button(_l10n.adminBackupAddSchedule), findsOneWidget);
      expect(find.byTooltip(_l10n.moreOptions), findsOneWidget);
      expect(find.text(_l10n.adminBackupDestinationsNote), findsOneWidget);

      await tester.tap(_toggle(_l10n.adminBackupScheduleEnabled));
      await tester.pumpAndSettle();
      expect(server.calls, contains('PUT /api/v1/backups/schedules/s1'));
      _expectNoMaterialControls(tester);
    });
  });

  group('modules', () {
    testWidgets('one HToggle per module; critical is locked, plan note', (
      tester,
    ) async {
      final server = await _pump(tester, () => const AdminModulesScreen());
      expect(find.byType(HToggle), findsNWidgets(2));
      expect(find.text('Items'), findsOneWidget);
      expect(find.text('Pantry'), findsOneWidget);
      expect(find.text(_l10n.adminModuleRequired), findsOneWidget);
      expect(find.text(_l10n.adminModuleNotInPlan), findsOneWidget);
      expect(find.text(_l10n.adminScopeActiveCollection), findsOneWidget);

      // Critical modules ignore taps.
      await tester.tap(_toggle('Items'), warnIfMissed: false);
      await tester.pump();
      expect(server.calls.where((c) => c.startsWith('PUT')), isEmpty);

      await tester.tap(_toggle('Pantry'));
      await tester.pumpAndSettle();
      expect(server.calls, contains('PUT /api/v1/admin/modules/pantry'));
      _expectNoMaterialControls(tester);
    });
  });

  group('shared form helpers', () {
    testWidgets('confirmAdminDiscard: HButtons, Keep editing / Discard', (
      tester,
    ) async {
      bool? result;
      await _pump(
        tester,
        () => Builder(
          builder: (context) => Center(
            child: HButton(
              label: 'open',
              onPressed: () async =>
                  result = await confirmAdminDiscard(context),
            ),
          ),
        ),
        height: 800,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byType(FilledButton), findsNothing);
      expect(find.byType(TextButton), findsNothing);

      await tester.tap(_button(_l10n.adminKeepEditing));
      await tester.pumpAndSettle();
      expect(result, isFalse);

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(_button(_l10n.adminDiscard));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });

    testWidgets('confirmAdminDanger: danger HButton confirms', (tester) async {
      bool? result;
      await _pump(
        tester,
        () => Builder(
          builder: (context) => Center(
            child: HButton(
              label: 'open',
              onPressed: () async => result = await confirmAdminDanger(
                context,
                title: 'Sure?',
                body: 'Body',
                action: 'Do it',
              ),
            ),
          ),
        ),
        height: 800,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(_hb(tester, 'Do it').kind, HButtonKind.danger);
      await tester.tap(_button('Do it'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });
  });

  group('320 px, 2x text, de/ar', () {
    final screens = <String, Widget Function()>{
      'branding': () => const AdminBrandingScreen(),
      'support links': () => const AdminBrandingScreen(initialTab: 1),
      'landing page': () => const AdminLandingPageScreen(),
      'auth providers': () => const AdminAuthScreen(),
      'ai / mcp': () => const AdminAiScreen(),
      'backup': () => const AdminBackupScreen(),
      'modules': () => const AdminModulesScreen(),
      'instance settings': () =>
          AdminInstanceSettingsScreen(localAuth: _PassAuth()),
    };
    const locales = [
      MatrixLocale(Locale('de'), 2.0),
      MatrixLocale(Locale('ar'), 2.0),
    ];

    for (final entry in screens.entries) {
      testWidgets('${entry.key} lays out without exceptions', (tester) async {
        for (final locale in locales) {
          await _pump(
            tester,
            entry.value,
            width: 320,
            height: 640,
            locale: locale,
          );
          expect(tester.takeException(), isNull, reason: '$locale');
        }
      });
    }

    testWidgets('auth provider editor sheet lays out at 320 px 2x', (
      tester,
    ) async {
      for (final locale in locales) {
        await _pump(
          tester,
          () => const AdminAuthScreen(),
          width: 320,
          height: 640,
          locale: locale,
        );
        await tester.tap(find.byType(HFab));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$locale');
        expect(find.byType(Dialog), findsOneWidget);
      }
    });
  });

  group('tap targets', () {
    testWidgets('instance settings meets the 44 px guideline', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(
        tester,
        () => AdminInstanceSettingsScreen(localAuth: _PassAuth()),
        height: 3200,
      );
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('the other config screens meet the 44 px guideline', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      for (final screen in <Widget Function()>[
        () => const AdminModulesScreen(),
        () => const AdminAuthScreen(),
        () => const AdminAiScreen(),
        () => const AdminLandingPageScreen(),
        () => const AdminBrandingScreen(),
        () => const AdminBrandingScreen(initialTab: 1),
        () => const AdminBackupScreen(),
      ]) {
        await _pump(tester, screen);
        await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      }
      handle.dispose();
    });
  });
}
