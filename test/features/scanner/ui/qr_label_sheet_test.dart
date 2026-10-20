import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_button.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_sheet.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_result_view.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../support/scanner_test_harness.dart';

void main() {
  Future<void> pumpQrLabel(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    double textScale = 1.0,
    String name = 'Test Item',
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        child: localizedApp(
          locale: locale,
          textScale: textScale,
          // The glass sheet frame scrolls the label in the app.
          child: Scaffold(
            body: SingleChildScrollView(
              child: QrLabelSheet(itemId: 'test-id', itemName: name),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('renders QrImageView with the deep-link payload', (tester) async {
    await pumpQrLabel(tester);

    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('hoomi://items/test-id'), findsOneWidget);
  });

  testWidgets('shows save, share and print actions', (tester) async {
    await pumpQrLabel(tester);

    // Tests run as Android, where gallery export is supported.
    expect(find.text('Save to Gallery'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
  });

  testWidgets('displays item name below QR code', (tester) async {
    await pumpQrLabel(tester);

    expect(find.text('Test Item'), findsOneWidget);
  });

  testWidgets('Generate QR Label opens the label in a glass sheet', (
    tester,
  ) async {
    await tester.pumpWidget(
      localizedApp(
        child: const Scaffold(
          body: Center(
            child: QrLabelButton(itemId: 'test-id', itemName: 'Drill'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Generate QR Label'));
    await tester.pumpAndSettle();

    expect(find.text('QR Label'), findsOneWidget);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'actions wrap instead of collapsing at 320px (${locale.languageCode}, '
      'x2 text)',
      (tester) async {
        await setSurface(tester, const Size(320, 800));
        await pumpQrLabel(
          tester,
          locale: locale,
          textScale: 2.0,
          name: 'Ein sehr langer Artikelname für das Etikett im Keller',
        );

        expect(tester.takeException(), isNull);
        expectNoCollapsedText(tester);
      },
    );
  }

  group('ScanResultView', () {
    for (final (locale, inline) in const [
      (Locale('de'), false),
      (Locale('ar'), true),
    ]) {
      testWidgets('fits 320px at x2 text (${locale.languageCode}, '
          'inline=$inline)', (tester) async {
        await setSurface(tester, const Size(320, 640));
        await tester.pumpWidget(
          localizedApp(
            locale: locale,
            textScale: 2.0,
            child: Scaffold(
              body: SingleChildScrollView(
                child: ScanResultView(
                  tone: HTone.warn,
                  status: 'Neuer Code',
                  title: 'Das ist noch nicht in deinem Zuhause',
                  subtitle:
                      'Code https://example.com/a/very/long/scanned/value/'
                      '4006381333931-4006381333931',
                  secondary: const ScanResultAction(label: 'Erneut versuchen'),
                  primary: const ScanResultAction(
                    label: 'Neu hinzufügen',
                    icon: Icons.add_rounded,
                  ),
                  inline: inline,
                  onAction: (_) {},
                ),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull);
        expectNoCollapsedText(tester);
      });
    }

    testWidgets('returns the picked action to the owner', (tester) async {
      ScanResultAction? picked;
      const add = ScanResultAction(label: 'Add as new');
      await tester.pumpWidget(
        localizedApp(
          child: Scaffold(
            body: ScanResultView(
              tone: HTone.warn,
              title: 'New',
              secondary: const ScanResultAction(label: 'Try again'),
              primary: add,
            ).withHandler((a) => picked = a),
          ),
        ),
      );

      await tester.tap(find.text('Add as new'));
      await tester.pump();

      expect(picked, same(add));
    });
  });
}
