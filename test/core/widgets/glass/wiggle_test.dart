import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';

Future<void> _pump(
  WidgetTester tester, {
  required bool active,
  bool reduceMotion = false,
}) => tester.pumpWidget(
  MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Wiggle(active: active, child: const SizedBox.square(dimension: 40)),
  ),
);

double _degrees(WidgetTester tester) {
  final m = tester.widget<Transform>(find.byType(Transform)).transform;
  return math.atan2(m.entry(1, 0), m.entry(0, 0)) * 180 / math.pi;
}

void main() {
  testWidgets('rocks within ±1.4° while active, then rests', (tester) async {
    await _pump(tester, active: true);
    final seen = <double>[];
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 35));
      seen.add(_degrees(tester));
    }
    expect(seen.every((d) => d.abs() <= 1.4 + 1e-6), isTrue);
    expect(seen.reduce(math.max) - seen.reduce(math.min), greaterThan(2));

    await _pump(tester, active: false);
    await tester.pump();
    expect(_degrees(tester), 0);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('static under reduce-motion', (tester) async {
    await _pump(tester, active: true, reduceMotion: true);
    await tester.pump(const Duration(milliseconds: 100));
    expect(_degrees(tester), 0);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
