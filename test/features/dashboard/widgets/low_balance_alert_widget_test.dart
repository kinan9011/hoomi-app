import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/low_balance_alert_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
}
