// Responsive matrix for the food detail / create / edit / batches /
// categories / audit / barcode screens: 320–1024 dp, EN/DE/AR, 1x and 2x
// text. Fails on RenderFlex overflow and on text squeezed into a
// letter-per-line column.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/ui/food_audit_screen.dart';
import 'package:hoomi_app/features/food/ui/food_barcode_scan_screen.dart';
import 'package:hoomi_app/features/food/ui/food_batches_screen.dart';
import 'package:hoomi_app/features/food/ui/food_categories_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_create_screen.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';

import '../../helpers/screen_matrix.dart';
import 'food_edit_fixtures.dart';

void main() {
  final screens = <String, Widget Function()>{
    'create': () => const FoodItemCreateScreen(),
    'edit': () => const FoodItemCreateScreen(itemId: 'item-1'),
    'detail': () =>
        const FoodItemDetailScreen(itemId: 'item-1', showAppBar: true),
    'batches': () => const FoodBatchesScreen(itemId: 'item-1'),
    'categories': () => const FoodCategoriesScreen(),
    'audit': () => const FoodAuditScreen(showAppBar: true),
    'item audit': () =>
        const FoodAuditScreen(itemId: 'item-1', showAppBar: true),
  };

  for (final MapEntry(key: name, value: builder) in screens.entries) {
    for (final width in kFoodEditWidths) {
      testWidgets('$name fits ${width.toInt()}dp in en/de/ar at 1x and 2x', (
        tester,
      ) async {
        for (final locale in kFoodEditLocales) {
          await pumpScreenAt(
            tester,
            screenBuilder: builder,
            overrides: foodEditOverrides(),
            width: width,
            locale: locale,
            settle: false,
          );
          await tester.pump(const Duration(milliseconds: 600));
          await expectCleanWhileScrolling(
            tester,
            reason: '$name width=$width $locale',
          );
        }
      });
    }
  }

  testWidgets('barcode scanner without camera fits every width', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    try {
      for (final width in kFoodEditWidths) {
        for (final locale in kFoodEditLocales) {
          await pumpScreenAt(
            tester,
            screenBuilder: () => const FoodBarcodeScanScreen(),
            overrides: foodEditOverrides(),
            width: width,
            locale: locale,
            settle: false,
          );
          expect(tester.takeException(), isNull);
          expectNoSqueezedText(tester, reason: 'scan $width $locale');
        }
      }
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
