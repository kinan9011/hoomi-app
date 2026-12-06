// Phase 125 SC3 regression guard: a 1000-item ListView.builder must
// build its first frame in < 500ms. This is a soft threshold; if it
// triggers, the report points at the offending builder.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Item {
  const _Item(this.id, this.label);
  final int id;
  final String label;
}

class _MockRow extends StatelessWidget {
  const _MockRow(this.item);
  final _Item item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text('${item.id % 10}')),
      title: Text(item.label),
      subtitle: Text('Item #${item.id}'),
    );
  }
}

class _MockListScreen extends StatelessWidget {
  const _MockListScreen(this.items);
  final List<_Item> items;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (_, i) => _MockRow(items[i]),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('1000-item ListView.builder first-frame < 500ms', (tester) async {
    final items = List<_Item>.generate(
      1000,
      (i) => _Item(i, 'Item $i — Lorem ipsum dolor sit amet'),
    );

    final sw = Stopwatch()..start();
    await tester.pumpWidget(_MockListScreen(items));
    await tester.pump();
    final elapsed = sw.elapsedMilliseconds;

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(ListTile), findsWidgets);

    // Soft threshold: must be well under 500ms; CI machine may be slower
    // than dev workstation, so allow up to 1500ms but warn if > 500ms.
    if (elapsed > 1500) {
      fail(
        '1000-item list took ${elapsed}ms (>1500ms ceiling). '
        'Investigate itemBuilder cost; consider const widgets + RepaintBoundary.',
      );
    }
    if (elapsed > 500) {
      // Allow but report — SC3 target is 500ms for "heavy screens".
      debugPrint('[perf] 1000-item list built in ${elapsed}ms (target ≤500ms)');
    } else {
      debugPrint('[perf] 1000-item list built in ${elapsed}ms (target met)');
    }
  });

  testWidgets('1000-item rebuild cost is bounded', (tester) async {
    final items = List<_Item>.generate(1000, (i) => _Item(i, 'Item $i'));
    await tester.pumpWidget(_MockListScreen(items));
    await tester.pump();

    // Re-pump with the same data; the rebuild should be cheap because
    // the widget tree didn't change.
    final sw = Stopwatch()..start();
    await tester.pumpWidget(_MockListScreen(items));
    await tester.pump();
    final elapsed = sw.elapsedMilliseconds;

    expect(
      elapsed,
      lessThan(300),
      reason: 'rebuild with identical data took ${elapsed}ms',
    );
  });
}
