// Wave 12 Task 12.4 regression guard: a scrollable with more than
// kGlassBlurBudget (24) glass cards drops the per-card BackdropFilter
// (GlassBlurBudget), so a 200-tile grid never stacks a backdrop pass per
// tile. Structural check only: headless tests cannot measure raster time,
// the real-device profiling of Task 12.4 Step 1 is still open.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';

class _GlassGrid extends StatelessWidget {
  const _GlassGrid(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return GlassBlurBudget(
      itemCount: count,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: count,
        itemBuilder: (context, i) => GlassCard(
          key: ValueKey('tile$i'),
          onTap: () {},
          child: Text('Tile $i'),
        ),
      ),
    );
  }
}

Future<void> _pump(WidgetTester tester, int count) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final theme = AppTheme.buildTheme(
    state: const AppearanceState(cardStyle: HoomiCardStyle.glass),
    brightness: Brightness.light,
  );
  // The premise: glass cards blur in this theme.
  expect(theme.extension<HoomiGlass>()!.cardBlur, greaterThan(0));
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Scaffold(
        backgroundColor: Colors.transparent,
        body: BackdropGroup(child: _GlassGrid(count)),
      ),
    ),
  );
}

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('200-card grid over the blur budget: no per-card filter', (
    tester,
  ) async {
    await _pump(tester, 200);
    expect(find.byType(GlassCard), findsWidgets);
    expect(find.byType(BackdropFilter), findsNothing);

    // Still none after scrolling deep into the lazily built grid.
    await tester.fling(find.byType(GridView), const Offset(0, -3000), 3000);
    await tester.pumpAndSettle();
    expect(find.byType(GlassCard), findsWidgets);
    expect(find.byType(BackdropFilter), findsNothing);
  });

  testWidgets('10-card grid within the budget: every card blurs', (
    tester,
  ) async {
    await _pump(tester, 10);
    final cards = find.byType(GlassCard).evaluate().length;
    expect(cards, 10);
    expect(find.byType(BackdropFilter), findsNWidgets(cards));
  });

  testWidgets('exactly at the budget still blurs', (tester) async {
    await _pump(tester, kGlassBlurBudget);
    expect(find.byType(BackdropFilter), findsWidgets);
  });
}
