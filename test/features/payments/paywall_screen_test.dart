import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/payments/ui/screens/paywall_screen.dart';
import 'package:hoomi_app/features/payments/ui/widgets/tier_card.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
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

  Future<GoRouter> pump(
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

  testWidgets('loading state keeps the glass bar (Back reachable)', (
    tester,
  ) async {
    await pump(tester, const AsyncLoading(), settle: false);
    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);
    expect(find.text('Loading plans...'), findsOneWidget);
  });

  testWidgets('error state keeps the glass bar and retries', (tester) async {
    await pump(tester, AsyncError(Exception('x'), StackTrace.empty));
    expect(find.byType(GlassTopBar), findsOneWidget);
    // A purchase flow: no shell search / bell / Add.
    expect(find.byType(ShellSearchButton), findsNothing);
    await tester.tap(find.text('Retry'));
    expect(status.refreshes, 1);
  });

  testWidgets('restore refreshes the plan and confirms', (tester) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

    await tester.scrollUntilVisible(find.text('Restore Purchases'), 200);
    await tester.ensureVisible(find.text('Restore Purchases'));
    await tester.pumpAndSettle();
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
      await tester.ensureVisible(find.text('Get Premium'));
      await tester.pumpAndSettle();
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
      await tester.ensureVisible(find.text('Get Premium'));
      await tester.pumpAndSettle();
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
      await tester.ensureVisible(find.text('Get Premium'));
      await tester.pumpAndSettle();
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

  // --- Wave 11 / S9 keep-list (DESIGN_HANDOFF 593-674) + glass restyle ------

  testWidgets('plans render as GlassCards; Premium has the primary CTA', (
    tester,
  ) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));

    for (final tier in ['Free', 'Premium', 'Self-Host']) {
      expect(
        find.descendant(of: find.byType(TierCard), matching: find.text(tier)),
        findsOneWidget,
      );
    }
    expect(
      find.descendant(
        of: find.byType(TierCard),
        matching: find.byType(GlassCard),
      ),
      findsNWidgets(3),
    );
    final premiumCta = tester.widget<HButton>(
      find.widgetWithText(HButton, 'Get Premium'),
    );
    expect(premiumCta.kind, HButtonKind.primary);
    expect(premiumCta.onPressed, isNotNull);
    // The current plan's CTA is shown but disabled.
    final current = tester.widget<HButton>(
      find.widgetWithText(HButton, 'Current Plan'),
    );
    expect(current.onPressed, isNull);
  });

  testWidgets('copy: heading, subheading, prices, Recommended chip, features', (
    tester,
  ) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));
    expect(find.text('Choose Your Plan'), findsOneWidget);
    expect(find.textContaining('Pick the subscription'), findsOneWidget);
    expect(find.text('Free forever'), findsOneWidget);
    expect(find.text('\$4.99 / month'), findsOneWidget);
    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('Custom server connection'), findsNWidgets(2));
    expect(find.text('Purchase restoration'), findsOneWidget);
  });

  testWidgets('Get Self-Host pushes the self-host wizard', (tester) async {
    final router = await pump(
      tester,
      AsyncData(statusOf(SubscriptionTier.free)),
    );
    await tester.scrollUntilVisible(find.text('Get Self-Host'), 200);
    await tester.ensureVisible(find.text('Get Self-Host'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Self-Host'));
    await tester.pumpAndSettle();
    expect(
      router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/billing/self-host-purchase',
    );
  });

  testWidgets('self-host user: Get Self-Host and Get Premium are gone', (
    tester,
  ) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.selfHost)));
    expect(find.text('Get Self-Host'), findsNothing);
    expect(find.text('Get Premium'), findsNothing);
    expect(find.text('Current Plan'), findsOneWidget);
  });

  testWidgets('restore failure says Hoomi could not restore', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: [
        paymentRepositoryProvider.overrideWithValue(_FailingRestoreRepo()),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) =>
              FixedStatusNotifier(AsyncData(statusOf(SubscriptionTier.free))),
        ),
      ],
    );
    await tester.scrollUntilVisible(find.text('Restore Purchases'), 200);
    await tester.ensureVisible(find.text('Restore Purchases'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Restore Purchases'));
    await tester.pumpAndSettle();
    expect(
      find.text('Hoomi could not restore purchases right now.'),
      findsOneWidget,
    );
  });

  testWidgets('store price replaces the ARB price; disclosure shows it', (
    tester,
  ) async {
    final ov = overrides(AsyncData(statusOf(SubscriptionTier.free)));
    repo.premiumProduct = premiumProductOf('4,49 €');
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: ov,
      height: 2400, // the whole page is built, not just the first screenful
    );

    expect(find.text('4,49 € / month'), findsOneWidget);
    expect(find.text('\$4.99 / month'), findsNothing);
    final disclosure = tester.widget<Text>(
      find.byKey(const Key('paywall.disclosure')),
    );
    final text = disclosure.data!;
    expect(text, contains('4,49 € / month'));
    expect(text, contains('auto-renewing'));
    expect(text, contains('24 hours'));
    expect(text, contains('account settings'));
    // One-time Self-Host plan carries no renewal text.
    expect(text, isNot(contains('Self-Host')));
    // Terms + Privacy links sit under the plans.
    expect(find.byKey(const Key('login.termsLink')), findsOneWidget);
    expect(find.byKey(const Key('login.privacyLink')), findsOneWidget);
  });

  testWidgets('no store product: falls back to the ARB price', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: overrides(AsyncData(statusOf(SubscriptionTier.free))),
      height: 2400,
    );
    expect(find.text('\$4.99 / month'), findsWidgets);
    expect(find.byKey(const Key('paywall.disclosure')), findsOneWidget);
  });

  testWidgets('purchase and tap targets meet the 44 px guideline', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));
    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    handle.dispose();
  });

  testWidgets('320 px, 2x text, German: no overflow', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PaywallScreen(),
      overrides: overrides(AsyncData(statusOf(SubscriptionTier.free))),
      width: 320,
      height: 640,
      locale: const MatrixLocale(Locale('de'), 2.0),
    );
    expect(tester.takeException(), isNull);
  });
}

class _FailingRestoreRepo extends FakePaymentRepository {
  @override
  Future<void> restorePurchases() async => throw Exception('store down');
}
