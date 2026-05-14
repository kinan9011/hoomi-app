import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/ui/scanner_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders desktop fallback on desktop platforms', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ScannerScreen(),
      ),
    );

    await tester.pump();

    expect(
      find.text('Camera scanning is available on mobile devices'),
      findsOneWidget,
    );
    expect(find.text('Look Up'), findsOneWidget);
  });
}
