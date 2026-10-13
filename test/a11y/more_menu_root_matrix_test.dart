import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/ui/more_menu_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../helpers/screen_matrix.dart';

const _testUser = AuthUser(
  id: 'user-1',
  name: 'Test User',
  email: 'user@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'group-1',
  groupIds: <String>[],
  isOwner: false,
  oidcIssuer: null,
  oidcSubject: null,
  permissions: <String>[],
  groupRole: '',
);

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuthController extends AuthController {
  _TestAuthController({required super.read, required super.tokenStore}) {
    state = const AuthState(status: AuthStatus.authenticated, user: _testUser);
  }

  @override
  Future<void> checkSession() async {}
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());

  @override
  Future<AuthUser> fetchProfile({CancelToken? cancelToken}) async => _testUser;

  @override
  Future<AuthUser> updateProfile(
    UserUpdateRequest request, {
    CancelToken? cancelToken,
  }) async => _testUser;

  @override
  Future<GroupStorageInfo> fetchGroupStorage({CancelToken? cancelToken}) async {
    return const GroupStorageInfo(
      usedBytes: 512 * 1024 * 1024,
      limitBytes: 2 * 1024 * 1024 * 1024,
      percentUsed: 25,
    );
  }
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> getString(String key) async => _values[key];

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController(String url)
    : super(_FakeServerPreferencesStore(), '') {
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
  }) async {
    return const SubscriptionStatus(
      tier: SubscriptionTier.premium,
      isActive: true,
    );
  }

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

Future<List<Override>> buildMoreMenuOverrides() async {
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer();
  addTearDown(container.dispose);
  final authController = _TestAuthController(
    read: container.read,
    tokenStore: _FakeTokenStore(),
  );

  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    authControllerProvider.overrideWith((ref) => authController),
    enabledModulesProvider.overrideWithValue(_allModuleIds),
    settingsRepositoryProvider.overrideWith((ref) => _FakeSettingsRepository()),
    serverConfigControllerProvider.overrideWith(
      (ref) => _TestServerConfigController('http://localhost:7745'),
    ),
    paymentRepositoryProvider.overrideWith((ref) => _FakePaymentRepository()),
  ];
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'MoreMenuScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      final overrides = await buildMoreMenuOverrides();
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const MoreMenuScreen(),
        overrides: overrides,
      );
    },
  );

  testWidgets(
    'MoreMenuScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      final overrides = await buildMoreMenuOverrides();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const MoreMenuScreen(),
        overrides: overrides,
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );

  testWidgets('lists Trash once (it was also under Appearance)', (
    tester,
  ) async {
    final overrides = await buildMoreMenuOverrides();
    await pumpScreenAt(
      tester,
      screenBuilder: () => const MoreMenuScreen(),
      overrides: overrides,
      width: 390,
      height: 4000,
      locale: kMatrixLocaleEn,
    );

    expect(find.text('Trash'), findsOneWidget);
    expect(find.text('Storage: 512 MB / 2,048 MB'), findsOneWidget);
  });
}
