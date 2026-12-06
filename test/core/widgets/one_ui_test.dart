import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/core/widgets/fold_aware_pane.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';

void main() {
  Widget app(Widget child, {MediaQueryData? mediaQuery}) {
    return MaterialApp(
      home: MediaQuery(
        data: mediaQuery ?? const MediaQueryData(size: Size(400, 800)),
        child: Scaffold(body: child),
      ),
    );
  }

  testWidgets('responsive content keeps the 24 dp compact safe margin', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(400, 800)
      ..devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    await tester.pumpWidget(
      app(
        const HoomiOneUiResponsiveContent(
          child: SizedBox(
            key: ValueKey('content'),
            width: double.infinity,
            height: 40,
          ),
        ),
      ),
    );

    expect(tester.getTopLeft(find.byKey(const ValueKey('content'))).dx, 24);
  });

  testWidgets('responsive content uses the One UI landscape ratio', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1200, 800)
      ..devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    await tester.pumpWidget(
      app(
        const HoomiOneUiResponsiveContent(
          child: SizedBox(
            key: ValueKey('content'),
            width: double.infinity,
            height: 40,
          ),
        ),
        mediaQuery: const MediaQueryData(size: Size(1200, 800)),
      ),
    );

    expect(tester.getSize(find.byKey(const ValueKey('content'))).width, 900);
  });

  testWidgets('inline error stacks actions for large text', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      app(
        HoomiInlineErrorBanner(
          message: 'Cached content could not refresh',
          retryLabel: 'Retry',
          onRetry: () => retries++,
        ),
        mediaQuery: const MediaQueryData(
          size: Size(400, 800),
          textScaler: TextScaler.linear(2),
        ),
      ),
    );

    expect(find.byType(Column), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retries, 1);
  });

  testWidgets('view toggle exposes shared 48 dp controls', (tester) async {
    var selected = 0;
    await tester.pumpWidget(
      app(
        Center(
          child: HoomiViewToggle<int>(
            options: const [
              HoomiViewOption(value: 0, icon: Icons.list, label: 'List'),
              HoomiViewOption(value: 1, icon: Icons.grid_view, label: 'Grid'),
            ],
            selected: selected,
            showLabels: true,
            onChanged: (value) => selected = value,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Grid'));
    expect(selected, 1);
    expect(tester.getSize(find.text('Grid')).height, lessThanOrEqualTo(48));
  });

  testWidgets('fold-aware pane avoids a vertical hinge', (tester) async {
    tester.view
      ..physicalSize = const Size(1000, 800)
      ..devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    const hinge = DisplayFeature(
      bounds: Rect.fromLTWH(490, 0, 20, 800),
      type: DisplayFeatureType.hinge,
      state: DisplayFeatureState.postureFlat,
    );
    await tester.pumpWidget(
      app(
        const HoomiFoldAwarePane(
          child: ColoredBox(key: ValueKey('pane'), color: Colors.blue),
        ),
        mediaQuery: const MediaQueryData(
          size: Size(1000, 800),
          displayFeatures: [hinge],
        ),
      ),
    );

    final pane = tester.getRect(find.byKey(const ValueKey('pane')));
    expect(pane.width, 490);
    expect(pane.right, lessThanOrEqualTo(hinge.bounds.left));
  });

  testWidgets('submit bar stacks its buttons when the cancel slot is narrow', (
    tester,
  ) async {
    Future<void> pumpAt(double width, double scale) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: Size(width, 800),
              textScaler: TextScaler.linear(scale),
            ),
            child: Scaffold(
              bottomNavigationBar: HoomiOneUiSubmitBar(
                isSubmitting: false,
                submitLabel: 'Save',
                cancelLabel: 'Abbrechen',
                onCancel: () {},
                onSubmit: () {},
              ),
            ),
          ),
        ),
      );
    }

    addTearDown(tester.view.reset);
    Rect rectOf(String label) => tester.getRect(find.text(label));

    await pumpAt(400, 1);
    // Centres, not tops: a label that does not fit the slot (the square
    // test font) wraps to two lines since Wave 12 instead of being cut.
    expect(
      rectOf('Abbrechen').center.dy,
      rectOf('Save').center.dy,
      reason: 'one row',
    );

    for (final (width, scale) in [(320.0, 1.0), (400.0, 2.0)]) {
      await pumpAt(width, scale);
      expect(tester.takeException(), isNull);
      expect(
        rectOf('Abbrechen').top,
        greaterThan(rectOf('Save').bottom),
        reason: 'stacked at ${width}dp x$scale',
      );
    }
  });
}
