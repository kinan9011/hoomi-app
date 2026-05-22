import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_weight_gauge.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Minimal HoomiColors extension for widget tests
final _testColors = HoomiColors.light;

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: ThemeData.light().copyWith(
      extensions: [_testColors],
    ),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  group('PrintingWeightGauge — _gaugeColor thresholds', () {
    testWidgets('>50% → success color bar', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 600, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.success));
    });

    testWidgets('exactly 50% (ratio == 0.50) → warning color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 500, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.warning));
    });

    testWidgets('exactly 10% (ratio == 0.10) → warning color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 100, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.warning));
    });

    testWidgets('<10% → danger color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 90, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.danger));
    });

    testWidgets('0g initial (divide-by-zero guard) → no crash, success color',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 0, initial: 0),
      ));
      await tester.pumpAndSettle();

      // Should render without crashing
      expect(find.byType(LinearProgressIndicator), findsOneWidget);

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      // initial <= 0 → success (per RESEARCH.md guard)
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.success));

      // ratio should be 0.0 (no progress shown)
      expect(indicator.value, equals(0.0));
    });

    testWidgets('negative remaining → danger color (clamped to 0.0)',
        (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: -50, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.danger));
      // clamped to 0
      expect(indicator.value, equals(0.0));
    });

    testWidgets('51% → success color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 510, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.success));
    });

    testWidgets('25% → warning color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 250, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.warning));
    });

    testWidgets('5% → danger color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 50, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      final valueColor =
          (indicator.valueColor as AlwaysStoppedAnimation<Color?>).value;
      expect(valueColor, equals(_testColors.danger));
    });
  });

  group('PrintingWeightGauge — layout', () {
    testWidgets('renders LinearProgressIndicator', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 700, initial: 1000),
      ));
      await tester.pumpAndSettle();
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('progress value is clamped 0..1', (tester) async {
      await tester.pumpWidget(_wrap(
        const PrintingWeightGauge(remaining: 1500, initial: 1000),
      ));
      await tester.pumpAndSettle();

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(indicator.value, lessThanOrEqualTo(1.0));
      expect(indicator.value, greaterThanOrEqualTo(0.0));
    });
  });
}
