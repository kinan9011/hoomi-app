import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass_background.dart';

import 'glass_test_app.dart';

Future<void> _pump(
  WidgetTester tester,
  HoomiBgStyle style, {
  bool still = false,
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: glassTheme(AppearanceState(bgStyle: style)),
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: const GlassBackground(child: SizedBox.expand()),
        ),
      ),
    ),
  );
}

Finder _blobs() => find.byWidgetPredicate(
  (w) =>
      w.key is ValueKey<String> &&
      (w.key! as ValueKey<String>).value.startsWith('glassBlob'),
);

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('plain style paints a single base colour', (tester) async {
    await _pump(tester, HoomiBgStyle.plain);
    await tester.pump();
    final hue = glassOf().hue;
    final base = HoomiColors.oklch(0.965, 0.014, hue);
    final boxes = tester.widgetList<ColoredBox>(
      find.descendant(
        of: find.byType(GlassBackground),
        matching: find.byType(ColoredBox),
      ),
    );
    expect(boxes.map((b) => b.color), [base]);
    expect(_blobs(), findsNothing);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('gradient style paints a three-stop gradient', (tester) async {
    await _pump(tester, HoomiBgStyle.gradient);
    final box = tester.widget<DecoratedBox>(
      find
          .descendant(
            of: find.byType(GlassBackground),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    final g = (box.decoration as BoxDecoration).gradient! as LinearGradient;
    expect(g.colors, hasLength(3));
    expect(_blobs(), findsNothing);
  });

  testWidgets('blobs style paints 4 blobs and drifts', (tester) async {
    await _pump(tester, HoomiBgStyle.blobs);
    expect(_blobs(), findsNWidgets(4));
    expect(tester.getSize(_blobs().first), const Size(380, 380));
    expect(tester.binding.hasScheduledFrame, isTrue);
    final before = tester.getRect(_blobs().first);
    await tester.pump(const Duration(seconds: 3));
    expect(tester.getRect(_blobs().first), isNot(before));
  });

  testWidgets('desktop width uses the large blob set', (tester) async {
    await _pump(tester, HoomiBgStyle.blobs, size: const Size(1440, 900));
    expect(tester.getSize(_blobs().first), const Size(760, 760));
  });

  testWidgets('no ticker runs when disableAnimations is true', (tester) async {
    await _pump(tester, HoomiBgStyle.blobs, still: true);
    await tester.pump();
    expect(_blobs(), findsNWidgets(4));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
