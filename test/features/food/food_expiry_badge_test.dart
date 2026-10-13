import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_expiry_alert_row.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

FoodItemOut _item(DateTime? expiry) => FoodItemOut(
  id: 'item-1',
  name: 'Milk',
  description: '',
  unit: PantryUnit.liter,
  expiryDate: expiry,
  lowStockThreshold: 0,
  barcode: '',
  notes: '',
  icon: '',
  imageURL: '',
);

Future<void> _pump(WidgetTester tester, DateTime? expiry) {
  return tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: FoodExpiryAlertRow(item: _item(expiry), onTap: () {}),
        ),
      ),
    ),
  );
}

void main() {
  // Expiry dates arrive date-only (`2026-10-15`, local midnight), built here
  // from today's local date fields so the badge counts calendar days.
  final now = DateTime.now();
  DateTime localDay(int offset) =>
      DateTime(now.year, now.month, now.day + offset);

  testWidgets('FoodExpiryAlertRow badge counts calendar days', (tester) async {
    await _pump(tester, localDay(0));
    expect(find.text('Expires today'), findsOneWidget);

    await _pump(tester, localDay(1));
    expect(find.text('Expires tomorrow'), findsOneWidget);

    await _pump(tester, localDay(7));
    expect(find.text('Expires in 7 days'), findsOneWidget);

    await _pump(tester, localDay(-1));
    expect(find.text('Expired'), findsOneWidget);

    await _pump(tester, null);
    expect(find.text('Expires in 7 days'), findsNothing);
  });

  testWidgets('a UTC-midnight expiry reads as its own calendar date', (
    tester,
  ) async {
    final tomorrow = localDay(1);
    await _pump(
      tester,
      DateTime.utc(tomorrow.year, tomorrow.month, tomorrow.day),
    );
    expect(find.text('Expires tomorrow'), findsOneWidget);
  });
}
