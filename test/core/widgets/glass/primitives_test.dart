import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';

import 'glass_test_app.dart';

Color? _fill(WidgetTester tester, Finder of) {
  final deco = tester
      .widgetList<DecoratedBox>(
        find.descendant(of: of, matching: find.byType(DecoratedBox)),
      )
      .map((d) => d.decoration)
      .whereType<BoxDecoration>()
      .firstWhere((d) => d.color != null);
  return deco.color;
}

void main() {
  setUp(disableGoogleFontsInTests);
  final g = glassOf();

  testWidgets('HButton small is 40 high (44 tap target) and full stretches', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      Column(
        children: [
          HButton(
            key: const Key('s'),
            small: true,
            label: 'Hi',
            onPressed: () {},
          ),
          HButton(key: const Key('n'), label: 'Hi', onPressed: () {}),
          HButton(
            key: const Key('f'),
            full: true,
            label: 'Hi',
            onPressed: () {},
          ),
        ],
      ),
    );
    // Wave 12: the 40 px pill sits in a 44 px tap target.
    expect(tester.getSize(find.byKey(const Key('s'))).height, 44);
    expect(
      tester
          .getSize(
            find.descendant(
              of: find.byKey(const Key('s')),
              matching: find.byType(GlassSurface),
            ),
          )
          .height,
      40,
    );
    expect(tester.getSize(find.byKey(const Key('n'))).height, 50);
    expect(tester.getSize(find.byKey(const Key('f'))).width, 390);
    expect(tester.getSize(find.byKey(const Key('n'))).width, lessThan(200));
  });

  testWidgets('HButton kinds paint their fill and onPressed fires', (
    tester,
  ) async {
    var taps = 0;
    await pumpGlass(
      tester,
      Column(
        children: [
          HButton(key: const Key('p'), label: 'P', onPressed: () => taps++),
          HButton.danger(key: const Key('d'), label: 'D', onPressed: () {}),
          HButton.tonal(key: const Key('t'), label: 'T', onPressed: () {}),
        ],
      ),
    );
    expect(_fill(tester, find.byKey(const Key('p'))), g.accent);
    expect(_fill(tester, find.byKey(const Key('d'))), g.danger.bg);
    expect(_fill(tester, find.byKey(const Key('t'))), g.accentSoft);
    await tester.tap(find.text('P'));
    expect(taps, 1);
  });

  testWidgets('HButton loading shows a spinner, ignores taps, keeps its size', (
    tester,
  ) async {
    var taps = 0;
    Widget column({required bool loading}) => Column(
      children: [
        HButton(
          key: const Key('icon'),
          icon: Icons.check_rounded,
          label: 'Save',
          loading: loading,
          onPressed: () => taps++,
        ),
        HButton.ghost(
          key: const Key('plain'),
          label: 'Upload',
          loading: loading,
          onPressed: () => taps++,
        ),
      ],
    );

    await pumpGlass(tester, column(loading: false));
    final iconSize = tester.getSize(find.byKey(const Key('icon')));
    final plainSize = tester.getSize(find.byKey(const Key('plain')));
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await pumpGlass(tester, column(loading: true));
    // One spinner per button; the icon one replaces the icon.
    expect(find.byType(CircularProgressIndicator), findsNWidgets(2));
    expect(find.byIcon(Icons.check_rounded), findsNothing);
    expect(find.text('Save'), findsOneWidget);
    expect(tester.getSize(find.byKey(const Key('icon'))), iconSize);
    expect(tester.getSize(find.byKey(const Key('plain'))), plainSize);
    await tester.tap(find.text('Save'));
    await tester.tap(find.text('Upload'));
    expect(taps, 0);
    // Not dimmed like a disabled button.
    final opacity = tester.widget<Opacity>(
      find.descendant(
        of: find.byKey(const Key('icon')),
        matching: find.byType(Opacity),
      ),
    );
    expect(opacity.opacity, 1);
    final node = tester.getSemantics(find.byKey(const Key('icon')));
    expect(node.label, 'Save');
    expect(node.value, 'Loading...');
  });

  testWidgets('HButton loading without an icon never overlaps or shifts', (
    tester,
  ) async {
    Widget row({required bool loading}) => Column(
      children: [
        HButton(
          key: const Key('n'),
          label: 'Create',
          loading: loading,
          onPressed: () {},
        ),
        HButton.tonal(
          key: const Key('s'),
          small: true,
          label: 'Create',
          loading: loading,
          onPressed: () {},
        ),
        SizedBox(
          width: 300,
          child: Row(
            children: [
              Expanded(
                child: HButton.glass(
                  key: const Key('e'),
                  label: 'Create',
                  loading: loading,
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 10),
              HButton.ghost(label: 'Cancel', onPressed: () {}),
            ],
          ),
        ),
      ],
    );

    await pumpGlass(tester, row(loading: false));
    final before = {
      for (final k in ['n', 's', 'e'])
        k: (
          tester.getRect(find.byKey(Key(k))),
          tester.getCenter(
            find.descendant(
              of: find.byKey(Key(k)),
              matching: find.text('Create'),
            ),
          ),
        ),
    };

    await pumpGlass(tester, row(loading: true));
    for (final k in ['n', 's', 'e']) {
      final button = find.byKey(Key(k));
      expect(tester.getRect(button), before[k]!.$1, reason: k);
      final spinner = find.descendant(
        of: button,
        matching: find.byType(CircularProgressIndicator),
      );
      expect(spinner, findsOneWidget);
      // The label stays laid out where it was, but is not painted.
      final label = find.descendant(of: button, matching: find.text('Create'));
      expect(tester.getCenter(label), before[k]!.$2, reason: k);
      final hidden = tester.widget<Opacity>(
        find.ancestor(of: label, matching: find.byType(Opacity)).first,
      );
      expect(hidden.opacity, 0, reason: k);
      // The spinner is centred on the button, inside its bounds.
      expect(
        tester.getCenter(spinner).dx,
        closeTo(tester.getCenter(button).dx, 0.5),
        reason: k,
      );
      expect(
        tester.getRect(button).contains(tester.getRect(spinner).center),
        isTrue,
      );
    }
  });

  testWidgets(
    'HIconButton exposes tooltip/semantics label and shows badge dot',
    (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpGlass(
        tester,
        Row(
          children: [
            HIconButton(
              icon: Icons.notifications_rounded,
              label: 'Notifications',
              badge: true,
              onPressed: () {},
            ),
            HIconButton(
              icon: Icons.menu_rounded,
              label: 'Menu',
              onPressed: () {},
            ),
          ],
        ),
      );
      expect(find.byTooltip('Notifications'), findsOneWidget);
      expect(find.bySemanticsLabel('Notifications'), findsOneWidget);
      expect(find.byKey(const ValueKey('hIconButtonBadge')), findsOneWidget);
      expect(
        tester.getSize(find.byType(HIconButton).first),
        const Size(44, 44),
      );
      semantics.dispose();
    },
  );

  testWidgets('icon-only controls export a tap action to screen readers', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final hits = <String>[];
    await pumpGlass(
      tester,
      Column(
        children: [
          HIconButton(
            icon: Icons.menu_rounded,
            label: 'Open menu',
            onPressed: () => hits.add('menu'),
          ),
          HSeg<int>(
            value: 1,
            onChanged: (v) => hits.add('seg$v'),
            options: const [
              HSegOption(value: 1, icon: Icons.view_list, tooltip: 'List'),
              HSegOption(value: 2, icon: Icons.grid_view, tooltip: 'Grid'),
            ],
          ),
        ],
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Open menu')),
      matchesSemantics(
        label: 'Open menu',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('Open menu'));
    tester.semantics.tap(find.semantics.byLabel('Grid'));
    expect(hits, ['menu', 'seg2']);
    semantics.dispose();
  });

  testWidgets('HIconButton badgeCount shows the number', (tester) async {
    await pumpGlass(
      tester,
      HIconButton(
        icon: Icons.notifications_rounded,
        label: 'N',
        badgeCount: 3,
        onPressed: () {},
      ),
    );
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('HChip selected uses accent fill', (tester) async {
    await pumpGlass(
      tester,
      Row(
        children: [
          HChip(
            key: const Key('on'),
            label: 'On',
            selected: true,
            onTap: () {},
          ),
          HChip(key: const Key('off'), label: 'Off', onTap: () {}),
        ],
      ),
    );
    expect(_fill(tester, find.byKey(const Key('on'))), g.accent);
    expect(_fill(tester, find.byKey(const Key('off'))), isNot(g.accent));
    // Wave 12: the 40 px pill sits in a 44 px tap target.
    expect(tester.getSize(find.byKey(const Key('on'))).height, 44);
    expect(
      tester
          .getSize(
            find.descendant(
              of: find.byKey(const Key('on')),
              matching: find.byType(GlassSurface),
            ),
          )
          .height,
      40,
    );
  });

  testWidgets('HPill danger uses danger tone', (tester) async {
    await pumpGlass(
      tester,
      const HPill(label: 'Expired', tone: HTone.danger, icon: Icons.error),
    );
    final box = tester.widget<Container>(
      find.descendant(of: find.byType(HPill), matching: find.byType(Container)),
    );
    expect((box.decoration! as BoxDecoration).color, g.danger.bg);
    expect(tester.widget<Text>(find.text('Expired')).style!.color, g.danger.fg);
  });

  testWidgets('HField clear button empties text', (tester) async {
    final changes = <String>[];
    await pumpGlass(tester, HField(hint: 'Find', onChanged: changes.add));
    expect(find.byTooltip('Clear'), findsNothing);
    await tester.enterText(find.byType(TextField), 'drill');
    await tester.pump();
    await tester.tap(find.byTooltip('Clear'));
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );
    expect(changes.last, '');
    expect(find.byTooltip('Clear'), findsNothing);
  });

  testWidgets('HSeg calls onChanged with tapped value', (tester) async {
    int? picked;
    await pumpGlass(
      tester,
      HSeg<int>(
        value: 1,
        onChanged: (v) => picked = v,
        options: const [
          HSegOption(value: 1, label: 'List'),
          HSegOption(value: 2, icon: Icons.grid_view_rounded, tooltip: 'Grid'),
        ],
      ),
    );
    await tester.tap(find.byTooltip('Grid'));
    expect(picked, 2);
  });

  testWidgets('HToggle semantics is a switch with checked state', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var value = true;
    await pumpGlass(
      tester,
      StatefulBuilder(
        builder: (context, set) => HToggle(
          value: value,
          semanticLabel: 'Dark mode',
          onChanged: (v) => set(() => value = v),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(HToggle)),
      matchesSemantics(
        label: 'Dark mode',
        hasToggledState: true,
        isToggled: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    await tester.tap(find.byType(HToggle));
    await tester.pumpAndSettle();
    expect(value, isFalse);
    expect(tester.getSize(find.byType(AnimatedContainer)), const Size(54, 32));
    semantics.dispose();
  });

  testWidgets('HSlider reports value changes', (tester) async {
    double? v;
    await pumpGlass(
      tester,
      HSlider(
        label: 'Blur',
        value: 20,
        min: 0,
        max: 40,
        step: 1,
        format: (x) => '${x.round()} px',
        onChanged: (x) => v = x,
      ),
    );
    expect(find.text('20 px'), findsOneWidget);
    await tester.tapAt(
      tester.getTopLeft(find.byType(Slider)) + const Offset(4, 14),
    );
    expect(v, isNotNull);
  });

  testWidgets('HSlider reports the drag end once', (tester) async {
    final changes = <double>[];
    final ends = <double>[];
    await pumpGlass(
      tester,
      HSlider(
        label: 'Blur',
        value: 20,
        min: 0,
        max: 40,
        step: 1,
        onChanged: changes.add,
        onChangeEnd: ends.add,
      ),
    );
    final gesture = await tester.startGesture(
      tester.getTopLeft(find.byType(Slider)) + const Offset(4, 14),
    );
    await gesture.moveBy(const Offset(40, 0));
    await tester.pump();
    expect(changes, isNotEmpty);
    expect(ends, isEmpty);
    await gesture.up();
    await tester.pump();
    expect(ends, hasLength(1));
  });

  testWidgets('HStepper does not go below min', (tester) async {
    num value = 1;
    await pumpGlass(
      tester,
      StatefulBuilder(
        builder: (context, set) =>
            HStepper(value: value, onChanged: (v) => set(() => value = v)),
      ),
    );
    await tester.tap(find.byTooltip('Decrease quantity'));
    expect(value, 1);
    await tester.tap(find.byTooltip('Increase quantity'));
    await tester.pump();
    expect(value, 2);
    await tester.tap(find.byTooltip('Decrease quantity'));
    await tester.pump();
    await tester.tap(find.byTooltip('Decrease quantity'));
    expect(value, 1);
  });

  testWidgets('HRow tap fires and divider draws hair top border', (
    tester,
  ) async {
    var taps = 0;
    await pumpGlass(
      tester,
      HRow(title: const Text('Members'), divider: true, onTap: () => taps++),
    );
    await tester.tap(find.text('Members'));
    expect(taps, 1);
    final border = tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byType(HRow),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((d) => (d.decoration as BoxDecoration).border)
        .whereType<Border>()
        .single;
    expect(border.top.color, g.hair);
    expect(tester.getSize(find.byType(HRow)).height, greaterThanOrEqualTo(56));
  });

  testWidgets('HRow long title ellipsizes at largest text without overflow', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      HRow(
        leading: const HThumb(icon: Icons.chair, hue: 40),
        title: Text('Very long title ' * 12),
        subtitle: const Text('Subtitle'),
        trailing: const HPill(label: 'Expires soon', tone: HTone.warn),
      ),
      state: const AppearanceState(textSize: HoomiTextSize.xl),
      size: const Size(320, 640),
    );
    expect(tester.takeException(), isNull);
    final title = tester.widget<RichText>(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().startsWith('Very'),
      ),
    );
    expect(title.maxLines, 2);
    expect(title.overflow, TextOverflow.ellipsis);
  });

  testWidgets('HRow chevron mirrors in Arabic', (tester) async {
    await pumpGlass(
      tester,
      const HRow(title: Text('x'), trailing: Icon(Icons.chevron_right_rounded)),
      locale: const Locale('ar'),
    );
    final icon = find.byIcon(Icons.chevron_right_rounded);
    expect(tester.getTopLeft(icon).dx, lessThan(50));
  });

  testWidgets('HBar over 1 paints danger colour', (tester) async {
    await pumpGlass(
      tester,
      const Column(
        children: [
          HBar(key: Key('over'), value: 1.3),
          HBar(key: Key('half'), value: 0.5, hue: 150),
        ],
      ),
    );
    Color fillOf(Key k) => tester
        .widgetList<DecoratedBox>(
          find.descendant(
            of: find.byKey(k),
            matching: find.byType(DecoratedBox),
          ),
        )
        .map((d) => (d.decoration as BoxDecoration).color)
        .last!;
    expect(fillOf(const Key('over')), g.danger.fg);
    expect(fillOf(const Key('half')), isNot(g.danger.fg));
    final half = tester.getSize(
      find
          .descendant(
            of: find.byKey(const Key('half')),
            matching: find.byType(DecoratedBox),
          )
          .last,
    );
    expect(half.width, closeTo(195, 1));
  });

  testWidgets('GlassList inserts n-1 dividers', (tester) async {
    await pumpGlass(
      tester,
      const GlassList(
        children: [
          HRow(title: Text('a')),
          HRow(title: Text('b')),
          HRow(title: Text('c')),
        ],
      ),
    );
    expect(find.byType(Divider), findsNWidgets(2));
  });

  testWidgets('GlassScreen centres content at max 1120 on 1440 width', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      const GlassScreen(children: [SizedBox(key: Key('c'), height: 20)]),
      size: const Size(1440, 900),
      scroll: false,
    );
    final rect = tester.getRect(find.byKey(const Key('c')));
    expect(rect.width, 1120);
    expect(rect.left, 160);
    expect(find.byType(BackdropGroup), findsOneWidget);
  });

  testWidgets('GlassScreen uses 16 px phone gutters', (tester) async {
    await pumpGlass(
      tester,
      const GlassScreen(children: [SizedBox(key: Key('c'), height: 20)]),
      scroll: false,
    );
    expect(tester.getRect(find.byKey(const Key('c'))).left, 16);
  });

  testWidgets('GlassCard skips BackdropFilter when cardStyle is solid', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      const GlassCard(child: Text('solid')),
      state: const AppearanceState(cardStyle: HoomiCardStyle.solid),
    );
    expect(find.byType(BackdropFilter), findsNothing);
  });

  testWidgets('GlassCard blurs in glass style, not when blur is 0', (
    tester,
  ) async {
    await pumpGlass(tester, const GlassCard(child: Text('glass')));
    expect(find.byType(BackdropFilter), findsOneWidget);
    await pumpGlass(
      tester,
      const GlassCard(child: Text('glass')),
      state: const AppearanceState(blur: 0),
    );
    await tester.pumpAndSettle(); // MaterialApp animates theme changes.
    expect(find.byType(BackdropFilter), findsNothing);
  });

  testWidgets('GlassCard onTap fires and scales while pressed', (tester) async {
    var taps = 0;
    await pumpGlass(
      tester,
      GlassCard(onTap: () => taps++, child: const Text('tap')),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('tap')),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(
      tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale,
      0.96,
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('ModIcon radius follows glass radius like the prototype', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      const Row(
        children: [
          ModIcon(key: Key('m'), hue: 255, icon: Icons.inventory_2_rounded),
        ],
      ),
      state: const AppearanceState(radius: 10),
    );
    final box = tester.widget<Container>(
      find.descendant(
        of: find.byKey(const Key('m')),
        matching: find.byType(Container),
      ),
    );
    final r = (box.decoration! as BoxDecoration).borderRadius! as BorderRadius;
    // min(52 * 0.34, 10 * 52 / 52) = 10
    expect(r.topLeft.x, 10);
    expect(tester.getSize(find.byKey(const Key('m'))), const Size(52, 52));
  });

  testWidgets('HRing, MiniBars, HPlaceholder and titles render', (
    tester,
  ) async {
    await pumpGlass(
      tester,
      const Column(
        children: [
          HRing(value: 0.6, child: Text('60%')),
          MiniBars(
            values: [1, 2, 3],
            labels: ['a', 'b', 'c'],
            hue: 88,
            showValues: true,
          ),
          HPlaceholder(label: 'photo', height: 80),
          SecTitle(title: 'Rooms', actionLabel: 'See all'),
          BigTitle(title: 'Items', subtitle: '12 things'),
          HeroTitle(
            title: 'Drill',
            chips: [HPill(label: 'ok')],
          ),
        ],
      ),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(HRing)), const Size(170, 170));
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('Pressable does not scale under reduce-motion', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: glassTheme(),
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: Pressable(onTap: () {}, child: const Text('still')),
          ),
        ),
      ),
    );
    await tester.startGesture(tester.getCenter(find.text('still')));
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale, 1);
  });

  test('glass() tone helper maps every HTone', () {
    expect(g.tone(HTone.ok), g.ok);
    expect(g.tone(HTone.warn), g.warn);
    expect(g.tone(HTone.danger), g.danger);
    expect(g.tone(HTone.info), g.info);
  });
}
