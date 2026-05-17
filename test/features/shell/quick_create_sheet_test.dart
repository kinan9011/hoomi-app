import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/shell/widgets/quick_create_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _buildTestWidget({
  required bool canItems,
  required bool canLocations,
  required bool canTags,
}) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: QuickCreateSheet(
        canItems: canItems,
        canLocations: canLocations,
        canTags: canTags,
      ),
    ),
  );
}

void main() {
  group('QuickCreateSheet', () {
    testWidgets('FAB-02a: shows all 3 options when all permissions true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: true, canTags: true),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ListTile), findsNWidgets(3));
    });

    testWidgets('FAB-02b: hides New Item when canItems is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: false, canLocations: true, canTags: true),
      );
      await tester.pumpAndSettle();

      // "New Item" text should be absent
      expect(find.byIcon(Icons.inventory_2_outlined), findsNothing);
      expect(find.byType(ListTile), findsNWidgets(2));
    });

    testWidgets('FAB-02c: hides New Location when canLocations is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: false, canTags: true),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.location_on_outlined), findsNothing);
      expect(find.byType(ListTile), findsNWidgets(2));
    });

    testWidgets('FAB-02d: hides New Tag when canTags is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: true, canTags: false),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.label_outlined), findsNothing);
      expect(find.byType(ListTile), findsNWidgets(2));
    });

    testWidgets('FAB-02e: shows only New Item when only canItems is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: false, canTags: false),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ListTile), findsOneWidget);
      expect(find.byIcon(Icons.inventory_2_outlined), findsOneWidget);
    });
  });
}
