import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/requires_connection_screen.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

ThemeData _testTheme() {
  return ThemeData(
    extensions: <ThemeExtension<dynamic>>[
      HoomiColors(
        bg: Colors.white,
        bgRaised: Colors.white,
        surface: Colors.white,
        surfaceAlt: Colors.grey.shade100,
        ink: Colors.black,
        inkSoft: Colors.grey.shade700,
        inkMuted: Colors.grey.shade500,
        hairline: Colors.grey.shade300,
        hairlineSoft: Colors.grey.shade200,
        accent: Colors.blue,
        accentSoft: Colors.blue.shade50,
        accentInk: Colors.white,
        accentDeep: Colors.blue.shade700,
        success: Colors.green,
        warning: Colors.orange,
        danger: Colors.red,
        info: Colors.blue,
      ),
    ],
  );
}

void main() {
  group('RequiresConnectionScreen', () {
    testWidgets('renders title, body, retry button, and icon', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: _testTheme(),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const RequiresConnectionScreen(icon: Icons.payments_outlined),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.payments_outlined), findsOneWidget);
      expect(find.text('Connection required'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('tapping retry invokes onRetry callback', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: _testTheme(),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: RequiresConnectionScreen(onRetry: () => tapped = true),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Retry'));
      expect(tapped, isTrue);
    });
  });
}
