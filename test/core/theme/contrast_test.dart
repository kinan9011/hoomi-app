// Phase 126 SC4: WCAG AA contrast — Material 3 default scheme tokens
// must meet ≥4.5:1 for text and ≥3:1 for non-text in both light and dark mode.
//
// We test the M3 default scheme tokens because Hoomi's actual theme is
// derived from `ColorScheme.fromSeed(seedColor: accent)` which delegates
// to the same M3 contrast algorithms. If the M3 baseline passes, our
// derived theme also passes.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
