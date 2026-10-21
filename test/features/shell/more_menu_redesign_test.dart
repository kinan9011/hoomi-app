import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/_shared/branding/public_branding.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/locale_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/ui/more_menu_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../../helpers/screen_matrix.dart';

AuthUser _user({bool superuser = false}) => AuthUser(
  id: 'user-1',
  name: 'Anna Becker',
  email: 'anna@example.com',
  isSuperuser: superuser,
  isBlocked: false,
  defaultGroupId: 'group-1',
  groupIds: const <String>[],
  isOwner: true,
  oidcIssuer: null,
  oidcSubject: null,
  permissions: const <String>[],
  groupRole: 'Owner',
);

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuthController extends AuthController {
  _TestAuthController(
    AuthUser user, {
    required super.read,
    required super.tokenStore,
  }) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  int logoutCalls = 0;

  @override
  Future<void> checkSession() async {}

  @override
  Future<void> logout() async => logoutCalls++;
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());

  @override
  Future<GroupStorageInfo> fetchGroupStorage({CancelToken? cancelToken}) async {
    return const GroupStorageInfo(
      usedBytes: 512 * 1024 * 1024,
      limitBytes: 2 * 1024 * 1024 * 1024,
      percentUsed: 25,
    );
  }

  @override
  Future<List<GroupInfo>> fetchAllGroups({CancelToken? cancelToken}) async =>
      const [GroupInfo(id: 'group-1', name: 'Becker home')];
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> getString(String key) async => _values[key];

  @override
  Future<void> remove(String key) async => _values.remove(key);

  @override
  Future<void> setString(String key, String value) async =>
      _values[key] = value;
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController() : super(_FakeServerPreferencesStore(), '') {
    const url = 'http://localhost:7745';
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: url,
        validation: validateServerUrl(url),
        usesCustomUrl: false,
      ),
    );
  }
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());

  @override
  void initIAP(dynamic notifier) {}

  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({
    CancelToken? cancelToken,
  }) async =>
      const SubscriptionStatus(tier: SubscriptionTier.premium, isActive: true);

  @override
  void dispose() {}
}

const _allModuleIds = <String>{
  'inventory',
  'locations',
  'tags',
  'scanner',
  'maintenance',
  'calendar',
  'reports',
  'utilities',
  'expenses',
  'printing',
  'recipes',
  'food',
  'supplies',
  'shopping',
  'subscriptionTracker',
  'templates',
  'wardrobe',
};

late _TestAuthController _auth;

Future<GoRouter> _pump(
  WidgetTester tester, {
  bool superuser = false,
  BrandingSettings branding = const BrandingSettings(),
  double width = 390,
  double height = 6000,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer();
  addTearDown(container.dispose);
  _auth = _TestAuthController(
    _user(superuser: superuser),
    read: container.read,
    tokenStore: _FakeTokenStore(),
  );
  return pumpScreenAt(
    tester,
    screenBuilder: () => const MoreMenuScreen(),
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      authControllerProvider.overrideWith((ref) => _auth),
      enabledModulesProvider.overrideWithValue(_allModuleIds),
      settingsRepositoryProvider.overrideWith(
        (ref) => _FakeSettingsRepository(),
      ),
      publicBrandingProvider.overrideWith((ref) async => branding),
      serverConfigControllerProvider.overrideWith(
        (ref) => _TestServerConfigController(),
      ),
      paymentRepositoryProvider.overrideWith((ref) => _FakePaymentRepository()),
    ],
    width: width,
    height: height,
    locale: locale,
  );
}

String _location(GoRouter router) => router.state.uri.toString();

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(MoreMenuScreen)));

/// Taps [label], expects the router at [location], then comes back.
Future<void> _expectOpens(
  WidgetTester tester,
  GoRouter router,
  String label,
  String location,
) async {
  final row = find.text(label);
  expect(row, findsOneWidget, reason: label);
  await tester.tap(row);
  await tester.pumpAndSettle();
  expect(_location(router), location, reason: label);
  router.pop();
  await tester.pumpAndSettle();
  expect(_location(router), '/root', reason: label);
}

const _adminPages = <String, String>{
  'Users': Routes.adminUsers_,
  'Unblock Requests': Routes.adminUnblockRequests_,
  'Subscriptions': Routes.adminSubscriptions_,
  'Collections': Routes.adminCollections_,
  'Branding': Routes.adminBranding_,
  'Landing Page': Routes.adminLandingPage_,
  'Auth Providers': Routes.adminAuth_,
  'AI / MCP': Routes.adminAi_,
  'Backup': Routes.adminBackup_,
  'Modules': Routes.adminModules_,
  'Support links': Routes.adminSupportLinks_,
  'Instance settings': Routes.adminInstanceSettings_,
  'MCP configuration': Routes.adminMcpConfig_,
};

void main() {
  test('moreNotificationsNew is an ICU plural (en / de / ar forms)', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final de = lookupAppLocalizations(const Locale('de'));
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(en.moreNotificationsNew(1), '1 new');
    expect(en.moreNotificationsNew(3), '3 new');
    expect(de.moreNotificationsNew(1), '1 neu');
    expect(de.moreNotificationsNew(5), '5 neu');
    expect(ar.moreNotificationsNew(1), 'إشعار جديد واحد');
    expect(ar.moreNotificationsNew(2), 'إشعاران جديدان');
    expect(ar.moreNotificationsNew(3), '3 إشعارات جديدة');
    expect(ar.moreNotificationsNew(11), '11 إشعارًا جديدًا');
    expect(ar.moreNotificationsNew(100), '100 إشعار جديد');
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({});
  });

  group('keep-list (DESIGN_HANDOFF.md:332-346)', () {
    testWidgets('every pushed destination is still reachable', (tester) async {
      final router = await _pump(tester);

      expect(find.text('More'), findsOneWidget);
      expect(find.text('Anna Becker'), findsOneWidget);
      expect(find.text('Storage: 512 MB / 2,048 MB'), findsOneWidget);

      final destinations = <String, String>{
        'Profile': Routes.profileRoot_,
        'Members': Routes.settingsMembers_,
        'Invite someone': Routes.settingsInvites_,
        'Collection settings': Routes.settingsCollection_,
        'Look & feel': Routes.appearance_,
        'Your apps': Routes.settingsModules_,
        'Roles': Routes.settingsRoles_,
        'API Keys': Routes.apiKeys_,
        'Webhook Notifiers': Routes.settingsNotifiers_,
        'Shared Links': Routes.settingsShares_,
        'Tools': Routes.settingsTools_,
        'Imports / Exports': Routes.settingsImports_,
        'Trash': Routes.settingsTrash_,
        'Notifications': Routes.notifications_,
        'Notification Log': Routes.settingsNotificationLog_,
        'Notification Channels': Routes.settingsNotificationChannels_,
        'Security & sign-in': Routes.profileSecurity_,
        'Change Password': Routes.settingsChangePassword_,
        'Sync & backup': Routes.syncDiagnostics_,
        'About': Routes.settingsAbout_,
      };
      for (final MapEntry(key: label, value: location)
          in destinations.entries) {
        await _expectOpens(tester, router, label, location);
      }
    });

    testWidgets('Subscription row follows the payments gate', (tester) async {
      await _pump(tester);
      expect(
        find.text('Subscription'),
        Env.paymentsEnabled ? findsOneWidget : findsNothing,
      );
    });

    testWidgets('Switch household opens the collection switcher', (
      tester,
    ) async {
      await _pump(tester);
      await tester.tap(find.text('Switch household'));
      await tester.pumpAndSettle();
      expect(find.text('Switch Collection'), findsOneWidget);
      expect(find.text('Becker home'), findsOneWidget);
    });

    testWidgets('All apps opens the app launcher (old module rows)', (
      tester,
    ) async {
      await _pump(tester);
      await tester.tap(find.text('All apps'));
      await tester.pumpAndSettle();
      // Sheet title; every optional module is opened from there.
      expect(find.text('All apps'), findsNWidgets(2));
    });

    testWidgets('Theme sheet sets Light / Dark / System', (tester) async {
      await _pump(tester);
      expect(find.text('Theme'), findsOneWidget);
      await tester.tap(find.text('Theme'));
      await tester.pumpAndSettle();
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(
        _container(tester).read(themeModeNotifierProvider),
        ThemeMode.dark,
      );
      // The sheet closed and the row shows the new value.
      expect(find.text('Light'), findsNothing);
      expect(find.text('Dark'), findsOneWidget);
    });

    testWidgets('Language sheet sets the app language', (tester) async {
      await _pump(tester);
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      expect(find.text('English'), findsOneWidget);
      expect(find.text('Arabic'), findsOneWidget);
      await tester.tap(find.text('German'));
      await tester.pumpAndSettle();
      expect(
        _container(tester).read(localeNotifierProvider)?.languageCode,
        'de',
      );
    });

    testWidgets('In-app alerts is an HToggle that flips', (tester) async {
      await _pump(tester);
      expect(find.text('In-app alerts'), findsOneWidget);
      final toggle = find.widgetWithText(HRow, 'In-app alerts');
      HToggle read() => tester.widget<HToggle>(
        find.descendant(of: toggle, matching: find.byType(HToggle)),
      );
      expect(read().value, isTrue);
      await tester.tap(find.text('In-app alerts'));
      await tester.pumpAndSettle();
      expect(read().value, isFalse);
    });

    testWidgets('Help & tips lists configured support links', (tester) async {
      await _pump(
        tester,
        branding: const BrandingSettings(
          supportLinks: [
            SupportLink(label: 'Forum', url: 'https://example.com/forum'),
          ],
          helpLinks: HelpLinks(documentation: 'https://example.com/docs'),
        ),
      );
      await tester.tap(find.text('Help & tips'));
      await tester.pumpAndSettle();
      expect(find.text('Forum'), findsOneWidget);
      expect(find.text('Documentation'), findsOneWidget);
    });

    testWidgets('Help & tips opens only web and mail links', (tester) async {
      // Default url_launcher channel in tests; record what reaches it.
      const channel = MethodChannel('plugins.flutter.io/url_launcher');
      final launched = <String>[];
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'launch') {
          launched.add((call.arguments as Map)['url'] as String);
          return true;
        }
        return false;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await _pump(
        tester,
        branding: const BrandingSettings(
          supportLinks: [
            SupportLink(label: 'Script', url: 'javascript:alert(1)'),
            SupportLink(label: 'Local file', url: 'file:///etc/passwd'),
            SupportLink(label: 'Forum', url: 'https://example.com/forum'),
          ],
        ),
      );
      await tester.tap(find.text('Help & tips'));
      await tester.pumpAndSettle();

      for (final label in ['Script', 'Local file']) {
        await tester.tap(find.text(label));
        await tester.pump();
        expect(launched, isEmpty, reason: label);
        expect(find.text("Couldn't open the link."), findsOneWidget);
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
      }

      // Control: an https link does reach the launcher.
      await tester.tap(find.text('Forum'));
      await tester.pumpAndSettle();
      expect(launched, ['https://example.com/forum']);
      expect(find.text("Couldn't open the link."), findsNothing);
    });

    testWidgets('Help & tips is hidden when no links are configured', (
      tester,
    ) async {
      await _pump(tester);
      expect(find.text('Help & tips'), findsNothing);
      expect(find.text('Show welcome again'), findsOneWidget);
    });

    testWidgets('server URL and force offline live under Advanced', (
      tester,
    ) async {
      await _pump(tester);
      await tester.tap(find.text('Advanced'));
      await tester.pumpAndSettle();
      expect(find.text('Server URL'), findsOneWidget);
      expect(find.text('Force offline mode'), findsOneWidget);
    });
  });

  testWidgets('admin group only for superusers and lists 13 pages', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('Admin Panel'), findsNothing);
    for (final label in _adminPages.keys) {
      if (label == 'Subscriptions' && Env.paymentsEnabled) continue;
      expect(find.text(label), findsNothing, reason: label);
    }

    // A fresh scope, so the superuser account is the one read.
    await tester.pumpWidget(const SizedBox());
    final router = await _pump(tester, superuser: true, height: 7000);
    expect(find.text('Admin Panel'), findsOneWidget);
    expect(_adminPages, hasLength(13));
    for (final MapEntry(key: label, value: location) in _adminPages.entries) {
      await _expectOpens(tester, router, label, location);
    }
  });

  testWidgets('sign out asks confirmation', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.text('Sign Out of Hoomi'), findsWidgets);
    expect(_auth.logoutCalls, 0);

    // Keep: nothing happens.
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(_auth.logoutCalls, 0);

    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign Out').last);
    await tester.pumpAndSettle();
    expect(_auth.logoutCalls, 1);
  });

  testWidgets('Show welcome again opens onboarding replay', (tester) async {
    final router = await _pump(tester);
    await tester.tap(find.text('Show welcome again'));
    await tester.pumpAndSettle();
    expect(_location(router), '${Routes.onboarding_}?replay=1');
  });

  testWidgets('Advanced group collapsed by default', (tester) async {
    await _pump(tester);
    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Server URL'), findsNothing);
    expect(find.text('Force offline mode'), findsNothing);
  });

  testWidgets('fits 320 px at 2x text in Arabic', (tester) async {
    await _pump(
      tester,
      superuser: true,
      width: 320,
      height: 640,
      locale: kMatrixLocaleArScaled,
    );
    expect(tester.takeException(), isNull);
  });
}
