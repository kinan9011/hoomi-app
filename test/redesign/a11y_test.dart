// Wave 12 / Task 12.3: accessibility + reduce motion on the key screens.
//
// - Tap targets ≥ 44 px (`kHoomiTapTargetGuideline`, controller ruling R1:
//   the project floor, not Android's 48), labelled tap targets and text
//   contrast on Home, Items list, Item detail, Pantry, Money hub, Look &
//   feel and the shell (bottom bar / drawer / desk sidebar), at a phone and
//   a desktop size, through every viewport of each screen.
// - Contrast is measured over the opaque "plain" app background: the blob
//   background and glass cards are translucent layers whose pixels under a
//   glyph vary, so a screenshot-based ratio there measures the blur sample,
//   not the design tokens (those are pinned for every hue and both
//   brightnesses by test/core/theme/contrast_test.dart). Probe on the
//   default blob background (wave 12, S7): 1 of 16 cases failed — Money hub
//   360×780, the "Exchange Rates" tools row, 2.46 (< 3.0 for 16 px). The
//   guideline's two dominant colours in that merged row node were the pink
//   blob seen through the glass card and the row's magenta `HThumb` icon
//   tile; neither is the label's ink. To reproduce, set `_plain` to
//   `AppearanceState()`.
// - Guidelines run in light mode, en at 1×; dark mode relies on the token
//   test, RTL / large text on rtl_layout_test.dart.
// - Screen-reader states: bottom bar tab `selected`, Home edit mode's Move
//   earlier / Move later, HToggle toggled, HStepper value.
// - Reduce motion: no animation keeps running on Home (and its wiggle edit
//   mode), the scanner and Wardrobe under `disableAnimations`.

import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_overlay.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../core/widgets/glass/glass_test_app.dart';
import '../helpers/fake_network_image_http.dart';
import '../helpers/screen_matrix.dart' show kHoomiTapTargetGuideline;
import 'redesign_screens.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// Opaque app background (see the file comment).
const _plain = AppearanceState(bgStyle: HoomiBgStyle.plain);

Future<void> _guidelines(WidgetTester tester) async {
  await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}

SemanticsNode _node(WidgetTester tester, Finder f) => tester.getSemantics(f);

void main() {
  setUpAll(() {
    registerRedesignFallbacks();
    PathProviderPlatform.instance = FakePathProviderPlatform();
  });
  setUp(disableGoogleFontsInTests);

  group('guidelines: 44 px targets, labels, text contrast', () {
    for (final screen in kRedesignScreens) {
      for (final size in [kPhone, kDesk]) {
        testWidgets('$screen ${size.width.toInt()}×${size.height.toInt()}', (
          tester,
        ) async {
          final semantics = tester.ensureSemantics();
          await pumpRedesign(tester, screen, size: size, look: _plain);
          await scrollThrough(tester, () async {
            expect(tester.takeException(), isNull);
            await _guidelines(tester);
          });
          await unmountRedesign(tester);
          semantics.dispose();
        });
      }
    }

    testWidgets('shell drawer (phone)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpRedesign(tester, shellScreen, look: _plain);
      await tester.tap(find.text('open drawer'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await scrollThrough(tester, () async {
        expect(tester.takeException(), isNull);
        await _guidelines(tester);
      });
      await unmountRedesign(tester);
      semantics.dispose();
    });

    testWidgets('Home edit mode', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpRedesign(
        tester,
        homeScreen,
        look: _plain,
        disableAnimations: true,
      );
      await tester.tap(find.text(_l10n.edit));
      await tester.pumpAndSettle();
      await scrollThrough(tester, () async {
        expect(tester.takeException(), isNull);
        await _guidelines(tester);
      });
      await unmountRedesign(tester);
      semantics.dispose();
    });
  });

  group('controls: the guidelines do fail in this harness', () {
    testWidgets('a 30 px target', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpGlass(
        tester,
        Center(
          child: Semantics(
            button: true,
            label: 'tiny',
            onTap: () {},
            child: const SizedBox.square(dimension: 30),
          ),
        ),
        scroll: false,
      );
      await expectLater(tester, doesNotMeetGuideline(kHoomiTapTargetGuideline));
      semantics.dispose();
    });

    testWidgets('faint text on the plain background', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpRedesign(
        tester,
        RedesignScreen(
          'faint',
          () => const Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(
              child: Text(
                'faint',
                style: TextStyle(fontSize: 14, color: Color(0xFFD8D8D8)),
              ),
            ),
          ),
          () async => const [],
        ),
        look: _plain,
      );
      await expectLater(tester, doesNotMeetGuideline(textContrastGuideline));
      await unmountRedesign(tester);
      semantics.dispose();
    });
  });

  group('screen-reader states', () {
    testWidgets('bottom bar: only the current tab is selected', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpRedesign(tester, shellScreen);
      final bar = find.byType(GlassBottomBar);
      Tristate selected(String label) => _node(
        tester,
        find.descendant(of: bar, matching: find.bySemanticsLabel(label)),
      ).flagsCollection.isSelected;

      expect(selected(_l10n.home), Tristate.isTrue);
      for (final label in [
        for (final id in kStressBarSlots)
          HoomiModule.fromId(id)!.shortLabel(_l10n),
        _l10n.more,
      ]) {
        expect(selected(label), Tristate.isFalse, reason: label);
      }
      await unmountRedesign(tester);
      semantics.dispose();
    });

    testWidgets('Home edit mode: blocks offer Move earlier / Move later', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pumpRedesign(tester, homeScreen, disableAnimations: true);
      final container = ProviderScope.containerOf(
        tester.element(find.byType(DashboardScreen)),
      );
      List<String> order() => [
        for (final b in container.read(shellLayoutControllerProvider).home)
          b.id,
      ];
      final food = HoomiModule.food.shortLabel(_l10n);
      FinderBase<SemanticsNode> tile() => find.semantics.byLabel(food);
      SemanticsData data() => tile().evaluate().single.getSemanticsData();
      Set<String> actions() => {
        for (final id in data().customSemanticsActionIds ?? const <int>[])
          CustomSemanticsAction.getAction(id)!.label!,
      };

      // Out of edit mode a block is a plain button.
      expect(data().flagsCollection.isButton, isTrue);
      expect(actions(), isEmpty);

      await tester.tap(find.text(_l10n.edit));
      await tester.pumpAndSettle();
      // In edit mode: tap opens the block sheet, plus the two moves.
      expect(data().flagsCollection.isButton, isTrue);
      expect(data().hasAction(SemanticsAction.tap), isTrue);
      expect(actions(), {_l10n.homeMoveEarlier, _l10n.homeMoveLater});

      final before = order();
      final at = before.indexOf('food');
      final move = CustomSemanticsAction(label: _l10n.homeMoveLater);
      tester.semantics.performAction(
        tile(),
        SemanticsAction.customAction,
        args: CustomSemanticsAction.getIdentifier(move),
      );
      await tester.pumpAndSettle();
      expect(order().indexOf('food'), at + 1);

      // Every block has the moves; the first one can only move later.
      final movable = find.semantics
          .byPredicate(
            (n) =>
                n.getSemanticsData().customSemanticsActionIds?.isNotEmpty ??
                false,
          )
          .evaluate()
          .toList();
      expect(movable, hasLength(order().length));
      Set<String> labels(SemanticsNode n) => {
        for (final id in n.getSemanticsData().customSemanticsActionIds!)
          CustomSemanticsAction.getAction(id)!.label!,
      };
      expect(labels(movable.first), {_l10n.homeMoveLater});
      expect(labels(movable.last), {_l10n.homeMoveEarlier});

      // The block sheet keeps the same moves as buttons.
      await tester.tap(find.text(food));
      await tester.pumpAndSettle();
      for (final label in [_l10n.homeMoveEarlier, _l10n.homeMoveLater]) {
        final button = find.semantics.byLabel(label).evaluate().single;
        expect(button.flagsCollection.isButton, isTrue, reason: label);
        expect(
          button.getSemanticsData().hasAction(SemanticsAction.tap),
          isTrue,
          reason: label,
        );
      }
      expect(tester.takeException(), isNull);
      await unmountRedesign(tester);
      semantics.dispose();
    });

    testWidgets('HToggle announces its on/off state', (tester) async {
      final semantics = tester.ensureSemantics();
      var on = false;
      await pumpGlass(
        tester,
        StatefulBuilder(
          builder: (context, setState) => HToggle(
            semanticLabel: 'Hide amounts',
            value: on,
            onChanged: (v) => setState(() => on = v),
          ),
        ),
      );
      SemanticsData data() =>
          _node(tester, find.byType(HToggle)).getSemanticsData();
      expect(data().flagsCollection.isToggled, Tristate.isFalse);
      expect(data().hasAction(SemanticsAction.tap), isTrue);

      await tester.tap(find.byType(HToggle));
      await tester.pumpAndSettle();
      expect(data().flagsCollection.isToggled, Tristate.isTrue);
      semantics.dispose();
    });

    testWidgets('HStepper announces its value and can be adjusted', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      num value = 2;
      await pumpGlass(
        tester,
        StatefulBuilder(
          builder: (context, setState) => HStepper(
            value: value,
            unit: 'kg',
            onChanged: (v) => setState(() => value = v),
          ),
        ),
      );
      final node = find.semantics.byLabel(_l10n.quantity);
      SemanticsData data() => node.evaluate().single.getSemanticsData();
      expect(data().value, '2 kg');
      expect(data().increasedValue, '3 kg');
      expect(data().decreasedValue, '1 kg');

      tester.semantics.performAction(node, SemanticsAction.increase);
      await tester.pump();
      expect(value, 3);
      expect(data().value, '3 kg');

      tester.semantics.performAction(node, SemanticsAction.decrease);
      await tester.pump();
      tester.semantics.performAction(node, SemanticsAction.decrease);
      await tester.pump();
      expect(value, 1);
      // At the minimum the stepper can only go up.
      expect(data().hasAction(SemanticsAction.decrease), isFalse);
      expect(data().hasAction(SemanticsAction.increase), isTrue);
      // The − / + buttons stay reachable on their own.
      expect(find.bySemanticsLabel(_l10n.decreaseQuantityTooltip), findsOne);
      expect(find.bySemanticsLabel(_l10n.increaseQuantityTooltip), findsOne);
      semantics.dispose();
    });
  });

  group('reduce motion: no animation keeps running', () {
    // The blob background is on (it is the default) so its drift counts.
    for (final screen in [homeScreen, scannerScreen, wardrobeScreen]) {
      testWidgets('$screen', (tester) async {
        await pumpRedesign(tester, screen, disableAnimations: true);
        expect(tester.takeException(), isNull);
        if (screen == scannerScreen) {
          // The camera view is up and scanning, so the scanline would
          // sweep; under reduce motion it is not drawn at all.
          final frame = find.byType(ScanFrame);
          expect(frame, findsOneWidget);
          expect(tester.widget<ScanFrame>(frame).scanning, isTrue);
          expect(find.byKey(ScanFrame.scanlineKey), findsNothing);
        }
        expect(tester.hasRunningAnimations, isFalse);
        expect(tester.binding.transientCallbackCount, 0);
        await unmountRedesign(tester);
      });
    }

    testWidgets('Home wiggle edit mode', (tester) async {
      await pumpRedesign(tester, homeScreen, disableAnimations: true);
      await tester.tap(find.text(_l10n.edit));
      await tester.pumpAndSettle();
      expect(find.byType(Wiggle), findsWidgets);
      expect(tester.hasRunningAnimations, isFalse);
      expect(tester.binding.transientCallbackCount, 0);
      await unmountRedesign(tester);
    });

    // Controls: with motion allowed the scanline and the wiggle themselves
    // move, so the checks above can fail. The background is plain (no blob
    // drift), and the moving widget's own position is compared.
    const still = AppearanceState(bgStyle: HoomiBgStyle.plain);

    testWidgets('control: the scanner scanline sweeps with motion on', (
      tester,
    ) async {
      await pumpRedesign(tester, scannerScreen, look: still);
      final line = find.byKey(ScanFrame.scanlineKey);
      expect(line, findsOneWidget);
      final before = tester.getRect(line);
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.getRect(line), isNot(before));
      expect(tester.hasRunningAnimations, isTrue);
      await unmountRedesign(tester);
    });

    testWidgets('control: Home edit mode wiggles with motion on', (
      tester,
    ) async {
      await pumpRedesign(tester, homeScreen, look: still);
      await tester.tap(find.text(_l10n.edit));
      // Past the edit-mode transitions: only the wiggle can still move.
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      final tile = find
          .descendant(
            of: find.byType(Wiggle).at(1),
            matching: find.byType(Stack),
          )
          .first;
      final before = tester.getTopLeft(tile);
      await tester.pump(const Duration(milliseconds: 90));
      expect(tester.getTopLeft(tile), isNot(before));
      expect(tester.hasRunningAnimations, isTrue);
      await unmountRedesign(tester);
    });
  });
}
