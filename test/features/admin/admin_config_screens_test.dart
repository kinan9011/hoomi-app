// Widget tests for the admin instance-configuration screens against a fake
// backend: 320 px phones at 130% text in en/de/ar (RTL), a tablet, and the
// flows whose bugs were fixed (dirty tracking, link removal, slug-keyed auth
// providers, snake_case MCP config, backup job contract).
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/ui/admin_ai_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_auth_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_backup_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_branding_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_instance_settings_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_landing_page_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_modules_screen.dart';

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
    if (!routes.containsKey(key)) {
      return ResponseBody.fromString(
        '{"error":"not found"}',
        404,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    return ResponseBody.fromString(
      json.encode(routes[key]),
      200,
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
    {'label': 'Second link', 'url': 'https://second.example', 'icon': 'star'},
  ],
  'helpLinks': {
    'documentation': 'https://docs.example',
    'reportBug': '',
    'requestFeature': '',
  },
};

const _provider = {
  'id': 'p1',
  'slug': 'company-sso-with-a-long-identifier',
  'type': 'oidc',
  'preset': null,
  'enabled': true,
  'displayName': 'Company single sign-on with a very long display name',
  'clientId': 'client',
  'issuerUrl': 'https://idp.example',
  'scopes': ['openid'],
  'emailClaim': 'email',
  'nameClaim': 'name',
};

const _instanceSettings = {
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

final _routes = <String, Object?>{
  'GET /api/v1/admin/settings': _instanceSettings,
  'PUT /api/v1/admin/settings': _instanceSettings,
  'GET /api/v1/branding': _branding,
  'PUT /api/v1/branding': {..._branding, 'appName': 'Renamed'},
  'PUT /api/v1/branding/support-links': _branding,
  'PUT /api/v1/branding/help-links': _branding,
  'GET /api/v1/admin/landing-page': {
    'mode': 'code',
    'customHtml': '<h1>Hello</h1>',
    'hero': {'title': 'Keep me'},
  },
  'PUT /api/v1/admin/landing-page': {
    'mode': 'visual',
    'customHtml': '<h1>Hello</h1>',
    'hero': {'title': 'Keep me'},
  },
  'GET /api/v1/admin/auth/providers': {
    'items': [_provider],
  },
  'PUT /api/v1/admin/auth/providers/company-sso-with-a-long-identifier': {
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
    'access_level': 'full',
    'modules': <String, Object>{},
    'admin_operations': false,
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
      'name': 'Nightly backup of everything in the household',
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
};

(List<Override>, _FakeServer) _backend() {
  final server = _FakeServer(Map.of(_routes));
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

/// Fails when a multi-character label was squeezed to a sliver (the
/// "one letter per line" layout bug).
void _expectNoSqueezedText(WidgetTester tester) {
  for (final element in find.byType(RichText).evaluate()) {
    final paragraph = element.renderObject as RenderParagraph?;
    if (paragraph == null || !paragraph.hasSize) continue;
    final text = paragraph.text.toPlainText().trim();
    if (text.length < 6 || paragraph.size.width == 0) continue;
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(40),
      reason: '"$text" is only ${paragraph.size.width}px wide',
    );
  }
}

final _screens = <String, Widget Function()>{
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

const _phoneLocales = [
  MatrixLocale(Locale('en'), 1.3),
  MatrixLocale(Locale('de'), 1.3),
  MatrixLocale(Locale('ar'), 1.3),
];

void main() {
  group('layout', () {
    for (final entry in _screens.entries) {
      testWidgets('${entry.key} fits 320 px at 130% text in en/de/ar', (
        tester,
      ) async {
        for (final locale in _phoneLocales) {
          final (overrides, _) = _backend();
          await pumpScreenAt(
            tester,
            screenBuilder: entry.value,
            overrides: overrides,
            width: 320,
            height: 720,
            locale: locale,
          );
          expect(tester.takeException(), isNull, reason: '$locale');
          _expectNoSqueezedText(tester);
        }
      });

      testWidgets('${entry.key} fits a tablet', (tester) async {
        final (overrides, _) = _backend();
        await pumpScreenAt(
          tester,
          screenBuilder: entry.value,
          overrides: overrides,
          width: 900,
          height: 1200,
        );
        expect(tester.takeException(), isNull);
        _expectNoSqueezedText(tester);
      });
    }
  });

  group('branding', () {
    testWidgets('save stays disabled until the name changes', (tester) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminBrandingScreen(),
        overrides: overrides,
      );

      HButton saveButton() =>
          tester.widget<HButton>(find.widgetWithText(HButton, 'Save changes'));
      expect(saveButton().onPressed, isNull);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'App name'),
        'Renamed',
      );
      await tester.pump();
      expect(saveButton().onPressed, isNotNull);

      await tester.tap(find.widgetWithText(HButton, 'Save changes'));
      await tester.pumpAndSettle();

      expect(server.sent['PUT /api/v1/branding'], {'appName': 'Renamed'});
      expect(find.text('Branding saved.'), findsOneWidget);
      expect(saveButton().onPressed, isNull);
    });

    testWidgets('removing the first support link keeps the second', (
      tester,
    ) async {
      final (overrides, _) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminBrandingScreen(initialTab: 1),
        overrides: overrides,
        height: 2000,
      );
      expect(find.text('First link'), findsOneWidget);

      await tester.tap(find.byTooltip('Remove link').first);
      await tester.pumpAndSettle();

      expect(find.text('First link'), findsNothing);
      expect(find.text('Second link'), findsOneWidget);
      expect(find.text('https://second.example'), findsOneWidget);
    });
  });

  group('landing page', () {
    testWidgets('switching to the standard layout keeps hero content', (
      tester,
    ) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminLandingPageScreen(),
        overrides: overrides,
        height: 1400,
      );

      await tester.tap(find.text('Standard layout'));
      await tester.pump();
      await tester.tap(find.widgetWithText(HButton, 'Save changes'));
      await tester.pumpAndSettle();

      final body = server.sent['PUT /api/v1/admin/landing-page']! as Map;
      expect(body['mode'], 'visual');
      expect(body['hero'], {'title': 'Keep me'});
      expect(find.text('Landing page saved.'), findsOneWidget);
    });
  });

  group('auth providers', () {
    testWidgets('the enable switch PUTs the provider by slug', (tester) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminAuthScreen(),
        overrides: overrides,
      );

      await tester.tap(find.byType(HToggle));
      await tester.pumpAndSettle();

      final body =
          server.sent['PUT /api/v1/admin/auth/providers/company-sso-with-a-long-identifier']!
              as Map;
      expect(body['enabled'], isFalse);
      expect(body['clientSecret'], '');
      expect(body['issuerUrl'], 'https://idp.example');
    });

    testWidgets('the editor opens full screen on a phone without overflow', (
      tester,
    ) async {
      final (overrides, _) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminAuthScreen(),
        overrides: overrides,
        width: 320,
        height: 720,
        locale: const MatrixLocale(Locale('de'), 1.3),
      );

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsOneWidget);
      expect(tester.takeException(), isNull);
      _expectNoSqueezedText(tester);
    });
  });

  group('ai / mcp', () {
    testWidgets('saving sends the snake_case access level', (tester) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminAiScreen(),
        overrides: overrides,
        height: 1600,
      );

      await tester.tap(find.text('Full access'));
      await tester.pump();
      await tester.tap(find.widgetWithText(HButton, 'Save changes'));
      await tester.pumpAndSettle();

      final body = server.sent['PUT /api/v1/mcp/config']! as Map;
      expect(body['access_level'], 'full');
      expect(find.text('MCP configuration saved'), findsOneWidget);
    });
  });

  group('modules', () {
    testWidgets('critical modules cannot be switched off', (tester) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminModulesScreen(),
        overrides: overrides,
      );

      // Critical modules ignore taps; the other one PUTs.
      final toggles = find.byType(HToggle);
      expect(toggles, findsNWidgets(2));
      await tester.tap(toggles.first, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(server.calls.where((c) => c.startsWith('PUT')), isEmpty);
      await tester.tap(toggles.last);
      await tester.pumpAndSettle();
      expect(server.calls.where((c) => c.startsWith('PUT')), [
        'PUT /api/v1/admin/modules/pantry',
      ]);
      expect(find.text('Required'), findsOneWidget);
      expect(find.text('Not included in the current plan'), findsOneWidget);
    });
  });

  group('instance settings', () {
    testWidgets('saves edits and validates the maintenance time', (
      tester,
    ) async {
      final (overrides, server) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () =>
            AdminInstanceSettingsScreen(localAuth: _PassAuth()),
        overrides: overrides,
        height: 3200,
      );

      HButton saveButton() =>
          tester.widget<HButton>(find.widgetWithText(HButton, 'Save changes'));
      expect(saveButton().onPressed, isNull);

      final time = find.widgetWithText(TextFormField, 'Start time (UTC)');
      await tester.enterText(time, '25:00');
      await tester.pump();
      expect(
        find.text('Use 24-hour HH:MM, for example 02:00.'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(HButton, 'Save changes'));
      await tester.pumpAndSettle();
      expect(server.calls, isNot(contains('PUT /api/v1/admin/settings')));

      await tester.enterText(time, '03:15');
      await tester.pump();
      await tester.tap(find.widgetWithText(HButton, 'Save changes'));
      await tester.pumpAndSettle();

      final body = server.sent['PUT /api/v1/admin/settings']! as Map;
      expect(body['maintenanceTimeUtc'], '03:15');
      expect(body['maxCollectionsPerUser'], 5);
      expect(body['securityEventRetentionDays'], 365);
      expect(find.text('Instance settings saved.'), findsOneWidget);
      expect(saveButton().onPressed, isNull);
    });
  });

  group('dialogs at 320 px', () {
    Future<void> openFromBackup(
      WidgetTester tester,
      MatrixLocale locale, {
      required Future<void> Function() open,
    }) async {
      final (overrides, _) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminBackupScreen(),
        overrides: overrides,
        width: 320,
        height: 720,
        locale: locale,
      );
      await open();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale');
      _expectNoSqueezedText(tester);
    }

    for (final locale in _phoneLocales) {
      testWidgets('schedule editor in $locale', (tester) async {
        await openFromBackup(
          tester,
          locale,
          open: () async {
            final schedules = find.byIcon(Icons.event_repeat_outlined);
            await tester.ensureVisible(schedules);
            await tester.pumpAndSettle();
            await tester.tap(schedules);
            await tester.pumpAndSettle();
            await tester.ensureVisible(find.byIcon(Icons.add).first);
            await tester.pumpAndSettle();
            await tester.tap(find.byIcon(Icons.add).first);
          },
        );
        expect(find.byType(AlertDialog), findsOneWidget);
      });

      testWidgets('restore dialog in $locale', (tester) async {
        await openFromBackup(
          tester,
          locale,
          open: () async {
            final button = find.byIcon(Icons.settings_backup_restore).first;
            await tester.ensureVisible(button);
            await tester.pumpAndSettle();
            await tester.tap(button);
          },
        );
        expect(find.byType(AlertDialog), findsOneWidget);
      });
    }
  });

  group('backup', () {
    testWidgets('lists exports from the jobs contract', (tester) async {
      final (overrides, _) = _backend();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const AdminBackupScreen(),
        overrides: overrides,
      );

      expect(find.text('hoomi-backup-2026-03-04.zip'), findsOneWidget);
      expect(find.textContaining('5.0 MB'), findsOneWidget);
    });
  });
}
