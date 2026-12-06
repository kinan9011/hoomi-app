// ignore_for_file: non_const_argument_for_const_parameter -- the RTL test builds a non-const IconData copy on purpose.
// Wave 12 / Task 12.2: RTL + long strings + large text. Every key screen
// (Home, Items list, Item detail, Pantry, Money hub, Look & feel and the
// shell's bottom bar / drawer / desk sidebar) under Arabic and German, with
// a 1.3 system text scale on top of Look & feel "Largest" text, at a
// 360×780 phone and a 1440×900 desktop: no overflow or other exception,
// Arabic lays out right-to-left with mirrored chevrons, and the drawer
// slides in from the right.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_drawer.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../helpers/fake_network_image_http.dart';
import 'redesign_screens.dart';

/// Screens whose fixtures render at least one forward chevron/arrow
/// (Pantry and the shell chrome have none: the drawer's expand chevrons are
/// `expand_more`, which is not directional).
final kScreensWithArrows = {
  homeScreen,
  itemsListScreen,
  itemDetailScreen,
  moneyHubScreen,
  lookAndFeelScreen,
};

/// Material glyphs that point along the reading direction. Flutter marks
/// them `matchTextDirection`, so they mirror in RTL by themselves; a copy
/// built by hand (`IconData(…)` without the flag) or a manual flip would
/// break that.
final _directional = <IconData>[
  Icons.chevron_right,
  Icons.chevron_left,
  Icons.chevron_right_rounded,
  Icons.chevron_left_rounded,
  Icons.arrow_forward,
  Icons.arrow_back,
  Icons.arrow_forward_rounded,
  Icons.arrow_back_rounded,
  Icons.arrow_forward_ios,
  Icons.arrow_back_ios,
  Icons.arrow_forward_ios_rounded,
  Icons.arrow_back_ios_new_rounded,
  Icons.keyboard_arrow_right,
  Icons.keyboard_arrow_left,
  Icons.keyboard_arrow_right_rounded,
  Icons.keyboard_arrow_left_rounded,
  Icons.navigate_next,
  Icons.navigate_before,
];

bool _isDirectional(IconData? icon) =>
    icon != null &&
    _directional.any(
      (d) => d.codePoint == icon.codePoint && d.fontFamily == icon.fontFamily,
    );

/// Checks every arrow/chevron glyph on screen and returns how many it saw.
///
/// The flag: the glyph is `matchTextDirection` (a hand-made `IconData`
/// without it never mirrors). The rendered orientation: the glyph's paint
/// transform must point it forward, i.e. mirrored (x axis reversed) exactly
/// when the text runs right-to-left. A hand-made flip (`Transform.flip`,
/// `scaleX(-1)`, `RotatedBox(quarterTurns: 2)`) around a self-mirroring
/// glyph points it backwards and fails. Glyphs turned ~90° (an expanded
/// group's chevron) are checked by handedness instead: mirrored iff RTL.
({int seen, List<String> problems}) _arrowProblems(
  WidgetTester tester, {
  required bool rtl,
}) {
  var seen = 0;
  final problems = <String>[];
  for (final e in find.byType(Icon).evaluate()) {
    final icon = (e.widget as Icon).icon;
    if (!_isDirectional(icon)) continue;
    seen++;
    final at = '$icon at ${tester.getRect(find.byWidget(e.widget))}';
    if (!icon!.matchTextDirection) problems.add('no matchTextDirection: $at');
    RenderBox? glyph;
    void visit(Element child) {
      if (child.widget is RichText) {
        glyph = child.renderObject! as RenderBox;
      } else {
        child.visitChildren(visit);
      }
    }

    e.visitChildren(visit);
    final m = glyph!.getTransformTo(null).storage;
    final xx = m[0], xy = m[1], yx = m[4], yy = m[5];
    final det = xx * yy - xy * yx;
    if (det.abs() < 1e-6) continue; // scaled to nothing (mid-animation)
    // Mostly unrotated: is the x axis reversed? ~90° turned: handedness.
    final mirrored = xx.abs() > 0.5 * math.sqrt(det.abs()) ? xx < 0 : det < 0;
    if (mirrored != rtl) {
      problems.add(
        '${mirrored ? '' : 'not '}mirrored in '
        '${rtl ? 'RTL' : 'LTR'}: $at',
      );
    }
  }
  return (seen: seen, problems: problems);
}

/// Expects no [_arrowProblems]; returns how many glyphs were seen.
int _checkArrows(WidgetTester tester, {required bool rtl}) {
  final r = _arrowProblems(tester, rtl: rtl);
  expect(r.problems, isEmpty);
  return r.seen;
}

const _locales = [Locale('ar'), Locale('de')];
const _sizes = [kPhone, kDesk];
const _largest = AppearanceState(textSize: kLargest);

Future<void> _pumpLarge(
  WidgetTester tester,
  RedesignScreen screen, {
  required Locale locale,
  Size size = kPhone,
}) => pumpRedesign(
  tester,
  screen,
  size: size,
  locale: locale,
  textScale: 1.3,
  look: _largest,
);

void main() {
  setUpAll(() {
    registerRedesignFallbacks();
    PathProviderPlatform.instance = FakePathProviderPlatform();
  });
  setUp(disableGoogleFontsInTests);

  for (final screen in kRedesignScreens) {
    for (final locale in _locales) {
      for (final size in _sizes) {
        final label =
            '$screen ${locale.languageCode} 1.3×Largest '
            '${size.width.toInt()}×${size.height.toInt()}';
        testWidgets('$label: no overflow', (tester) async {
          await _pumpLarge(tester, screen, locale: locale, size: size);
          final rtl = locale.languageCode == 'ar';
          expect(
            Directionality.of(tester.element(find.byType(Scaffold).first)),
            rtl ? TextDirection.rtl : TextDirection.ltr,
          );
          // Lazy lists only build what is on screen: check every viewport.
          var arrows = 0;
          await scrollThrough(tester, () async {
            expect(tester.takeException(), isNull);
            arrows += _checkArrows(tester, rtl: rtl);
          });
          // Screens with forward chevrons must still show some (a screen
          // that lost them would otherwise pass silently).
          if (kScreensWithArrows.contains(screen)) {
            expect(arrows, greaterThan(0), reason: 'no chevron seen');
          }
          await unmountRedesign(tester);
        });
      }
    }
  }

  for (final locale in _locales) {
    final rtl = locale.languageCode == 'ar';
    testWidgets('drawer ${locale.languageCode} 1.3×Largest 360: '
        '${rtl ? 'slides in from the right' : 'from the left'}, no overflow', (
      tester,
    ) async {
      await _pumpLarge(tester, shellScreen, locale: locale);
      await tester.tap(find.text('open drawer'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      final rect = tester.getRect(find.byType(GlassDrawer));
      if (rtl) {
        expect(rect.right, kPhone.width);
        expect(rect.left, greaterThan(0));
      } else {
        expect(rect.left, 0);
        expect(rect.right, lessThan(kPhone.width));
      }
      // No count check: the drawer's only chevrons are `expand_more`.
      await scrollThrough(tester, () async {
        expect(tester.takeException(), isNull);
        _checkArrows(tester, rtl: rtl);
      });
      await unmountRedesign(tester);
    });
  }

  testWidgets('Arabic 360 px Largest: bottom bar labels fit, Home first', (
    tester,
  ) async {
    await _pumpLarge(tester, shellScreen, locale: const Locale('ar'));
    final l10n = lookupAppLocalizations(const Locale('ar'));
    final bar = find.byType(GlassBottomBar);
    final barRect = tester.getRect(bar);
    final labels = find.descendant(of: bar, matching: find.byType(Text));
    expect(labels, findsNWidgets(2 + kStressBarSlots.length));
    for (final e in labels.evaluate()) {
      final rect = tester.getRect(find.byWidget(e.widget));
      // Visible (not squeezed to nothing) and inside the bar.
      expect(rect.width, greaterThan(8), reason: '${e.widget}');
      expect(rect.height, greaterThan(8), reason: '${e.widget}');
      expect(barRect.contains(rect.center), isTrue, reason: '${e.widget}');
    }
    // RTL: Home at the start (right), More at the end (left).
    double x(String label) => tester
        .getCenter(find.descendant(of: bar, matching: find.text(label)))
        .dx;
    expect(x(l10n.home), greaterThan(x(l10n.more)));
    expect(tester.takeException(), isNull);
    await unmountRedesign(tester);
  });

  group('control: the arrow check catches mirroring mistakes', () {
    Future<List<String>> problems(
      WidgetTester tester,
      Widget icon,
      TextDirection dir,
    ) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: dir,
          child: Center(child: icon),
        ),
      );
      final r = _arrowProblems(tester, rtl: dir == TextDirection.rtl);
      expect(r.seen, 1);
      return r.problems;
    }

    const chevron = Icon(Icons.chevron_right_rounded);
    testWidgets('a Material chevron passes in RTL and LTR', (tester) async {
      expect(await problems(tester, chevron, TextDirection.rtl), isEmpty);
      expect(await problems(tester, chevron, TextDirection.ltr), isEmpty);
    });

    testWidgets('a hand flip around it fails', (tester) async {
      expect(
        await problems(
          tester,
          Transform.flip(flipX: true, child: chevron),
          TextDirection.rtl,
        ),
        isNotEmpty,
      );
      expect(
        await problems(
          tester,
          const RotatedBox(quarterTurns: 2, child: chevron),
          TextDirection.ltr,
        ),
        isNotEmpty,
      );
    });

    testWidgets('an expand chevron turned 90° is checked by handedness', (
      tester,
    ) async {
      const turned = RotatedBox(quarterTurns: 1, child: chevron);
      expect(await problems(tester, turned, TextDirection.rtl), isEmpty);
      expect(await problems(tester, turned, TextDirection.ltr), isEmpty);
    });

    testWidgets('a copy without matchTextDirection fails in RTL', (
      tester,
    ) async {
      final copy = Icon(
        IconData(
          Icons.chevron_right_rounded.codePoint,
          fontFamily: Icons.chevron_right_rounded.fontFamily,
        ),
      );
      expect(await problems(tester, copy, TextDirection.rtl), hasLength(2));
    });
  });
}
