import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/payments/ui/screens/paywall_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../helpers/screen_matrix.dart';
import 'payments_fakes.dart';

void main() {
  late FakePaymentRepository repo;
  late FixedStatusNotifier status;

  List<Override> overrides(AsyncValue<SubscriptionStatus> value) {
    repo = FakePaymentRepository();
    status = FixedStatusNotifier(value);
    return [
      paymentRepositoryProvider.overrideWithValue(repo),
      subscriptionStatusNotifierProvider.overrideWith((ref) => status),
    ];
  }

  Future<void> pump(
    WidgetTester tester,
    AsyncValue<SubscriptionStatus> value, {
    bool settle = true,
  }) => pumpScreenAt(
    tester,
    screenBuilder: () => const PaywallScreen(),
    overrides: overrides(value),
    settle: settle,
  );

  testWidgets('free user: three plans, Free is current with no dead CTA', (
    tester,
  ) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

    expect(find.text('Free'), findsOneWidget);
    expect(find.text('Premium'), findsOneWidget);
    expect(find.text('Self-Host'), findsOneWidget);
    expect(find.text('Current Plan'), findsOneWidget);
    expect(find.text('Get Premium'), findsOneWidget);
    expect(find.text('Get Self-Host'), findsOneWidget);
    expect(find.text('Get Started'), findsNothing);
  });

  testWidgets('premium user: Premium is current, Free has no button', (
    tester,
  ) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.premium)));

    expect(find.text('Current Plan'), findsOneWidget);
    expect(find.text('Get Premium'), findsNothing);
    expect(find.text('Get Self-Host'), findsOneWidget);
  });

  testWidgets('loading state keeps an AppBar (Back reachable)', (tester) async {
    await pump(tester, const AsyncLoading(), settle: false);
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Loading plans...'), findsOneWidget);
  });

  testWidgets('error state keeps an AppBar and retries', (tester) async {
    await pump(tester, AsyncError(Exception('x'), StackTrace.empty));
    expect(find.byType(AppBar), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(status.refreshes, 1);
  });

  testWidgets('restore refreshes the plan and confirms', (tester) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

    await tester.scrollUntilVisible(find.text('Restore Purchases'), 200);
    await tester.tap(find.text('Restore Purchases'));
    await tester.pumpAndSettle();

    expect(repo.restores, 1);
    expect(status.refreshes, 1);
    expect(find.text('Purchases restored.'), findsOneWidget);
  });

  testWidgets(
    'store purchase shows Activating until the store answers (cancel clears)',
    (tester) async {
      await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

      await tester.scrollUntilVisible(find.text('Get Premium'), 200);
      await tester.tap(find.text('Get Premium'));
      await tester.pump();
      await tester.pump();

      expect(repo.started, [kPremiumProductId]);
      expect(find.text('Activating your subscription…'), findsOneWidget);

      repo.emit(purchaseOf(kPremiumProductId, PurchaseStatus.canceled));
      await tester.pump();
      expect(find.text('Activating your subscription…'), findsNothing);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );

  testWidgets(
    'store purchase error clears Activating and shows the error',
    (tester) async {
      await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));
      repo.reply = PurchaseStatus.error;

      await tester.scrollUntilVisible(find.text('Get Premium'), 200);
      await tester.tap(find.text('Get Premium'));
      await tester.pumpAndSettle();

      expect(find.text('Activating your subscription…'), findsNothing);
      expect(
        find.text('The purchase could not be started. Try again in a moment.'),
        findsOneWidget,
      );
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );

  testWidgets(
    'desktop checkout says it opened in the browser instead of spinning',
    (tester) async {
      await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

      await tester.scrollUntilVisible(find.text('Get Premium'), 200);
      await tester.tap(find.text('Get Premium'));
      await tester.pumpAndSettle();

      expect(find.text('Activating your subscription…'), findsNothing);
      expect(find.textContaining('Checkout opened'), findsOneWidget);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );

  testWidgets('no overflow across widths, EN/AR@2x/DE', (tester) async {
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: overrides(AsyncData(statusOf(SubscriptionTier.free))),
      locales: const [...kMatrixLocales, MatrixLocale(Locale('de'), 1.3)],
    );
  });

  testWidgets('narrow card keeps the tier name on one line (no letter '
      'stacking)', (tester) async {
    // Three columns at the expanded breakpoint are the narrowest cards.
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: overrides(AsyncData(statusOf(SubscriptionTier.free))),
      width: 840,
      locale: const MatrixLocale(Locale('de'), 1.0),
    );
    final premium = tester.getSize(find.text('Premium'));
    final recommended = tester.getSize(find.text('Empfohlen'));
    expect(premium.width, greaterThan(premium.height));
    expect(recommended.width, greaterThan(recommended.height));
  });

  testWidgets('renders in dark theme', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides(AsyncData(statusOf(SubscriptionTier.free))),
        child: MaterialApp(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.dark,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const PaywallScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Choose Your Plan'), findsOneWidget);
  });
}
