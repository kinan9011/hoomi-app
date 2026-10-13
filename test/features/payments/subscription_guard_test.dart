import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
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
}
