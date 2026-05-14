import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _MemoryStorage {
  String? token;

  Future<String?> read({required String key}) async => token;

  Future<void> write({required String key, required String value}) async {
    token = value;
  }

  Future<void> delete({required String key}) async {
    token = null;
  }
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(_MemoryStorage());
}

class _FakeRepository extends AuthRepository {
  _FakeRepository() : super(Dio());
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());

  @override
  void initIAP(dynamic notifier) {}

  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus() async {
    return const SubscriptionStatus(
      tier: SubscriptionTier.premium,
      isActive: true,
    );
  }

  @override
  void dispose() {}
}

class _DrawerTestController extends AuthController {
  _DrawerTestController({
    required super.read,
    required super.repository,
    required super.tokenStore,
  }) {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  bool logoutCalled = false;

  @override
  Future<void> checkSession() async {}

  @override
  Future<void> logout() async {
    logoutCalled = true;
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

void main() {
  Widget buildHarness(_DrawerTestController controller) {
    return ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => controller),
        paymentRepositoryProvider.overrideWith(
          (ref) => _FakePaymentRepository(),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: ModuleDrawer(selectedRoute: '/pantry')),
      ),
    );
  }

  testWidgets('module drawer renders pinned and all modules', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
      repository: _FakeRepository(),
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(buildHarness(controller));
    await tester.pumpAndSettle();

    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Pantry'), findsOneWidget);
    expect(find.text('Shopping'), findsOneWidget);
    expect(find.text('Recipes'), findsOneWidget);
    expect(find.text('3D Printing'), findsOneWidget);
    expect(find.text('Subscriptions'), findsOneWidget);
    expect(find.text('Chores'), findsOneWidget);
    expect(find.text('Equipment'), findsOneWidget);
    expect(find.text('Backups'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Collections'), findsOneWidget);
  });

  testWidgets('footer renders settings before sign out and sign out logs out', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
      repository: _FakeRepository(),
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(buildHarness(controller));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Settings'), 200);
    await tester.pumpAndSettle();

    final settingsTopLeft = tester.getTopLeft(find.text('Settings'));
    final signOutTopLeft = tester.getTopLeft(find.text('Sign Out'));
    expect(settingsTopLeft.dy, lessThan(signOutTopLeft.dy));

    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    expect(controller.logoutCalled, isTrue);
    expect(find.text('Upgrade'), findsNothing);
    expect(find.text('Subscription required'), findsNothing);
    expect(find.text('badge'), findsNothing);
  });
}
