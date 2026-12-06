import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/minimum_tap_target.dart';

void main() {
  testWidgets('MinimumTapTarget enforces 44×44 minimum size', (tester) async {
    final tinyChild = const SizedBox(width: 20, height: 20);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: MinimumTapTarget(
              semanticsLabel: 'small button',
              child: tinyChild,
            ),
          ),
        ),
      ),
    );

    final size = tester.getSize(find.byType(MinimumTapTarget));
    expect(size.width, greaterThanOrEqualTo(44));
    expect(size.height, greaterThanOrEqualTo(44));
  });

  testWidgets('MinimumTapTarget exposes Semantics label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: MinimumTapTarget(
              semanticsLabel: 'open menu',
              child: const Icon(Icons.menu, size: 24),
            ),
          ),
        ),
      ),
    );

    expect(find.bySemanticsLabel('open menu'), findsOneWidget);
  });

  testWidgets('does not shrink children larger than minSize', (tester) async {
    const bigChild = SizedBox(width: 100, height: 60);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: MinimumTapTarget(child: bigChild)),
      ),
    );
    final size = tester.getSize(find.byType(MinimumTapTarget));
    expect(size.width, 100);
    expect(size.height, 60);
  });

  testWidgets('custom minSize is honored', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MinimumTapTarget(
            minSize: 60,
            child: SizedBox(width: 10, height: 10),
          ),
        ),
      ),
    );
    final size = tester.getSize(find.byType(MinimumTapTarget));
    expect(size.width, greaterThanOrEqualTo(60));
    expect(size.height, greaterThanOrEqualTo(60));
  });
}
