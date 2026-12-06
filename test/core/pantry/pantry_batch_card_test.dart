import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_card.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  // Regression: quantity used num.toString() (`1.5` in de), the date label
  // was unbounded and the action buttons were pinned to 44px — the row
  // overflowed and labels clipped at 320px wide / 2x text.
  testWidgets('narrow width + 2x text: no overflow, localized quantity', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.dark,
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Scaffold(
            body: SingleChildScrollView(
              child: PantryBatchCard(
                batch: SupplyItemBatchOut(
                  id: 'b1',
                  quantity: 1.5,
                  batchNumber: '',
                  lotNumber: '',
                  manufacturer: '',
                  notes: 'Kellerregal',
                  purchaseDate: DateTime(2026, 9, 30),
                ),
                unitName: 'Stück',
                onEdit: () {},
                onDelete: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('1,5 Stück'), findsOneWidget);
  });
}
