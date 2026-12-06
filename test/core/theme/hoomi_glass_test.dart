import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';

HoomiGlass _resolve(AppearanceState s, [Brightness b = Brightness.light]) =>
    HoomiGlass.resolve(s, b);

void main() {
  test('light accent equals oklch(0.56, 0.18, hue)', () {
    final g = _resolve(const AppearanceState(accentHue: 340));
    expect(g.accent, HoomiColors.oklchToColor(0.56, 0.18, 340));
    expect(
      HoomiColors.forHue(340, Brightness.light).accent,
      HoomiColors.oklchToColor(0.56, 0.18, 340),
    );
  });

  test('dark ink equals oklch(0.97, 0.005, hue)', () {
    final g = _resolve(const AppearanceState(accentHue: 290), Brightness.dark);
    expect(g.ink, HoomiColors.oklchToColor(0.97, 0.005, 290));
    expect(g.dark, isTrue);
  });

  test('glass card fill alpha equals opacity', () {
    final g = _resolve(const AppearanceState(opacity: 0.55));
    expect(g.card().color!.a, closeTo(0.55, 0.01));
  });

  test('bar uses at least 0.72 cover and 20 blur', () {
    final g = _resolve(const AppearanceState(opacity: 0.3, blur: 10));
    expect(g.bar.color!.a, closeTo(0.72, 0.01));
    expect(g.barBlur, 20);
  });

  test('sheet uses at least 0.84 cover and 24 blur', () {
    final g = _resolve(const AppearanceState(opacity: 0.3, blur: 10));
    expect(g.sheet.color!.a, closeTo(0.84, 0.01));
    expect(g.sheetBlur, 24);
    final high = _resolve(const AppearanceState(opacity: 0.9, blur: 30));
    expect(high.sheet.color!.a, closeTo(0.9, 0.01));
    expect(high.sheetBlur, 30);
  });

  test('text size large scales 1.12, xl 1.25', () {
    expect(HoomiTextSize.standard.scale, 1.0);
    expect(HoomiTextSize.large.scale, 1.12);
    expect(HoomiTextSize.xl.scale, 1.25);
    expect(
      _resolve(const AppearanceState(textSize: HoomiTextSize.xl)).textScale,
      1.25,
    );
  });

  test('modTone light fg L is 0.47 and dark bg alpha 0.6', () {
    final light = _resolve(const AppearanceState()).modTone(135);
    expect(light.fg, HoomiColors.oklchToColor(0.47, 0.13, 135));
    final dark = _resolve(
      const AppearanceState(),
      Brightness.dark,
    ).modTone(135);
    expect(dark.bg.a, closeTo(0.6, 0.01));
  });

  test('hueOf round-trips', () {
    for (final hue in [25.0, 150.0, 290.0]) {
      final c = HoomiColors.oklchToColor(0.65, 0.1, hue);
      expect(HoomiColors.hueOf(c), closeTo(hue, 1), reason: 'hue $hue');
    }
  });

  test('solid card has hair border and no blur', () {
    final g = _resolve(const AppearanceState(cardStyle: HoomiCardStyle.solid));
    final border = g.card().border! as Border;
    expect(border.top.color, g.hair);
    expect(border.top.width, 1);
    expect(g.card().color!.a, 1);
    expect(g.cardBlur, 0);
    expect(
      _resolve(const AppearanceState(blur: 18)).cardBlur,
      18,
      reason: 'glass cards blur',
    );
  });

  test('outline card border width 1.5', () {
    final g = _resolve(
      const AppearanceState(cardStyle: HoomiCardStyle.outline),
    );
    final border = g.card().border! as Border;
    expect(border.top.width, 1.5);
    expect(g.card().color!.a, closeTo(0.14, 0.01));
  });

  test('card radius defaults to appearance radius', () {
    final g = _resolve(const AppearanceState(radius: 18));
    expect(g.card().borderRadius, BorderRadius.circular(18));
    expect(g.card(radius: 8).borderRadius, BorderRadius.circular(8));
  });

  test('custom accent hex overrides accent with readable ink', () {
    final g = _resolve(const AppearanceState(customAccentHex: '#FFEB3B'));
    expect(g.accent.toARGB32(), 0xFFFFEB3B);
    expect(HoomiColors.readableOn(g.accent), Colors.black);
    expect(g.accentInk.computeLuminance(), lessThan(0.2));
  });

  test('accent tint changes glass base', () {
    final neutral = _resolve(const AppearanceState());
    final tinted = _resolve(
      const AppearanceState(glassTint: HoomiGlassTint.accent),
    );
    expect(neutral.glassBase, isNot(tinted.glassBase));
  });
}
