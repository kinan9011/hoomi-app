import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import 'package:hoomi_app/core/routing/bottom_nav_destinations.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/features/shell/widgets/hoomi_bottom_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, AppearanceState state) {
  final theme = AppTheme.buildTheme(
    state: state,
    brightness: Brightness.light,
  );

  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    theme: theme,
    home: Builder(
      builder: (context) => Scaffold(
        bottomNavigationBar: child,
      ),
    ),
  );
}

void main() {
  setUp(() => disableGoogleFontsInTests());

  testWidgets('flat style does not paint the notched arch', (tester) async {
    const state = AppearanceState(bottomBarStyle: HoomiBottomBarStyle.flat);
    final theme = AppTheme.buildTheme(
      state: state,
      brightness: Brightness.light,
    );
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    await tester.pumpWidget(
      _wrap(
        HoomiBottomBar(
          selectedIndex: 0,
          onBranchSelected: (_) {},
          hoomiColors: theme.extension<HoomiColors>()!,
          l10n: l10n,
          style: HoomiBottomBarStyle.flat,
        ),
        state,
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byType(InkWell),
      findsNWidgets(bottomNavDestinations.length),
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter != null,
      ),
      findsNothing,
    );
  });

  testWidgets(
    'liquidGlass style wraps the bar and the active tab in LiquidGlassLens',
    (tester) async {
      const state = AppearanceState(
        bottomBarStyle: HoomiBottomBarStyle.liquidGlass,
      );
      final theme = AppTheme.buildTheme(
        state: state,
        brightness: Brightness.light,
      );
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));

      await tester.pumpWidget(
        _wrap(
          HoomiBottomBar(
            selectedIndex: 0,
            onBranchSelected: (_) {},
            hoomiColors: theme.extension<HoomiColors>()!,
            l10n: l10n,
            style: HoomiBottomBarStyle.liquidGlass,
          ),
          state,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LiquidGlassLens), findsNWidgets(2));
    },
  );
}
