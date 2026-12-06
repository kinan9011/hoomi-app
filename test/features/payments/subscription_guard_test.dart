import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/payments/ui/widgets/subscription_guard.dart';

import '../../helpers/screen_matrix.dart';
import 'payments_fakes.dart';

void main() {
  late FixedStatusNotifier status;
  late int taps;

  Future<void> pump(
    WidgetTester tester,
    AsyncValue<SubscriptionStatus> value, {
    bool useOverlay = false,
    MatrixLocale locale = kMatrixLocaleEn,
  }) {
    status = FixedStatusNotifier(value);
    taps = 0;
    return pumpScreenAt(
      tester,
      settle: value is! AsyncLoading,
      locale: locale,
      screenBuilder: () => Scaffold(
        body: SubscriptionGuard(
          requiredTier: SubscriptionTier.premium,
          featureName: 'Reports',
          useOverlay: useOverlay,
          child: ElevatedButton(
            onPressed: () => taps++,
            child: const Text('Secret'),
          ),
        ),
      ),
      overrides: [
        subscriptionStatusNotifierProvider.overrideWith((ref) => status),
      ],
    );
  }

  testWidgets('renders child when the tier is sufficient', (tester) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.premium)));
    expect(find.text('Secret'), findsOneWidget);
  });

  testWidgets('free tier gate follows Env.paymentsEnabled', (tester) async {
    await pump(tester, AsyncData(statusOf(SubscriptionTier.free)));
    if (Env.paymentsEnabled) {
      expect(find.text('Upgrade your plan to unlock this feature.'), findsOne);
      expect(find.text('Secret'), findsNothing);
    } else {
      expect(find.text('Secret'), findsOneWidget);
    }
  });

  testWidgets('error fails closed with a localized message and Retry', (
    tester,
  ) async {
    await pump(tester, AsyncError(Exception('x'), StackTrace.empty));
    expect(find.text('Secret'), findsNothing);
    expect(
      find.text("Couldn't verify your access to Reports."),
      findsOneWidget,
    );
    await tester.tap(find.text('Retry'));
    expect(status.refreshes, 1);
  });

  testWidgets('error message is translated (Arabic, RTL, 2x text)', (
    tester,
  ) async {
    await pump(
      tester,
      AsyncError(Exception('x'), StackTrace.empty),
      locale: kMatrixLocaleArScaled,
    );
    expect(find.text('تعذر التحقق من وصولك إلى Reports.'), findsOneWidget);
  });

  testWidgets('overlay error/loading keeps the child untappable', (
    tester,
  ) async {
    await pump(
      tester,
      AsyncError(Exception('x'), StackTrace.empty),
      useOverlay: true,
    );
    await tester.tap(find.text('Secret'), warnIfMissed: false);
    expect(taps, 0);

    await pump(tester, const AsyncLoading(), useOverlay: true);
    await tester.tap(find.text('Secret'), warnIfMissed: false);
    expect(taps, 0);
  });

  // --- Wave 11 / S9: the lock UI. Payments are const-off, so SubscriptionGuard
  // never reaches it in tests; the two lock widgets are public for this. -----

  Future<GoRouter> pumpLock(
    WidgetTester tester,
    Widget Function() builder, {
    MatrixLocale locale = kMatrixLocaleEn,
    double width = 390,
    double height = 844,
  }) => pumpScreenAt(
    tester,
    screenBuilder: () => Scaffold(body: builder()),
    overrides: const [],
    locale: locale,
    width: width,
    height: height,
  );

  testWidgets('upgrade prompt: GlassCard with title, body and Upgrade CTA', (
    tester,
  ) async {
    final router = await pumpLock(
      tester,
      () => const SubscriptionUpgradePrompt(
        requiredTier: SubscriptionTier.premium,
        featureName: 'Reports',
      ),
    );
    expect(find.byType(GlassCard), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
    expect(find.text('Upgrade your plan to unlock this feature.'), findsOne);
    final cta = tester.widget<HButton>(find.widgetWithText(HButton, 'Upgrade'));
    expect(cta.kind, HButtonKind.primary);
    expect(
      find.bySemanticsLabel('Upgrade to Premium to access Reports'),
      findsOneWidget,
    );

    await tester.tap(find.text('Upgrade'));
    await tester.pumpAndSettle();
    expect(
      router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/billing',
    );
  });

  testWidgets('upgrade prompt without a feature name has no title row', (
    tester,
  ) async {
    await pumpLock(
      tester,
      () => const SubscriptionUpgradePrompt(
        requiredTier: SubscriptionTier.premium,
      ),
    );
    expect(find.text('Upgrade'), findsOneWidget);
    expect(find.text('Reports'), findsNothing);
  });

  testWidgets(
    'locked overlay blurs the child, shows a lock and opens billing',
    (tester) async {
      var taps = 0;
      final router = await pumpLock(
        tester,
        () => SubscriptionLockOverlay(
          locked: true,
          onTap: () => taps++,
          child: ElevatedButton(
            onPressed: () => taps += 100,
            child: const Text('Secret'),
          ),
        ),
      );
      expect(find.byIcon(Icons.lock), findsOneWidget);
      expect(find.byType(BackdropFilter), findsWidgets);
      expect(find.bySemanticsLabel('Feature locked'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.lock));
      expect(taps, 1);
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/root',
      );
    },
  );

  testWidgets('upgrade prompt: 320 px, 2x text, Arabic and German', (
    tester,
  ) async {
    for (final locale in const [
      kMatrixLocaleArScaled,
      MatrixLocale(Locale('de'), 2.0),
    ]) {
      await pumpLock(
        tester,
        () => const SubscriptionUpgradePrompt(
          requiredTier: SubscriptionTier.premium,
          featureName: 'Reports',
        ),
        locale: locale,
        width: 320,
        height: 640,
      );
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
