import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/shimmer_box.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_overlay.dart';

import 'glass_test_app.dart';

/// Wave 12 (12.3): every repeating `AnimationController` in `lib/`
/// (`grep -rn "\.repeat(" lib/`) stays idle under
/// `MediaQuery.disableAnimations`.
void main() {
  setUp(disableGoogleFontsInTests);

  Future<void> pump(WidgetTester tester, Widget child, {required bool still}) {
    return tester.pumpWidget(
      MaterialApp(
        theme: glassTheme(const AppearanceState(bgStyle: HoomiBgStyle.blobs)),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: still),
            child: Scaffold(body: child),
          ),
        ),
      ),
    );
  }

  final cases = <String, Widget>{
    'GlassBackground blobs drift': const GlassBackground(
      child: SizedBox.expand(),
    ),
    'Wiggle': const Wiggle(active: true, child: SizedBox.square(dimension: 40)),
    'ShimmerBox': const ShimmerBox(
      baseColor: Colors.grey,
      highlightColor: Colors.white,
      child: SizedBox.square(dimension: 40),
    ),
    'scanner ScanFrame scanline': const Center(
      child: ScanFrame(scanning: true),
    ),
  };

  for (final MapEntry(key: name, value: widget) in cases.entries) {
    testWidgets('$name repeats normally', (tester) async {
      await pump(tester, widget, still: false);
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.hasRunningAnimations, isTrue);
      // Unmount so the repeating ticker is disposed before the test ends.
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('$name runs no animation under reduce-motion', (tester) async {
      await pump(tester, widget, still: true);
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.hasRunningAnimations, isFalse);
      expect(tester.binding.transientCallbackCount, 0);
    });
  }
}
