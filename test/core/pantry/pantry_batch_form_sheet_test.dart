import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, {Locale locale = const Locale('en')}) {
  return ProviderScope(
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.buildTheme(
        state: AppearanceState(),
        brightness: Brightness.light,
      ),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  group('parsePantryNumber', () {
    // Regression: NumberFormat('de').parse read '1.5' as 15 (grouping).
    test('de accepts both decimal separators', () {
      expect(parsePantryNumber('1,5', 'de'), 1.5);
      expect(parsePantryNumber('1.5', 'de'), 1.5);
      expect(parsePantryNumber('1.234,5', 'de'), 1234.5);
      expect(parsePantryNumber('1.234.567', 'de'), 1234567);
    });

    test('en uses dot decimal and comma grouping', () {
      expect(parsePantryNumber('1,234.5', 'en'), 1234.5);
      expect(parsePantryNumber('2', 'en'), isA<int>());
    });

    test('ar accepts Arabic-Indic digits and separator', () {
      expect(parsePantryNumber('١٫٥', 'ar'), 1.5);
      expect(parsePantryNumber('٣', 'ar'), 3);
      expect(parsePantryNumber('2.5', 'ar'), 2.5);
    });

    test('rejects junk', () {
      expect(parsePantryNumber('', 'en'), isNull);
      expect(parsePantryNumber('abc', 'de'), isNull);
      expect(parsePantryNumber('1,2,3', 'de'), isNull);
      expect(parsePantryNumber('NaN', 'en'), isNull);
    });
  });

  testWidgets('edit in de keeps a pre-filled 1.5 as 1.5, not 15', (
    tester,
  ) async {
    SupplyItemBatchCreate? submitted;
    await tester.pumpWidget(
      _wrap(
        PantryBatchFormSheet(
          mode: PantryBatchFormMode.addBatch,
          initialQuantity: 1.5,
          onBatchSubmit: (_, s) async => submitted = s,
        ),
        locale: const Locale('de'),
      ),
    );
    await tester.ensureVisible(find.byType(FilledButton));
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(submitted?.quantity, 1.5);
  });

  testWidgets('a throwing submit re-enables the buttons and shows an error', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        PantryBatchFormSheet(
          mode: PantryBatchFormMode.addBatch,
          initialQuantity: 2,
          onBatchSubmit: (_, _) async => throw StateError('boom'),
        ),
      ),
    );
    await tester.ensureVisible(find.byType(FilledButton));
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    final save = tester.widget<FilledButton>(find.byType(FilledButton));
    final cancel = tester.widget<OutlinedButton>(find.byType(OutlinedButton));
    expect(save.onPressed, isNotNull);
    expect(cancel.onPressed, isNotNull);
    final l10n = AppLocalizations.of(
      tester.element(find.byType(PantryBatchFormSheet)),
    )!;
    expect(find.text(l10n.commonActionFailed), findsOneWidget);
  });
}
