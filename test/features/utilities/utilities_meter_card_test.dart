import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_meter_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

MeterOut _meter({
  String name = 'Kitchen Power',
  MeterType type = MeterType.electricity,
}) {
  return MeterOut(
    id: 'meter-1',
    groupId: 'g1',
    name: name,
    type: type,
    unit: 'kWh',
  );
}

MeterStatsOut _stats({
  double consumed = 125.4,
  double balance = 12.34,
  double cost = 25.50,
}) {
  return MeterStatsOut(
    meterId: 'meter-1',
    periodStart: DateTime.parse('2026-01-01T00:00:00Z'),
    periodEnd: DateTime.parse('2026-02-01T00:00:00Z'),
    consumed: consumed,
    costToDate: CostResult(total: cost),
    balance: balance,
  );
}

Widget _host(Widget child) {
  return ProviderScope(
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets(
    'shows consumption + balance badge + cost-to-date when stats provided',
    (tester) async {
      await tester.pumpWidget(
        _host(
          UtilitiesMeterCard(meter: _meter(), stats: _stats(), onTap: () {}),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('125'), findsOneWidget);
      expect(find.text('On track'), findsOneWidget);
      expect(find.textContaining('+12.34'), findsOneWidget);
      expect(find.textContaining('25.50'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    },
  );

  testWidgets('shows shortfall badge when balance is negative', (tester) async {
    await tester.pumpWidget(
      _host(
        UtilitiesMeterCard(
          meter: _meter(),
          stats: _stats(balance: -3.5),
          onTap: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Shortfall'), findsOneWidget);
    expect(find.textContaining('\u22123.50'), findsOneWidget);
  });

  testWidgets('shows unknown status when stats missing', (tester) async {
    await tester.pumpWidget(
      _host(UtilitiesMeterCard(meter: _meter(), onTap: () {})),
    );
    await tester.pumpAndSettle();

    expect(find.text('—'), findsWidgets);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('D9: money is shown in the stats currency', (tester) async {
    await tester.pumpWidget(
      _host(
        UtilitiesMeterCard(
          meter: _meter(),
          stats: _stats().copyWith(currency: 'gbp'),
          onTap: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('+£12.34'), findsOneWidget);
    expect(find.textContaining('£25.50'), findsOneWidget);
  });
}
