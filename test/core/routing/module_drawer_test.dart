import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());

  @override
  void initIAP(dynamic notifier) {}

  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({CancelToken? cancelToken}) async {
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
  Widget buildHarness(
    _DrawerTestController controller, {
    String? selectedRoute,
    void Function(String)? onNavigate,
  }) {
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
        home: Scaffold(
          body: ModuleDrawer(
            selectedRoute: selectedRoute,
            onNavigate: onNavigate,
          ),
        ),
      ),
    );
  }

  Future<void> useTallSurface(WidgetTester tester) async {
    // Tall surface so all drawer entries fit on a single screen — avoids
    // virtualization hiding off-screen items.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('module drawer renders modules in a single merged tree', (
    tester,
  ) async {
    await useTallSurface(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(buildHarness(controller, selectedRoute: '/pantry'));
    await tester.pumpAndSettle();

    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Pantry'), findsOneWidget);
    expect(find.text('Shopping'), findsOneWidget);
    expect(find.text('Recipes'), findsOneWidget);
    expect(find.text('3D Printing'), findsOneWidget);
    expect(find.text('Subscriptions'), findsOneWidget);
    expect(find.text('Expenses'), findsOneWidget);
    expect(find.text('Chores'), findsOneWidget);
    expect(find.text('Equipment'), findsOneWidget);
    expect(find.text('Backups'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Collections'), findsOneWidget);
  });

  testWidgets('expandable parent shows children when expanded; child tap navigates', (
    tester,
  ) async {
    await useTallSurface(tester);
    String? navigated;
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(buildHarness(
      controller,
      onNavigate: (route) => navigated = route,
    ));
    await tester.pumpAndSettle();

    // Children are hidden by default for a non-selected root.
    expect(find.text('Printers'), findsNothing);
    // "Spools / Bottles" appears nowhere else in the tree.
    expect(find.text('Spools / Bottles'), findsNothing);

    // Tapping the parent expands its children.
    await tester.tap(find.text('3D Printing'));
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Spools / Bottles'), findsOneWidget);
    expect(find.text('Printers'), findsOneWidget);
    // "Locations" also exists as a top-level module, so expect ≥1.
    expect(find.text('Locations'), findsWidgets);
    expect(find.text('Materials'), findsOneWidget);
    expect(find.text('Manufacturers'), findsOneWidget);
    expect(find.text('Settings'), findsWidgets);

    // Tapping a child invokes onNavigate with the child route.
    await tester.tap(find.text('Printers').last);
    await tester.pumpAndSettle();
    expect(navigated, '/3d-printing/printers');
  });

  testWidgets('auto-expands parent when selectedRoute is a child', (tester) async {
    await useTallSurface(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(buildHarness(
      controller,
      selectedRoute: '/expenses/statistics',
    ));
    await tester.pumpAndSettle();

    // Expenses children visible without manual expansion.
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Transactions'), findsOneWidget);
    expect(find.text('Accounts'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Statistics'), findsWidgets);
    expect(find.text('Map'), findsOneWidget);
  });

  testWidgets('footer renders settings before sign out and sign out logs out', (
    tester,
  ) async {
    await useTallSurface(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _DrawerTestController(
      read: container.read,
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
