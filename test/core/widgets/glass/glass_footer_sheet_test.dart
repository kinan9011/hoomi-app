import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> _open(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => showGlassFooterSheet<void>(
                context,
                builder: (sheetContext) => GlassFooterSheet(
                  title: 'Edit store',
                  subtitle: 'Aisles and colour',
                  closeLabel: 'Dismiss',
                  onClose: () => Navigator.of(sheetContext).pop(),
                  body: ListView(
                    children: [
                      for (var i = 0; i < 40; i++)
                        SizedBox(height: 48, child: Text('Row $i')),
                    ],
                  ),
                  footer: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Footer'),
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phone: bottom sheet with handle, pinned footer, close pops', (
    tester,
  ) async {
    await _open(tester, const Size(400, 800));

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Edit store'), findsOneWidget);
    expect(find.text('Aisles and colour'), findsOneWidget);
    // The body scrolls; the footer stays on screen at the bottom.
    expect(find.text('Row 39'), findsNothing);
    final footer = tester.getRect(find.text('Footer'));
    expect(footer.bottom, lessThanOrEqualTo(800));
    expect(footer.bottom, greaterThan(700));
    // Handle: the 40 × 5 pill above the title.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.constraints?.maxWidth == 40 &&
            w.constraints?.maxHeight == 5,
      ),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.text('Edit store'), findsNothing);
  });

  testWidgets('desktop: centred dialog card, no handle, at most 82 % high', (
    tester,
  ) async {
    await _open(tester, const Size(1280, 800));

    expect(find.byType(BottomSheet), findsNothing);
    final card = tester.getRect(find.byType(GlassFooterSheet).first);
    final frame = tester.getRect(
      find
          .descendant(
            of: find.byType(GlassFooterSheet),
            matching: find.byType(ClipRRect),
          )
          .first,
    );
    expect(card.center.dx, closeTo(640, 1));
    expect(frame.width, lessThanOrEqualTo(680));
    expect(frame.height, lessThanOrEqualTo(800 * 0.82 + 0.5));
    expect(frame.center.dy, closeTo(400, 1));
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Container &&
            w.constraints?.maxWidth == 40 &&
            w.constraints?.maxHeight == 5,
      ),
      findsNothing,
    );
    expect(find.text('Footer'), findsOneWidget);

    // Barrier tap closes the dialog.
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.text('Edit store'), findsNothing);
  });
}
