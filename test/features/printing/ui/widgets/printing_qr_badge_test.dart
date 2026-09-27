import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_qr_badge.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  Widget _wrap(Widget child) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );
  }

  testWidgets('renders a single QrImageView for webscheme mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const PrintingQrBadge(
          mode: QRDisplayMode.webscheme,
          spoolId: 'abc-123',
        ),
      ),
    );
    expect(find.byType(QrImageView), findsOneWidget);
  });

  testWidgets('renders two QrImageViews for both mode with baseUrl', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const PrintingQrBadge(
          mode: QRDisplayMode.both,
          spoolId: 'abc-123',
          baseUrl: 'https://hoomi.example.com',
        ),
      ),
    );
    expect(find.byType(QrImageView), findsNWidgets(2));
  });

  testWidgets(
    'renders the inline fallback message when baseUrl is null and mode is url',
    (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PrintingQrBadge(
            mode: QRDisplayMode.url,
            spoolId: 'abc-123',
            baseUrl: null,
          ),
        ),
      );
      expect(find.byType(QrImageView), findsNothing);
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      expect(find.text(l10n.printingQrMissingBaseUrl), findsOneWidget);
    },
  );

  testWidgets('renders nothing meaningful for none mode', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const PrintingQrBadge(
          mode: QRDisplayMode.none,
          spoolId: 'abc-123',
          baseUrl: 'https://hoomi.example.com',
        ),
      ),
    );
    expect(find.byType(QrImageView), findsNothing);
  });
}
