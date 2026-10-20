import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'glass_test_app.dart';

Future<int> _pumpFab(
  WidgetTester tester, {
  required String label,
  required Size size,
  double textScale = 1,
  Locale? locale,
}) async {
  var taps = 0;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: glassTheme(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(
        floatingActionButton: HFab(label: label, onPressed: () => taps++),
      ),
    ),
  );
  await tester.pump();
  return taps;
}

void main() {
  testWidgets('HFab shows its label when it fits', (tester) async {
    await _pumpFab(tester, label: 'Add item', size: const Size(390, 844));
    expect(tester.takeException(), isNull);
    expect(find.text('Add item'), findsOneWidget);
    expect(find.byType(HIconButton), findsNothing);
  });

  testWidgets(
    'HFab falls back to a round icon button with the label as tooltip at '
    '320 px / 2x German',
    (tester) async {
      var taps = 0;
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: glassTheme(),
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: Scaffold(
            floatingActionButton: HFab(
              label: 'Gegenstand hinzufügen',
              onPressed: () => taps++,
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.text('Gegenstand hinzufügen'), findsNothing);
      expect(find.byTooltip('Gegenstand hinzufügen'), findsOneWidget);
      final box = tester.getSize(find.byType(HIconButton));
      expect(box.width, greaterThanOrEqualTo(44));
      expect(box.height, greaterThanOrEqualTo(44));
      expect(find.bySemanticsLabel('Gegenstand hinzufügen'), findsOneWidget);
      await tester.tap(find.byType(HIconButton));
      expect(taps, 1);
    },
  );
  testWidgets('HFab falls back in RTL at 320 px / 2x Arabic', (tester) async {
    const label = 'إضافة عنصر جديد إلى المنزل';
    await _pumpFab(
      tester,
      label: label,
      size: const Size(320, 640),
      textScale: 2,
      locale: const Locale('ar'),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(label), findsNothing);
    expect(find.byTooltip(label), findsOneWidget);
    // Directional padding: the FAB sits at the start (left) edge in RTL.
    final rect = tester.getRect(find.byType(HIconButton));
    expect(rect.left, lessThan(320 / 2));
  });
}
