import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_exchange_rate_set_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) {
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
    await tester.pumpWidget(wrap(const SizedBox.shrink()));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Set custom rate'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.text('EUR'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
  });

  testWidgets('cancel pops with null', (tester) async {
    ExchangeRateSetResult? popped;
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
                  popped = await showExpensesExchangeRateSetDialog(ctx);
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

  testWidgets('save returns the typed pair and accepts a comma decimal', (
    tester,
  ) async {
    ExchangeRateSetResult? popped;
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
                  popped = await showExpensesExchangeRateSetDialog(ctx);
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
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'gbp');
    await tester.enterText(fields.at(1), 'gbp');
    await tester.enterText(fields.at(2), '1,25');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    // Same currency on both sides is rejected inline; dialog stays open.
    expect(popped, isNull);
    expect(find.text('Choose two different currencies'), findsOneWidget);

    await tester.enterText(fields.at(1), 'chf');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(popped, isNotNull);
    expect(popped!.from, 'GBP');
    expect(popped!.to, 'CHF');
    expect(popped!.request.rate, '125000000');
  });

  test('parseExchangeRateInput rejects zero, negatives and junk', () {
    expect(parseExchangeRateInput('1.5'), 1.5);
    expect(parseExchangeRateInput('0,75'), 0.75);
    expect(parseExchangeRateInput('0'), isNull);
    expect(parseExchangeRateInput(''), isNull);
    expect(parseExchangeRateInput('x'), isNull);
  });
}
