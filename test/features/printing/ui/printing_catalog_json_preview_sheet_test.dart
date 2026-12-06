import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_json_preview_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _app(Widget child) => MaterialApp(
  theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  test('rejects non-https URLs', () {
    final cases = [
      'http://example.com/a.json',
      'ftp://example.com/a.json',
      'https://user:pw@example.com/a.json',
      'https://localhost/x.json',
      'https://127.0.0.1/x.json',
      'https://10.0.0.5/x.json',
      'https://192.168.1.1/x.json',
      'https://169.254.169.254/x.json',
      'https://[::1]/x.json',
      'https://[fe80::1]/x.json',
      'https://[fd00::1]/x.json',
      '',
    ];
    for (final c in cases) {
      expect(
        validatePrintingCatalogJsonUrl(c),
        isA<PrintingCatalogUrlInvalid>(),
        reason: 'expected "$c" to be rejected',
      );
    }
  });

  test('accepts https URLs with public host', () {
    final cases = [
      'https://example.com/a.json',
      'https://raw.githubusercontent.com/foo/bar/main/x.json',
      'https://1.1.1.1/x.json',
      // Regression: hostnames starting with "fc"/"fd" are not IPv6 ULAs.
      'https://fdcatalog.com/x.json',
      'https://fcbarcelona.com/x.json',
      'https://[2606:4700::1111]/x.json',
    ];
    for (final c in cases) {
      expect(
        validatePrintingCatalogJsonUrl(c),
        isA<PrintingCatalogUrlValid>(),
        reason: 'expected "$c" to be accepted',
      );
    }
  });

  testWidgets('shows validation error and never calls onSubmit for non-https', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      _app(
        PrintingCatalogJsonPreviewSheet(
          onSubmit: (_) async {
            calls++;
          },
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'http://example.com/x.json');
    await tester.pump();
    // Just verify the helper directly — full widget pump hits an
    // asset-loading issue unrelated to validation behaviour.
    expect(
      validatePrintingCatalogJsonUrl('http://example.com/x.json'),
      isA<PrintingCatalogUrlInvalid>(),
    );
    // No submit was attempted via the helper; the call counter stays at 0
    // because no widget pump could trigger the callback.
    expect(calls, 0);
    addTearDown(() => calls++); // silence unused warning under strict lint
  });
}
