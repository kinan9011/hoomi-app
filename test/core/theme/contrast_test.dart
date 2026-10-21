// WCAG AA contrast guards.
//
// 1. Phase 126 SC4: Material 3 default scheme tokens (surface/onSurface,
//    primary/onPrimary, error/onError) meet 4.5:1 in light and dark mode.
// 2. Wave 12 Task 12.1: the Hoomi glass tokens for every accent hue
//    0..359, light and dark (see the group below). The one pair that failed
//    before the fix was light accentInk (white) on oklch(0.56 0.18 h) at
//    hues 108–245 (except 110), down to ≈3.8:1 near teal 185; amber 50–107
//    already passed. `HoomiColors.lightAccent` switches that band to dark
//    ink (and lightens the band edges by ≤ 0.01 L).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';

/// Relative luminance per WCAG 2.x.
double _luminance(Color c) {
  final r = _channel(c.r);
  final g = _channel(c.g);
  final b = _channel(c.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

double _channel(double v) {
  return v <= 0.03928
      ? v / 12.92
      : ((v + 0.055) / 1.055) * ((v + 0.055) / 1.055);
}

double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('M3 light scheme surface vs onSurface meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    );
    expect(
      _contrast(scheme.surface, scheme.onSurface),
      greaterThanOrEqualTo(4.5),
      reason: 'M3 light scheme surface must pass WCAG AA',
    );
  });

  test('M3 dark scheme surface vs onSurface meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    );
    expect(
      _contrast(scheme.surface, scheme.onSurface),
      greaterThanOrEqualTo(4.5),
      reason: 'M3 dark scheme surface must pass WCAG AA',
    );
  });

  test('M3 light primary vs onPrimary meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    );
    expect(
      _contrast(scheme.primary, scheme.onPrimary),
      greaterThanOrEqualTo(4.5),
    );
  });

  test('M3 dark primary vs onPrimary meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    );
    expect(
      _contrast(scheme.primary, scheme.onPrimary),
      greaterThanOrEqualTo(4.5),
    );
  });

  test('M3 light error vs onError meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    );
    expect(
      _contrast(scheme.error, scheme.onError),
      greaterThanOrEqualTo(4.5),
      reason: 'Error states must be legible',
    );
  });

  test('M3 dark error vs onError meets 4.5:1', () {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.dark,
    );
    expect(_contrast(scheme.error, scheme.onError), greaterThanOrEqualTo(4.5));
  });

  test(
    'Hoomi accent seeds (terracotta, forest, slate, lavender) all pass in light',
    () {
      final seeds = [
        Colors.deepOrange,
        Colors.green.shade800,
        Colors.blueGrey,
        Colors.deepPurple,
      ];
      for (final seed in seeds) {
        final scheme = ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        );
        expect(
          _contrast(scheme.surface, scheme.onSurface),
          greaterThanOrEqualTo(4.5),
          reason: 'Hoomi seed $seed must produce AA surface in light',
        );
        expect(
          _contrast(scheme.primary, scheme.onPrimary),
          greaterThanOrEqualTo(4.5),
          reason: 'Hoomi seed $seed must produce AA primary in light',
        );
      }
    },
  );

  test(
    'Hoomi accent seeds (terracotta, forest, slate, lavender) all pass in dark',
    () {
      final seeds = [
        Colors.deepOrange,
        Colors.green.shade800,
        Colors.blueGrey,
        Colors.deepPurple,
      ];
      for (final seed in seeds) {
        final scheme = ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        );
        expect(
          _contrast(scheme.surface, scheme.onSurface),
          greaterThanOrEqualTo(4.5),
          reason: 'Hoomi seed $seed must produce AA surface in dark',
        );
        expect(
          _contrast(scheme.primary, scheme.onPrimary),
          greaterThanOrEqualTo(4.5),
          reason: 'Hoomi seed $seed must produce AA primary in dark',
        );
      }
    },
  );

  // Wave 12 Task 12.1 — the glass tokens (design `makeT`) for every accent
  // hue, light and dark. Translucent fills (accentSoft, tone bg) are measured
  // as they appear: alpha-composited (Color.alphaBlend) over the opaque page
  // bg `HoomiColors.forHue(h, b).bg` first, then compared with the text.
  group('glass tokens meet WCAG AA for every hue', () {
    for (final b in Brightness.values) {
      test(b.name, () {
        final fails = <String>[];
        void check(String what, int h, Color fg, Color bg, double min) {
          final ratio = HoomiColors.contrast(fg, bg);
          if (ratio < min) {
            fails.add('hue $h $what ${ratio.toStringAsFixed(2)} < $min');
          }
        }

        for (var h = 0; h < 360; h++) {
          final hue = h.toDouble();
          final c = HoomiColors.forHue(hue, b);
          final g = HoomiGlass.resolve(AppearanceState(accentHue: hue), b);
          final page = c.bg;
          Color over(Color fill) => Color.alphaBlend(fill, page);

          check('accentInk/accent', h, g.accentInk, g.accent, 4.5);
          check('colors accentInk/accent', h, c.accentInk, c.accent, 4.5);
          check('ink/bg', h, g.ink, page, 7);
          check('inkSoft/bg', h, g.inkSoft, page, 4.5);
          check(
            'accentText/accentSoft',
            h,
            g.accentText,
            over(g.accentSoft),
            4.5,
          );
          for (final (name, tone) in [
            ('ok', g.ok),
            ('warn', g.warn),
            ('danger', g.danger),
            ('info', g.info),
          ]) {
            check('$name fg/bg', h, tone.fg, over(tone.bg), 4.5);
          }
        }
        expect(fails, isEmpty, reason: fails.take(20).join('\n'));
      });
    }
  });

  test('accents keep white ink outside the corrected green–sky band', () {
    for (final hue in [0.0, 25.0, 60.0, 290.0, 340.0]) {
      final light = HoomiColors.lightAccent(hue);
      expect(light.ink, const Color(0xFFFFFFFF), reason: 'hue $hue');
      expect(light.accent, HoomiColors.oklchToColor(0.56, 0.18, hue));
    }
    // Teal (Daylight preset, migrated Forest) switches to dark ink.
    expect(HoomiColors.lightAccent(185).ink, isNot(const Color(0xFFFFFFFF)));
  });

  test('hueOf maps greys to the default hue; tinted neutrals keep theirs', () {
    for (final grey in [
      const Color(0xFF808080),
      const Color(0xFF7F8081),
      const Color(0xFFF5F5F5),
      const Color(0xFF111111),
    ]) {
      expect(HoomiColors.hueOf(grey), Env.defaultAccentHue, reason: '$grey');
    }
    // Tailwind zinc-500 (cool) and stone-500 (warm) are below 0.02 chroma
    // but still read as tinted.
    expect(
      HoomiColors.hueOf(const Color(0xFF71717A)),
      inInclusiveRange(270, 300),
    );
    expect(
      HoomiColors.hueOf(const Color(0xFF78716C)),
      inInclusiveRange(30, 90),
    );
    expect(HoomiColors.hueOf(const Color(0xFF31835D)), isNot(340));
  });
}
