// Widget tests for the Wave 5 dedup settings sheet: toggle gating and the
// measurement form's compute-and-submit flow.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_dedup_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_dedup_settings_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDedupRepository extends Mock implements WardrobeDedupRepository {}

void main() {
  late _MockDedupRepository repository;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeDedupLogPrecisionRequest(
        corpusSize: 0,
        thresholdDhash: 0,
        precision: 0,
        recall: 0,
        truePositive: 0,
        falsePositive: 0,
        trueNegative: 0,
        falseNegative: 0,
        corpusSource: 'manual',
      ),
    );
  });

  setUp(() {
    repository = _MockDedupRepository();
  });

  Future<void> pumpSheet(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeDedupRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: WardrobeDedupSettingsSheet()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the enable switch is disabled when not qualified', (
    tester,
  ) async {
    when(
      () => repository.fetchFlagStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeDedupFlagStatus(
        enabled: false,
        qualifiesToEnable: false,
      ),
    );

    await pumpSheet(tester);

    final tile = tester.widget<SwitchListTile>(find.byType(SwitchListTile));
    expect(tile.onChanged, isNull);
    expect(
      find.text('Record a qualifying precision measurement first.'),
      findsOneWidget,
    );
  });

  testWidgets('the enable switch is usable once qualified', (tester) async {
    when(
      () => repository.fetchFlagStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeDedupFlagStatus(
        enabled: false,
        qualifiesToEnable: true,
      ),
    );

    await pumpSheet(tester);

    final tile = tester.widget<SwitchListTile>(find.byType(SwitchListTile));
    expect(tile.onChanged, isNotNull);
  });

  testWidgets(
    'recording a measurement computes precision/recall and submits them',
    (tester) async {
      when(
        () =>
            repository.fetchFlagStatus(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const WardrobeDedupFlagStatus(
          enabled: false,
          qualifiesToEnable: false,
        ),
      );
      when(
        () => repository.logPrecision(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => true);

      await pumpSheet(tester);
      await tester.tap(find.text('Record measurement'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Corpus size'),
        '100',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'True positives'),
        '8',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'False positives'),
        '2',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'False negatives'),
        '4',
      );
      await tester.pumpAndSettle();

      // 8/(8+2) = 80.0%, 8/(8+4) = 66.7%.
      expect(find.text('Precision 80.0% · Recall 66.7%'), findsOneWidget);

      await tester.tap(find.text('Save measurement'));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => repository.logPrecision(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeDedupLogPrecisionRequest;
      expect(sent.corpusSize, 100);
      expect(sent.truePositive, 8);
      expect(sent.falsePositive, 2);
      expect(sent.falseNegative, 4);
      expect(sent.precision, closeTo(0.8, 1e-9));
      expect(sent.recall, closeTo(2 / 3, 1e-9));
      expect(sent.corpusSource, 'manual');
    },
  );
}
