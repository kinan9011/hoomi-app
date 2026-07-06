import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/routing/page_header_provider.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository() : super(Dio());
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());
  @override
  void initIAP(dynamic notifier) {}
  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({CancelToken? cancelToken}) async =>
      const SubscriptionStatus(tier: SubscriptionTier.premium, isActive: true);
  @override
  void dispose() {}
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());
  @override
  Future<AuthUser> fetchProfile({CancelToken? cancelToken}) async => _user;
  @override
  Future<AuthUser> updateProfile(UserUpdateRequest request, {CancelToken? cancelToken}) async =>
      _user;
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  final Map<String, String> _values = {};
  @override
  Future<String?> getString(String key) async => _values[key];
  @override
  Future<void> remove(String key) async => _values.remove(key);
  @override
  Future<void> setString(String key, String value) async => _values[key] = value;
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController(String url) : super(_FakeServerPreferencesStore(), '') {
    state = AsyncData(ServerConfigState(
      currentBaseUrl: url,
      validation: validateServerUrl(url),
      usesCustomUrl: false,
    ));
  }
}

class _Authed extends AuthController {
  _Authed({required super.read, required super.tokenStore}) {
    state = const AuthState(status: AuthStatus.authenticated, user: _user);
  }
  @override
  Future<void> checkSession() async {}
}

class _Dashboard extends DashboardController {
  _Dashboard() : super(repository: _FakeDashboardRepository(), cancelToken: CancelToken());
}

class _Items extends ItemsController {
  _Items() : super(repository: _FakeItemsRepository(), cancelToken: CancelToken());
}

const _user = AuthUser(
  id: 'user-1', name: 'Test', email: 't@x.com',
  isSuperuser: false, isBlocked: false, defaultGroupId: null, groupIds: <String>[],
  isOwner: false, oidcIssuer: null, oidcSubject: null, permissions: <String>[], groupRole: '',
);

Future<void> _pumpCompact(WidgetTester tester, {PageHeader? header, String initial = AppRoutes.dashboard}) async {
  tester.view.physicalSize = const Size(390, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final pageHeaderController = PageHeaderController();
  if (header != null) pageHeaderController.set(header);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        pageHeaderProvider.overrideWith((ref) => pageHeaderController),
        authControllerProvider.overrideWith((ref) => _Authed(read: ref.read, tokenStore: _FakeTokenStore())),
        dashboardControllerProvider.overrideWith((ref) => _Dashboard()),
        itemsControllerProvider.overrideWith((ref) => _Items()),
        paymentRepositoryProvider.overrideWith((ref) => _FakePaymentRepository()),
        settingsRepositoryProvider.overrideWith((ref) => _FakeSettingsRepository()),
        serverConfigControllerProvider.overrideWith((ref) => _TestServerConfigController('http://localhost:7745')),
        appRouterInitialLocationProvider.overrideWith((ref) => initial),
      ],
      child: const HoomiApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('AppBar renders CollectionSwitcherTitle when header is null', (tester) async {
    await _pumpCompact(tester);
    expect(find.byType(IconButton), findsWidgets); // drawer + search + bell present
    expect(find.text('Bedroom'), findsNothing);
  });

  testWidgets('AppBar renders custom title + supplied actions when header is set', (tester) async {
    await _pumpCompact(
      tester,
      header: const PageHeader(
        title: 'Bedroom',
        actions: [Icon(Icons.edit_outlined)],
      ),
    );
    expect(find.text('Bedroom'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
  });

  testWidgets('Header leading is honored when set', (tester) async {
    await _pumpCompact(
      tester,
      header: const PageHeader(title: 'Bedroom', leading: BackButton()),
    );
    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byTooltip('Open navigation menu'), findsNothing);
  });
}
