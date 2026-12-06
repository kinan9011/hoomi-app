import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';

import 'glass_test_app.dart';

Widget _scaled(double scale, Widget child) => MediaQuery(
  data: MediaQueryData(textScaler: TextScaler.linear(scale)),
  child: child,
);

void main() {
  setUp(disableGoogleFontsInTests);

  group('BigTitle', () {
    testWidgets('a word that cannot fit scales down instead of wrapping', (
      tester,
    ) async {
      await pumpGlass(
        tester,
        Builder(
          builder: (context) =>
              _scaled(2, const BigTitle(title: 'Speisekammerverwaltung')),
        ),
        size: const Size(320, 800),
      );
      expect(tester.takeException(), isNull);
      final title = find.text('Speisekammerverwaltung');
      expect(
        find.ancestor(of: title, matching: find.byType(FittedBox)),
        findsOneWidget,
      );
      // One line, inside the available width.
      final box = find.ancestor(of: title, matching: find.byType(FittedBox));
      expect(tester.getSize(box).width, lessThanOrEqualTo(320));
      expect(tester.getSize(box).height, lessThan(80));
    });

    testWidgets('a title whose words fit keeps normal wrapping', (
      tester,
    ) async {
      await pumpGlass(
        tester,
        const BigTitle(title: 'Food Items', subtitle: '3 foods'),
        size: const Size(390, 800),
      );
      final title = find.text('Food Items');
      expect(
        find.ancestor(of: title, matching: find.byType(FittedBox)),
        findsNothing,
      );
    });
  });

  group('showGlassSheet header', () {
    Widget opener(String title) => Builder(
      builder: (context) => TextButton(
        onPressed: () => showGlassSheet<void>(
          context,
          title: title,
          builder: (context) => const Text('body'),
        ),
        child: const Text('open'),
      ),
    );

    testWidgets('a long single-word title scales down on a phone', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpGlass(
        tester,
        opener('Tabellenspaltenauswahl'),
        size: const Size(320, 800),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final title = find.text('Tabellenspaltenauswahl');
      expect(
        find.ancestor(of: title, matching: find.byType(FittedBox)),
        findsOneWidget,
      );
      final box = find.ancestor(of: title, matching: find.byType(FittedBox));
      expect(tester.getSize(box).height, lessThan(80));
    });

    testWidgets('a short title is unchanged', (tester) async {
      await pumpGlass(tester, opener('Filter'), size: const Size(390, 800));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(
        find.ancestor(
          of: find.text('Filter'),
          matching: find.byType(FittedBox),
        ),
        findsNothing,
      );
    });
  });
}
