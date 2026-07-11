import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_exchange_rate_set_dialog.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget _wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Builder(
        builder: (ctx) => Scaffold(
          body: Center(
            child: FilledButton(
              onPressed: () => showExpensesExchangeRateSetDialog(
                ctx,
                initialFrom: 'EUR',
                initialTo: 'USD',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('opens and shows from/to/rate fields', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox.shrink()));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Set custom rate'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.text('EUR'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
  });

  testWidgets('cancel pops with null', (tester) async {
    SetExchangeRateRequest? popped;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => Scaffold(
            body: Center(
              child: FilledButton(
                onPressed: () async {
                  popped =
                      await showExpensesExchangeRateSetDialog(ctx);
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(popped, isNull);
  });
}
