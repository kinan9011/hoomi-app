import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/low_balance_alert_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'dashboard_widget_test_utils.dart';

void main() {
  Widget wrap({required Widget child, required ProviderContainer container}) {
    return UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('renders nothing when no alerts', (tester) async {
    final container = ProviderContainer(
      overrides: [
        lowBalanceAlertsProvider.overrideWithValue(
          const AsyncValue.data(<LowBalanceAlert>[]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(container: container, child: const LowBalanceAlertWidget()),
    );
    await tester.pump();
    expect(find.text('Low balance'), findsNothing);
  });

  testWidgets('renders alerts when present', (tester) async {
    final container = ProviderContainer(
      overrides: [
        lowBalanceAlertsProvider.overrideWithValue(
          AsyncValue.data([
            LowBalanceAlert(
              accountLabel: 'Checking',
              balanceLabel: r'$5.00',
              onTap: () {},
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(container: container, child: const LowBalanceAlertWidget()),
    );
    await tester.pump();
    expect(find.text('Low balance'), findsOneWidget);
    expect(find.text('Checking'), findsOneWidget);
    expect(find.text(r'$5.00'), findsOneWidget);
  });

  testWidgets('raw balance is localized; rows are 48dp tap targets', (
    tester,
  ) async {
    var taps = 0;
    await pumpDashboardWidget(
      tester,
      const LowBalanceAlertWidget(),
      locale: const Locale('de'),
      overrides: [
        lowBalanceAlertsProvider.overrideWithValue(
          AsyncValue.data([
            LowBalanceAlert(
              accountLabel: 'Girokonto',
              balanceLabel: 'ignored',
              balance: -1500.25,
              currency: 'EUR',
              onTap: () => taps++,
            ),
          ]),
        ),
      ],
    );
    expect(find.textContaining('1.500,25'), findsOneWidget);
    final row = find.ancestor(
      of: find.text('Girokonto'),
      matching: find.byType(InkWell),
    );
    expect(tester.getSize(row).height, greaterThanOrEqualTo(48));
    await tester.tap(row);
    expect(taps, 1);
  });

  for (final (locale, scale) in [
    (const Locale('en'), 2.0),
    (const Locale('ar'), 2.0),
  ]) {
    testWidgets('no overflow at 320px, $locale, x$scale', (tester) async {
      await pumpDashboardWidget(
        tester,
        const LowBalanceAlertWidget(),
        width: 320,
        locale: locale,
        textScale: scale,
        overrides: [
          lowBalanceAlertsProvider.overrideWithValue(
            AsyncValue.data([
              LowBalanceAlert(
                accountLabel: 'Joint savings account for the holidays',
                balanceLabel: '',
                balance: -123456789.12,
                currency: 'USD',
                onTap: () {},
              ),
            ]),
          ),
        ],
      );
      expectNoCollapsedText(tester);
    });
  }
}
