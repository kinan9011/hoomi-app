// W2: every scaffold is transparent (the glass background is painted once
// behind the navigator), so mid-push the covered page used to show through
// the incoming one. The theme's page transitions fade the covered page out
// (Android, desktop) or clip it to the strip not yet covered (iOS, macOS).

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';

/// Product of the widget-level fades above [finder].
double _opacity(WidgetTester tester, Finder finder) {
  var o = 1.0;
  for (final e
      in find
          .ancestor(
            of: finder,
            matching: find.byWidgetPredicate(
              (w) => w is FadeTransition || w is Opacity,
            ),
          )
          .evaluate()) {
    final w = e.widget;
    o *= w is FadeTransition ? w.opacity.value : (w as Opacity).opacity;
  }
  return o;
}

Future<void> _pump(WidgetTester tester, ThemeData theme) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const Scaffold(body: Center(child: Text('second'))),
                ),
              ),
              child: const Text('first'),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  final theme = AppTheme.buildTheme(
    state: const AppearanceState(),
    brightness: Brightness.light,
  );

  test('scaffolds are transparent (the reason for the fade)', () {
    expect(theme.scaffoldBackgroundColor, Colors.transparent);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.linux]) {
    testWidgets('${platform.name}: covered page is faded out mid-push and '
        'back after pop', (tester) async {
      await _pump(tester, theme.copyWith(platform: platform));
      final duration =
          theme.pageTransitionsTheme.builders[platform]!.transitionDuration;

      await tester.tap(find.text('first'));
      await tester.pump();
      await tester.pump(duration * 0.5);
      expect(find.text('second'), findsOneWidget);
      expect(_opacity(tester, find.text('first')), lessThan(0.05));

      await tester.pumpAndSettle();
      Navigator.of(tester.element(find.text('second'))).pop();
      await tester.pumpAndSettle();
      expect(_opacity(tester, find.text('first')), 1);
    });
  }

  testWidgets('without the fade/clip, the covered page stays fully visible '
      'mid-push on desktop (Zoom) and iOS (Cupertino)', (tester) async {
    for (final platform in [TargetPlatform.linux, TargetPlatform.iOS]) {
      await _pump(
        tester,
        theme.copyWith(
          platform: platform,
          pageTransitionsTheme: const PageTransitionsTheme(),
        ),
      );
      await tester.tap(find.text('first'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(_opacity(tester, find.text('first')), 1, reason: platform.name);
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
    }
  });

  group('iOS: covered page clipped to the uncovered strip', () {
    final ios = theme.copyWith(platform: TargetPlatform.iOS);
    final duration = theme
        .pageTransitionsTheme
        .builders[TargetPlatform.iOS]!
        .transitionDuration;

    /// The covered page's visible rect, in global coordinates.
    Rect visibleBelow(WidgetTester tester) {
      final clip = tester.renderObject<RenderClipRect>(
        find
            .ancestor(
              of: find.text('first'),
              matching: find.byWidgetPredicate(
                (w) => w is ClipRect && w.clipper is CupertinoUncoveredClipper,
              ),
            )
            .first,
      );
      return clip.clipper!
          .getClip(clip.size)
          .shift(clip.localToGlobal(Offset.zero));
    }

    /// Leading (left, LTR) edge of the sliding top page.
    double topEdge(WidgetTester tester) => tester
        .getTopLeft(
          find.ancestor(
            of: find.text('second'),
            matching: find.byType(Scaffold),
          ),
        )
        .dx;

    void expectStripBesideTop(WidgetTester tester) {
      final strip = visibleBelow(tester);
      final edge = topEdge(tester);
      expect(edge, inExclusiveRange(10, 790));
      expect(strip.left, 0);
      expect(strip.right, closeTo(edge, 1));
      // Not faded: the strip shows the page below as is.
      expect(_opacity(tester, find.text('first')), 1);
    }

    testWidgets('mid-push', (tester) async {
      await _pump(tester, ios);
      await tester.tap(find.text('first'));
      await tester.pump();
      await tester.pump(duration * 0.3);
      expectStripBesideTop(tester);
      await tester.pumpAndSettle();
    });

    testWidgets('mid-swipe back, then the swipe pops', (tester) async {
      await _pump(tester, ios);
      await tester.tap(find.text('first'));
      await tester.pumpAndSettle();
      final gesture = await tester.startGesture(const Offset(5, 300));
      await gesture.moveBy(const Offset(300, 0));
      await tester.pump();
      expectStripBesideTop(tester);
      await gesture.moveBy(const Offset(300, 0));
      await tester.pump();
      expectStripBesideTop(tester);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(find.text('second'), findsNothing);
      expect(visibleBelow(tester).width, 800);
    });

    testWidgets('mid-pop (Back tap)', (tester) async {
      await _pump(tester, ios);
      await tester.tap(find.text('first'));
      await tester.pumpAndSettle();
      Navigator.of(tester.element(find.text('second'))).pop();
      await tester.pump();
      await tester.pump(duration * 0.3);
      expectStripBesideTop(tester);
      await tester.pumpAndSettle();
      expect(visibleBelow(tester).width, 800);
    });

    test('RTL keeps the strip at the right edge', () {
      final clipper = CupertinoUncoveredClipper(
        linear: const AlwaysStoppedAnimation(0.25),
        curved: const AlwaysStoppedAnimation(0.25),
        textDirection: TextDirection.rtl,
      );
      expect(
        clipper.getClip(const Size(800, 600)),
        const Rect.fromLTRB(200, 0, 800, 600),
      );
    });
  });
}
