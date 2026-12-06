import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';

import 'glass_test_app.dart';

/// Wave 12 (12.3 primitives): tap targets, HToggle disabled, HField
/// pass-through params, HButton label wrapping.
/// Same as `kHoomiTapTargetGuideline` (`test/helpers/screen_matrix.dart`),
/// without pulling the whole app's providers into this primitives test.
const _tapTarget = MinimumTapTargetGuideline(
  size: Size(44, 44),
  link: 'https://developer.apple.com/design/human-interface-guidelines/',
);

void main() {
  setUp(disableGoogleFontsInTests);

  Widget centred(Widget child) => Padding(
    padding: const EdgeInsets.all(40),
    child: Center(child: child),
  );

  Future<void> expectTapTargets(WidgetTester tester) async {
    await expectLater(tester, meetsGuideline(_tapTarget));
  }

  testWidgets('small primitives meet the 44 px tap-target guideline', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpGlass(
      tester,
      centred(
        Column(
          children: [
            HChip(label: 'A', onTap: () {}),
            HButton(small: true, label: 'Go', onPressed: () {}),
            HIconButton(
              icon: Icons.close_rounded,
              label: 'Close',
              size: 40,
              onPressed: () {},
            ),
            SizedBox(
              width: 260,
              child: HSeg<int>(
                value: 1,
                onChanged: (_) {},
                options: const [
                  HSegOption(value: 1, label: 'List'),
                  HSegOption(
                    value: 2,
                    icon: Icons.grid_view_rounded,
                    tooltip: 'Grid',
                  ),
                ],
              ),
            ),
            SizedBox(width: 200, child: HStepper(value: 2, onChanged: (_) {})),
            SizedBox(
              width: 300,
              child: HeroBox(hue: 40, photoLabel: 'Photo', onPhoto: () {}),
            ),
          ],
        ),
      ),
    );
    await expectTapTargets(tester);
    handle.dispose();
  });

  testWidgets('chip / small button / 40 px icon keep their visual size', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      centred(
        Column(
          children: [
            HChip(key: const Key('chip'), label: 'A', onTap: () {}),
            HButton(
              key: const Key('btn'),
              small: true,
              label: 'Go',
              onPressed: () {},
            ),
            HIconButton(
              key: const Key('icon'),
              icon: Icons.close_rounded,
              label: 'Close',
              size: 40,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
    Size visual(String key) => tester.getSize(
      find
          .descendant(
            of: find.byKey(Key(key)),
            matching: find.byType(GlassSurface),
          )
          .first,
    );
    expect(tester.getSize(find.byKey(const Key('chip'))).height, 44);
    expect(visual('chip').height, 40);
    expect(tester.getSize(find.byKey(const Key('btn'))).height, 44);
    expect(visual('btn').height, 40);
    expect(tester.getSize(find.byKey(const Key('icon'))), const Size(44, 44));
    expect(visual('icon'), const Size(40, 40));
  });

  testWidgets('a tap in the padded margin still reaches the control', (
    tester,
  ) async {
    var chip = 0, icon = 0;
    await pumpGlass(
      tester,
      centred(
        Column(
          children: [
            HChip(key: const Key('chip'), label: 'A', onTap: () => chip++),
            HIconButton(
              key: const Key('icon'),
              icon: Icons.close_rounded,
              label: 'Close',
              size: 40,
              onPressed: () => icon++,
            ),
          ],
        ),
      ),
    );
    // 1 px inside the 44 px box = outside the 40 px pill.
    final chipBox = tester.getRect(find.byKey(const Key('chip')));
    await tester.tapAt(chipBox.topCenter + const Offset(0, 1));
    final iconBox = tester.getRect(find.byKey(const Key('icon')));
    await tester.tapAt(iconBox.topLeft + const Offset(1, 1));
    await tester.pumpAndSettle();
    expect(chip, 1);
    expect(icon, 1);
  });

  testWidgets('HSeg taps in the pill padding select the segment', (
    tester,
  ) async {
    int? picked;
    await pumpGlass(
      tester,
      centred(
        SizedBox(
          width: 260,
          child: HSeg<int>(
            value: 1,
            onChanged: (v) => picked = v,
            options: const [
              HSegOption(value: 1, label: 'List'),
              HSegOption(value: 2, label: 'Grid'),
            ],
          ),
        ),
      ),
    );
    final pill = tester.getRect(find.byType(HSeg<int>));
    // 1 px rim + 4 + 42 + 4 + 1, as before Wave 12.
    expect(pill.height, 52, reason: 'design pill height unchanged');
    // 2 px from the pill's top edge, over the second segment.
    await tester.tapAt(Offset(pill.left + pill.width * 0.75, pill.top + 2));
    expect(picked, 2);
  });

  testWidgets('glass sheet close button has a 44 px tap target', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpGlass(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showGlassSheet<void>(
            context,
            title: 'Sheet',
            builder: (_) => const SizedBox(height: 80),
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final close = find.ancestor(
      of: find.byIcon(Icons.close_rounded),
      matching: find.byType(HIconButton),
    );
    expect(tester.getSize(close), const Size(44, 44));
    expect(
      tester.getSemantics(close).rect.size,
      const Size(44, 44),
      reason: 'screen readers see the padded target',
    );
    handle.dispose();
  });

  group('HToggle enabled: false', () {
    testWidgets('ignores taps, fades to 0.38, reports disabled + toggled', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      var changes = 0;
      await pumpGlass(
        tester,
        HToggle(
          value: true,
          enabled: false,
          semanticLabel: 'Admin',
          onChanged: (_) => changes++,
        ),
      );
      await tester.tap(find.byType(HToggle));
      await tester.pump();
      expect(changes, 0);
      final opacity = tester.widget<Opacity>(
        find.descendant(
          of: find.byType(HToggle),
          matching: find.byType(Opacity),
        ),
      );
      expect(opacity.opacity, 0.38);
      expect(
        tester.getSemantics(find.byType(HToggle)),
        matchesSemantics(
          label: 'Admin',
          hasToggledState: true,
          isToggled: true,
          hasEnabledState: true,
          isEnabled: false,
          hasTapAction: false,
        ),
      );
      handle.dispose();
    });

    testWidgets('enabled by default', (tester) async {
      var changes = 0;
      await pumpGlass(
        tester,
        HToggle(
          value: false,
          semanticLabel: 'Admin',
          onChanged: (_) => changes++,
        ),
      );
      await tester.tap(find.byType(HToggle));
      expect(changes, 1);
    });
  });

  testWidgets('HField forwards action, formatters, enabled, maxLength', (
    tester,
  ) async {
    final formatters = [FilteringTextInputFormatter.digitsOnly];
    await pumpGlass(
      tester,
      HField(
        hint: 'Code',
        textInputAction: TextInputAction.next,
        inputFormatters: formatters,
        maxLength: 4,
      ),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.textInputAction, TextInputAction.next);
    expect(field.inputFormatters, formatters);
    expect(field.maxLength, 4);
    expect(field.enabled, isTrue);

    await tester.enterText(find.byType(TextField), 'ab123456');
    await tester.pump();
    expect(field.controller!.text, '1234');
    // No counter under the pill.
    expect(find.text('4/4'), findsNothing);

    await pumpGlass(tester, const HField(hint: 'Code', enabled: false));
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);
  });

  testWidgets('disabled HField hides the clear button', (tester) async {
    final c = TextEditingController(text: 'abc');
    addTearDown(c.dispose);
    await pumpGlass(tester, HField(controller: c, enabled: false));
    expect(find.byTooltip('Clear'), findsNothing);
  });

  group('HButton label at large text', () {
    // Test font glyphs are 1 em squares: at 2x "Save to" fills the 248 px
    // label slot, "list" wraps; at 1x the whole label fits one line.
    const label = 'Save to list';

    Future<RenderParagraph> pumpAt(
      WidgetTester tester,
      double scale, {
      String text = label,
    }) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: glassTheme(),
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(320, 640),
              textScaler: TextScaler.linear(scale),
            ),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    HButton(full: true, label: text, onPressed: () {}),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      return tester.renderObject<RenderParagraph>(find.text(text));
    }

    testWidgets('wraps to two centred lines at 2x instead of cutting', (
      tester,
    ) async {
      final p = await pumpAt(tester, 2);
      expect(tester.takeException(), isNull);
      expect(p.didExceedMaxLines, isFalse);
      final lineHeight = p.getFullHeightForCaret(const TextPosition(offset: 0));
      expect(p.size.height, greaterThan(lineHeight * 1.5));
      expect(p.textAlign, TextAlign.center);
      // The pill grew with the text.
      expect(tester.getSize(find.byType(HButton)).height, greaterThan(50));
    });

    testWidgets('stays one line at normal text', (tester) async {
      final p = await pumpAt(tester, 1);
      final lineHeight = p.getFullHeightForCaret(const TextPosition(offset: 0));
      expect(p.size.height, lessThan(lineHeight * 1.5));
      expect(tester.getSize(find.byType(HButton)).height, 50);
    });

    testWidgets('one long word scales down on one line, never breaks', (
      tester,
    ) async {
      const word = 'Lebensmittelvorrat';
      final p = await pumpAt(tester, 2, text: word);
      expect(tester.takeException(), isNull);
      expect(p.didExceedMaxLines, isFalse);
      final lineHeight = p.getFullHeightForCaret(const TextPosition(offset: 0));
      expect(p.size.height, lessThan(lineHeight * 1.5));
      final shown = tester.getSize(find.text(word)).width;
      final scaled = tester.getRect(find.text(word)).width;
      expect(scaled, lessThan(shown), reason: 'scaled down to fit');
    });

    // Smoke test: the relayout itself is RelayoutWhenSystemFontsChangeMixin's
    // job; this checks the re-measure path runs cleanly at the next frame.
    testWidgets('re-lays out cleanly when system fonts finish loading', (
      tester,
    ) async {
      await pumpAt(tester, 2);
      final before = tester.getRect(find.text(label));
      // What the engine sends when a (Google) font finishes loading.
      // ignore: invalid_use_of_protected_member
      await PaintingBinding.instance.handleSystemMessage(const {
        'type': 'fontsChange',
      });
      expect(tester.binding.hasScheduledFrame, isTrue);
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.text(label)), before, reason: 'same font');
    });

    testWidgets('a word wider than the pill never breaks mid-word', (
      tester,
    ) async {
      // 2x test font: "anzeigen" is 248 px, the pill leaves 164 px.
      const text = 'Filter anzeigen';
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: glassTheme(),
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 640),
              textScaler: TextScaler.linear(2),
            ),
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 204,
                  child: HButton.glass(
                    full: true,
                    label: text,
                    onPressed: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      final p = tester.renderObject<RenderParagraph>(find.text(text));
      final boxes = p.getBoxesForSelection(
        const TextSelection(baseOffset: 0, extentOffset: text.length),
      );
      final lines = boxes.map((b) => b.top.round()).toSet().length;
      expect(lines, 2, reason: 'Filter / anzeigen');
      expect(p.didExceedMaxLines, isFalse);
      // Scaled so "anzeigen" fits the pill.
      expect(
        tester.getRect(find.text(text)).width,
        lessThanOrEqualTo(204 - 40 + 0.5),
      );
    });
  });
}
