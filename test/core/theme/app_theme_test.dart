import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';

ThemeData _theme([
  AppearanceState state = const AppearanceState(),
  Brightness b = Brightness.light,
]) => AppTheme.buildTheme(state: state, brightness: b);

Widget _app(Widget child, [ThemeData? theme]) => MaterialApp(
  theme: theme ?? _theme(),
  home: Scaffold(body: Center(child: child)),
);

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('FilledButton is a 50px stadium', (tester) async {
    await tester.pumpWidget(
      _app(FilledButton(onPressed: () {}, child: const Text('Save'))),
    );
    final size = tester.getSize(find.byType(FilledButton));
    expect(size.height, 50);
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byType(FilledButton),
        matching: find.byType(Material),
      ),
    );
    expect(material.shape, isA<StadiumBorder>());
    expect(material.color, _theme().extension<HoomiGlass>()!.accent);
  });

  testWidgets('selected ChoiceChip uses accent', (tester) async {
    final theme = _theme();
    final glass = theme.extension<HoomiGlass>()!;
    expect(
      theme.chipTheme.color!.resolve({WidgetState.selected}),
      glass.accent,
    );
    expect(theme.chipTheme.showCheckmark, isFalse);
    expect(theme.chipTheme.shape, isA<StadiumBorder>());
    await tester.pumpWidget(
      _app(
        ChoiceChip(
          label: const Text('Kitchen'),
          selected: true,
          onSelected: (_) {},
        ),
        theme,
      ),
    );
    final text = tester.widget<DefaultTextStyle>(
      find
          .ancestor(
            of: find.text('Kitchen'),
            matching: find.byType(DefaultTextStyle),
          )
          .first,
    );
    expect(text.style.color, glass.accentInk);
  });

  testWidgets('AppBar is transparent and flat', (tester) async {
    final theme = _theme();
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(appBar: AppBar(title: const Text('Items'))),
      ),
    );
    final material = tester.widget<Material>(
      find
          .descendant(of: find.byType(AppBar), matching: find.byType(Material))
          .first,
    );
    expect(material.color, Colors.transparent);
    expect(material.elevation, 0);
    expect(theme.appBarTheme.scrolledUnderElevation, 0);
    expect(theme.appBarTheme.centerTitle, isTrue);
  });

  test('titleMedium is 16 * scale', () {
    for (final size in [HoomiTextSize.standard, HoomiTextSize.xl]) {
      final t = _theme(AppearanceState(textSize: size)).textTheme;
      expect(t.titleMedium!.fontSize, 16 * size.scale, reason: size.name);
      expect(t.titleMedium!.fontWeight, FontWeight.w700);
    }
    final large = _theme(
      const AppearanceState(textSize: HoomiTextSize.large),
    ).textTheme;
    expect(large.displayLarge!.fontSize, closeTo(30 * 1.12, 0.05));
  });

  test('density shifts body and label sizes only', () {
    final cozy = _theme(
      const AppearanceState(density: HoomiDensity.cozy),
    ).textTheme;
    expect(cozy.bodyMedium!.fontSize, 16);
    expect(cozy.labelMedium!.fontSize, 15);
    expect(cozy.titleMedium!.fontSize, 16);
  });

  test('theme exposes HoomiGlass extension', () {
    final theme = _theme();
    expect(theme.extension<HoomiGlass>(), isNotNull);
    expect(theme.extension<HoomiColors>(), isNotNull);
    expect(theme.extension<HoomiTypography>(), isNotNull);
    expect(
      theme.extension<HoomiColors>()!.accent,
      theme.extension<HoomiGlass>()!.accent,
    );
  });

  test('dark theme card fill alpha follows opacity', () {
    final theme = _theme(const AppearanceState(opacity: 0.42), Brightness.dark);
    expect(theme.cardTheme.color!.a, closeTo(0.42, 0.01));
    expect(theme.brightness, Brightness.dark);
  });

  test('sheets and dialogs are opaque and follow radius', () {
    final theme = _theme(const AppearanceState(radius: 20));
    expect(theme.bottomSheetTheme.backgroundColor!.a, 1);
    expect(theme.dialogTheme.backgroundColor!.a, 1);
    expect(
      (theme.dialogTheme.shape! as RoundedRectangleBorder).borderRadius,
      BorderRadius.circular(26),
    );
  });

  test('custom accent hex is used as the exact accent', () {
    final theme = _theme(const AppearanceState(customAccentHex: '#E91E63'));
    expect(theme.colorScheme.primary.toARGB32(), 0xFFE91E63);
    expect(theme.extension<HoomiColors>()!.accent.toARGB32(), 0xFFE91E63);
  });

  testWidgets('Largest text + cozy density: buttons and chips fit 360px', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      child: const Text('Save changes'),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: [
                  for (final l in ['Kitchen', 'Living room', 'Garage'])
                    ChoiceChip(
                      label: Text(l),
                      selected: l == 'Garage',
                      onSelected: (_) {},
                    ),
                ],
              ),
            ],
          ),
        ),
        _theme(
          const AppearanceState(
            textSize: HoomiTextSize.xl,
            density: HoomiDensity.cozy,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
