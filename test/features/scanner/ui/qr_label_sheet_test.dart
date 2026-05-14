import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  Future<void> pumpQrLabel(WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: QrLabelSheet(itemId: 'test-id', itemName: 'Test Item'),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('renders QrImageView with correct data', (tester) async {
    await pumpQrLabel(tester);

    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('hoomi://item/test-id'), findsOneWidget);
  });

  testWidgets('shows save and share buttons', (tester) async {
    await pumpQrLabel(tester);

    expect(find.text('Save to Gallery'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
  });

  testWidgets('displays item name below QR code', (tester) async {
    await pumpQrLabel(tester);

    expect(find.text('Test Item'), findsOneWidget);
  });
}
