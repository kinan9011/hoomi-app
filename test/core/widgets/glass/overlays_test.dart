import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'glass_test_app.dart';

Widget _opener({bool tall = false, ValueChanged<Object?>? onResult}) => Builder(
  builder: (context) => TextButton(
    onPressed: () async {
      final r = await showGlassSheet<String>(
        context,
        title: 'Add reading',
        tall: tall,
        builder: (context) => const Text('sheet body'),
      );
      onResult?.call(r);
    },
    child: const Text('open'),
  ),
);

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('showGlassSheet is a bottom sheet under 600 width', (
    tester,
  ) async {
    await pumpGlass(tester, _opener(), size: const Size(390, 844));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('Add reading'), findsOneWidget);
    expect(find.text('sheet body'), findsOneWidget);
    // Handle bar + max 84 % height.
    final sheet = tester.getRect(find.byType(BottomSheet));
    expect(sheet.bottom, 844);
    expect(sheet.height, lessThanOrEqualTo(844 * 0.84));
  });

  testWidgets('showGlassSheet is a dialog at 1200', (tester) async {
    await pumpGlass(tester, _opener(), size: const Size(1200, 900));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    expect(
      tester
          .getSize(
            find
                .descendant(
                  of: find.byType(Dialog),
                  matching: find.byType(BackdropFilter),
                )
                .first,
          )
          .width,
      560,
    );
  });

  for (final (name, size) in [
    ('sheet', const Size(390, 844)),
    ('dialog', const Size(1200, 900)),
  ]) {
    testWidgets('showGlassSheet dismissible=false blocks close and barrier '
        '($name)', (tester) async {
      final ok = ValueNotifier<bool>(false);
      addTearDown(ok.dispose);
      await pumpGlass(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showGlassSheet<void>(
              context,
              title: 'Busy',
              dismissible: ok,
              builder: (_) => const Text('sheet body'),
            ),
            child: const Text('open'),
          ),
        ),
        size: size,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // Close button is disabled, the barrier does nothing.
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('sheet body'), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.text('sheet body'), findsOneWidget);

      // Flipping the value re-enables closing without reopening.
      ok.value = true;
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('sheet body'), findsNothing);
    });
  }

  testWidgets('tall sheet is at least 70 % high', (tester) async {
    await pumpGlass(tester, _opener(tall: true), size: const Size(390, 844));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(
      tester.getSize(find.byType(BottomSheet)).height,
      greaterThanOrEqualTo(844 * 0.7 - 1),
    );
  });

  testWidgets('sheet close button pops', (tester) async {
    Object? result = 'unset';
    await pumpGlass(tester, _opener(onResult: (r) => result = r));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('sheet body'), findsNothing);
    expect(result, isNull);
  });

  testWidgets('showHToast shows message', (tester) async {
    await pumpGlass(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => showHToast(context, 'Saved'),
          child: const Text('toast'),
        ),
      ),
    );
    await tester.tap(find.text('toast'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Saved'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('HFacts renders "—" for null value', (tester) async {
    await pumpGlass(
      tester,
      const HFacts(
        facts: [
          HFact(label: 'Best before', value: '12 Oct', icon: Icons.event),
          HFact(label: 'Opened', value: null, icon: Icons.lock_open),
          HFact(label: 'Where', value: '', icon: Icons.place),
        ],
      ),
    );
    expect(find.text('12 Oct'), findsOneWidget);
    expect(find.text('—'), findsNWidgets(2));
  });

  testWidgets('DetailLayout is two columns at 1440 and one column at 400', (
    tester,
  ) async {
    Widget layout() => const DetailLayout(
      hero: SizedBox(key: Key('hero'), height: 100),
      body: [SizedBox(key: Key('body'), height: 50)],
    );
    await pumpGlass(tester, layout(), size: const Size(1440, 900));
    var hero = tester.getRect(find.byKey(const Key('hero')));
    var body = tester.getRect(find.byKey(const Key('body')));
    expect(hero.width, 400);
    expect(body.left, hero.right + 32);

    await pumpGlass(tester, layout(), size: const Size(400, 800));
    hero = tester.getRect(find.byKey(const Key('hero')));
    body = tester.getRect(find.byKey(const Key('body')));
    expect(hero.width, 400);
    expect(body.top, greaterThanOrEqualTo(hero.bottom));
  });

  testWidgets('HBanner action and HActions fire', (tester) async {
    final hits = <String>[];
    await pumpGlass(
      tester,
      Column(
        children: [
          HBanner(
            tone: HTone.warn,
            icon: Icons.warning_rounded,
            title: 'Expires soon',
            subtitle: 'Use it this week',
            actionLabel: 'Move',
            onAction: () => hits.add('banner'),
          ),
          HActions(
            actions: [
              HAction(
                label: 'Use',
                icon: Icons.restaurant,
                onTap: () => hits.add('use'),
              ),
              HAction(
                label: 'Move',
                icon: Icons.swap_horiz,
                onTap: () => hits.add('move'),
              ),
            ],
          ),
        ],
      ),
    );
    await tester.tap(find.widgetWithText(HButton, 'Move'));
    await tester.tap(find.text('Use'));
    expect(hits, ['banner', 'use']);
  });

  testWidgets('HeroBox, HHistory and HSteps render', (tester) async {
    var photo = 0;
    await pumpGlass(
      tester,
      Column(
        children: [
          HeroBox(
            hue: 135,
            icon: Icons.kitchen,
            photoLabel: 'Add photo',
            onPhoto: () => photo++,
          ),
          const HHistory(
            rows: [
              HHistoryRow(icon: Icons.add, title: 'Added', subtitle: 'Today'),
              HHistoryRow(icon: Icons.edit, title: 'Edited'),
            ],
          ),
          const HSteps(steps: ['Boil water', 'Add pasta']),
        ],
      ),
    );
    await tester.tap(find.text('Add photo'));
    expect(photo, 1);
    expect(find.text('2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('DetailScreen shows back and actions', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: glassTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => DetailScreen(
                  actions: [
                    HIconButton(
                      icon: Icons.more_horiz_rounded,
                      label: 'More options',
                      onPressed: () {},
                    ),
                  ],
                  child: const DetailLayout(
                    hero: HeroBox(hue: 40, icon: Icons.chair),
                    body: [SecTitle(title: 'Details')],
                  ),
                ),
              ),
            ),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('More options'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsNothing);
  });
}
