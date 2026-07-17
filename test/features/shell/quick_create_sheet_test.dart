import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/shell/widgets/quick_create_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _buildTestWidget({
  required bool canItems,
  required bool canLocations,
  required bool canTags,
  bool canPantryFood = false,
  bool canPantrySupplies = false,
  bool canShopping = false,
  bool canRecipes = false,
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
        canPantryFood: canPantryFood,
        canPantrySupplies: canPantrySupplies,
        canShopping: canShopping,
        canRecipes: canRecipes,
      ),
    ),
  );
}

void main() {
  group('QuickCreateSheet', () {
    testWidgets('FAB-02a: shows 3 core options when only legacy flags true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: true, canTags: true),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.inventory_2_outlined), findsOneWidget);
      expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);
      expect(find.byIcon(Icons.label_outlined), findsOneWidget);
      expect(find.byIcon(Icons.set_meal_outlined), findsNothing);
      expect(find.byIcon(Icons.local_drink_outlined), findsNothing);
      expect(find.byIcon(Icons.shopping_cart_outlined), findsNothing);
      expect(find.byIcon(Icons.menu_book_outlined), findsNothing);
    });

    testWidgets('FAB-02b: hides New Item when canItems is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: false, canLocations: true, canTags: true),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.inventory_2_outlined), findsNothing);
      expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);
      expect(find.byIcon(Icons.label_outlined), findsOneWidget);
    });

    testWidgets('FAB-02c: hides New Location when canLocations is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: false, canTags: true),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.location_on_outlined), findsNothing);
    });

    testWidgets('FAB-02d: hides New Tag when canTags is false', (tester) async {
      await tester.pumpWidget(
        _buildTestWidget(canItems: true, canLocations: true, canTags: false),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.label_outlined), findsNothing);
    });

    testWidgets('FAB-02e: shows all 7 options when every flag is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(
          canItems: true,
          canLocations: true,
          canTags: true,
          canPantryFood: true,
          canPantrySupplies: true,
          canShopping: true,
          canRecipes: true,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.inventory_2_outlined), findsOneWidget);
      expect(find.byIcon(Icons.location_on_outlined), findsOneWidget);
      expect(find.byIcon(Icons.label_outlined), findsOneWidget);
      expect(find.byIcon(Icons.set_meal_outlined), findsOneWidget);
      expect(find.byIcon(Icons.local_drink_outlined), findsOneWidget);
      expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);
      expect(find.byIcon(Icons.menu_book_outlined), findsOneWidget);
    });

    testWidgets('FAB-02f: hides Pantry Food when canPantryFood is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(
          canItems: true,
          canLocations: true,
          canTags: true,
          canPantryFood: false,
          canPantrySupplies: true,
          canShopping: true,
          canRecipes: true,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.set_meal_outlined), findsNothing);
    });

    testWidgets(
      'FAB-02g: hides Pantry Supplies when canPantrySupplies is false',
      (tester) async {
        await tester.pumpWidget(
          _buildTestWidget(
            canItems: true,
            canLocations: true,
            canTags: true,
            canPantryFood: true,
            canPantrySupplies: false,
            canShopping: true,
            canRecipes: true,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.local_drink_outlined), findsNothing);
      },
    );

    testWidgets('FAB-02h: hides Shopping when canShopping is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(
          canItems: true,
          canLocations: true,
          canTags: true,
          canPantryFood: true,
          canPantrySupplies: true,
          canShopping: false,
          canRecipes: true,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.shopping_cart_outlined), findsNothing);
    });

    testWidgets('FAB-02i: hides Recipe when canRecipes is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestWidget(
          canItems: true,
          canLocations: true,
          canTags: true,
          canPantryFood: true,
          canPantrySupplies: true,
          canShopping: true,
          canRecipes: false,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.menu_book_outlined), findsNothing);
    });

    testWidgets(
      'FAB-02j: legacy callers (no pantry flags) render 3 cells only',
      (tester) async {
        await tester.pumpWidget(
          _buildTestWidget(canItems: true, canLocations: false, canTags: false),
        );
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.inventory_2_outlined), findsOneWidget);
        expect(find.byIcon(Icons.location_on_outlined), findsNothing);
        expect(find.byIcon(Icons.label_outlined), findsNothing);
        expect(find.byIcon(Icons.set_meal_outlined), findsNothing);
      },
    );
  });
}
