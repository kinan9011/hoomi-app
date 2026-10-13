import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_sheet.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_not_found_sheet.dart';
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
          child: Scaffold(
            body: QrLabelSheet(itemId: 'test-id', itemName: name),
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

  group('ScanNotFoundSheet', () {
    for (final (locale, unavailable) in const [
      (Locale('de'), false),
      (Locale('ar'), true),
    ]) {
      testWidgets('fits 320px at x2 text (${locale.languageCode}, '
          'unavailable=$unavailable)', (tester) async {
        await setSurface(tester, const Size(320, 640));
        await tester.pumpWidget(
          localizedApp(
            locale: locale,
            textScale: 2.0,
            child: Scaffold(
              body: ScanNotFoundSheet(
                rawValue:
                    'https://example.com/a/very/long/scanned/value/'
                    '4006381333931-4006381333931',
                unavailable: unavailable,
              ),
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull);
        expectNoCollapsedText(tester);
      });
    }

    testWidgets('returns the picked action to the caller', (tester) async {
      ScanNotFoundAction? picked;
      await tester.pumpWidget(
        localizedApp(
          child: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  picked = await showScanNotFoundSheet(
                    context,
                    rawValue: '12345678',
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Item'));
      await tester.pumpAndSettle();

      expect(picked, ScanNotFoundAction.addItem);
    });
  });
}
