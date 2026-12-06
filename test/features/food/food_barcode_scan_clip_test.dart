// The viewfinder's dim (`ScanFrame`) paints far past the frame; in the wide
// (>= 840 px) food barcode layout it must stay inside the camera area and
// never cover the side panel.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/food/ui/food_barcode_scan_screen.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_overlay.dart';

import '../../helpers/screen_matrix.dart';
import 'food_edit_fixtures.dart';

void main() {
  testWidgets('wide layout clips the viewfinder dim to the camera area', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const FoodBarcodeScanScreen(),
        overrides: foodEditOverrides(),
        width: 1200,
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 100));
      tester.takeException(); // No camera plugin in tests.

      final frame = find.byType(ScanFrame);
      expect(frame, findsOneWidget);
      final clip = find.ancestor(of: frame, matching: find.byType(ClipRect));
      expect(clip, findsWidgets);
      final panel = find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == '_WideScannerSidePanel',
      );
      expect(panel, findsOneWidget);

      // The nearest clip around the frame ends where the side panel starts.
      final clipRect = tester.getRect(clip.first);
      final panelRect = tester.getRect(panel);
      expect(clipRect.overlaps(panelRect), isFalse);
      expect(clipRect.contains(tester.getCenter(frame)), isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });
}
