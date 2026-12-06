import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'appearance_notifier.dart';
import 'hoomi_colors.dart';
import 'hoomi_glass.dart';
import 'hoomi_spacing.dart';
import 'hoomi_typography.dart';

/// Hoomi application theme.
///
/// Provides Material 3 [ThemeData] computed from the current [AppearanceState].
/// All downstream widgets consume design tokens via the [HoomiColors],
/// [HoomiTypography] and [HoomiGlass] [ThemeExtension]s attached to the
/// returned [ThemeData]; Material component themes are set from the same
/// tokens so unmigrated screens pick up the glass look.
///
/// Call [buildTheme] from [MaterialApp] with a [ref.watch(appearanceNotifierProvider)]
/// result to ensure immediate app-wide repaints on appearance changes.
class AppTheme {
  AppTheme._();

  /// Builds a complete [ThemeData] for the given [AppearanceState] and [brightness].
  ///
  /// Pure function — no side effects, no global state reads. Component values
  /// cite `hoomi-core.jsx` lines.
  static ThemeData buildTheme({
    required AppearanceState state,
    required Brightness brightness,
  }) {
    // 1. Tokens: glass recipe (custom accent applied there), and the legacy
    //    HoomiColors field set computed from the same hue.
    final glass = HoomiGlass.resolve(state, brightness);
    final colors = HoomiColors.forHue(
      glass.hue,
      brightness,
    ).copyWith(accent: glass.accent, accentInk: glass.accentInk);
    final dark = glass.dark;
    final scale = glass.textScale;
    double f(double n) => (n * scale * 10).round() / 10;

    // Translucent glass needs a backdrop blur to stay legible; until the
    // glass widgets (Wave 2) blur behind them, sheets/dialogs/menus use the
    // sheet tone composited onto the background.
    final cardFill = glass.card().color!;
    final opaqueCard = Color.alphaBlend(cardFill, colors.bg);
    final sheetColor = Color.alphaBlend(glass.sheet.color!, colors.bg);
    final cardBorder = (glass.card().border! as Border).top;

    // 2. ColorScheme, seeded from accent with token overrides.
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: colors.accent,
          brightness: brightness,
        ).copyWith(
          primary: colors.accent,
          onPrimary: colors.accentInk,
          primaryContainer: colors.accentSoft,
          onPrimaryContainer: glass.accentText,
          surface: colors.surface,
          onSurface: colors.ink,
          onSurfaceVariant: colors.inkSoft,
          surfaceContainerLowest: colors.surface,
          surfaceContainerLow: opaqueCard,
          surfaceContainer: opaqueCard,
          surfaceContainerHigh: Color.alphaBlend(glass.hair, opaqueCard),
          surfaceContainerHighest: Color.alphaBlend(glass.hair, opaqueCard),
          outline: colors.hairline,
          outlineVariant: colors.hairlineSoft,
          error: colors.danger,
          // The seed's onError was derived for the seed's own error tone, not
          // for [HoomiColors.danger]; pick whichever of black/white reads on it.
          onError: HoomiColors.readableOn(colors.danger),
          scrim: glass.scrim,
        );

    // 3. HoomiTypography semantic styles (density-shifted, text-size scaled).
    final typography = HoomiTypography(
      fontFamily: 'Plus Jakarta Sans',
      displayTitle: TextStyle(
        fontSize: f(28),
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.20,
      ),
      valueFigure: TextStyle(
        fontSize: f(13) + state.density.fontShift,
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.25,
      ),
      labelStrong: TextStyle(
        fontSize: f(13) + state.density.fontShift,
        fontWeight: FontWeight.w700,
        color: colors.ink,
        height: 1.40,
      ),
      mutedText: TextStyle(
        fontSize: f(11),
        fontWeight: FontWeight.w400,
        color: colors.inkMuted,
        height: 1.40,
      ),
    );

    // 4. Material TextTheme.
    final textTheme = HoomiTypography.buildTextTheme(
      brightness: brightness,
      fontShift: state.density.fontShift,
      scale: scale,
      inkColor: colors.ink,
      inkSoftColor: colors.inkSoft,
    );

    final r = glass.radius;
    const stadium = StadiumBorder();
    final buttonText = textTheme.labelLarge;
    // No fixed button padding: Material's default shrinks with the system
    // text scale, which keeps 2x-text labels on one line at 320dp.
    const buttonMinSize = Size(0, 50);

    WidgetStateProperty<Color?> selected(Color on, Color off) =>
        WidgetStateProperty.resolveWith((s) {
          final c = s.contains(WidgetState.selected) ? on : off;
          return s.contains(WidgetState.disabled)
              ? c.withValues(alpha: c.a * 0.38)
              : c;
        });

    // One state-resolved border (no enabled/focused overrides) so a field
    // that sets `border: InputBorder.none` stays borderless.
    final fieldShape = BorderRadius.circular(26);
    final fieldBorder = WidgetStateInputBorder.resolveWith((states) {
      final error = states.contains(WidgetState.error);
      final focused = states.contains(WidgetState.focused);
      return OutlineInputBorder(
        borderRadius: fieldShape,
        borderSide: BorderSide(
          color: error
              ? colors.danger
              : focused
              ? glass.accent
              : glass.hair,
          width: focused ? 1.5 : 1,
        ),
      );
    });

    // 5. Compose final ThemeData. extensions must NOT be const — values are
    //    runtime-computed.
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: textTheme,
      // GlassBackground (MaterialApp.builder) shows through every scaffold;
      // canvas (menus, drawers, Material canvas) stays the opaque bg.
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: colors.bg,
      pageTransitionsTheme: glassPageTransitions,
      extensions: [colors, typography, glass],

      // Buttons [178-192]
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: glass.accent,
          foregroundColor: glass.accentInk,
          minimumSize: buttonMinSize,
          shape: stadium,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: cardFill,
          foregroundColor: glass.ink,
          side: BorderSide(color: glass.rim),
          minimumSize: buttonMinSize,
          shape: stadium,
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: glass.accentText,
          shape: stadium,
          textStyle: buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: glass.accentSoft,
          foregroundColor: glass.accentText,
          elevation: 0,
          minimumSize: buttonMinSize,
          shape: stadium,
          textStyle: buttonText,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: glass.accent,
        foregroundColor: glass.accentInk,
        shape: stadium,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        extendedSizeConstraints: const BoxConstraints.tightFor(height: 54),
        extendedTextStyle: buttonText,
      ),

      // Chip [204-211]: accent when selected, card glass otherwise.
      chipTheme: ChipThemeData(
        shape: stadium,
        showCheckmark: false,
        color: selected(glass.accent, cardFill),
        side: WidgetStateBorderSide.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? const BorderSide(color: Colors.transparent)
              : cardBorder,
        ),
        labelStyle: textTheme.labelMedium?.copyWith(
          color: WidgetStateColor.resolveWith(
            (s) =>
                s.contains(WidgetState.selected) ? glass.accentInk : glass.ink,
          ),
        ),
        iconTheme: IconThemeData(color: glass.ink, size: 18),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      ),

      // Segmented control [239-250]
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          backgroundColor: glass.field,
          foregroundColor: glass.ink,
          selectedBackgroundColor: glass.accent,
          selectedForegroundColor: glass.accentInk,
          side: BorderSide(color: glass.hair),
          minimumSize: const Size(0, 42),
          shape: stadium,
          textStyle: textTheme.labelLarge?.copyWith(fontSize: f(13.5)),
        ),
      ),

      // Toggle [230-237]
      switchTheme: SwitchThemeData(
        trackColor: selected(
          glass.accent,
          dark
              ? HoomiColors.oklch(1, 0, 0, 0.18)
              : HoomiColors.oklch(0.3, 0.02, 0, 0.16),
        ),
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),

      // Field [252-261]
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: glass.field,
        border: fieldBorder,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        prefixIconColor: glass.inkMuted,
        suffixIconColor: glass.inkMuted,
        hintStyle: TextStyle(color: glass.ink.withValues(alpha: 0.55)),
      ),

      // Sheet [400-410] / dialog [388-398]
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: sheetColor,
        modalBackgroundColor: sheetColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(r + 8)),
        ),
        // Not `showDragHandle: true` globally: many sheets draw their own
        // handle. Sheets that opt in get the design's 40×5 hair handle.
        dragHandleColor: glass.hair,
        dragHandleSize: const Size(40, 5),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: sheetColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(r + 6),
        ),
        titleTextStyle: textTheme.headlineSmall,
      ),

      // Top bar [319-340]
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: glass.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        // No title/icon styles here: theme values beat a bar's own
        // foregroundColor (image viewer draws white on black). The title
        // uses titleLarge tinted by foregroundColor; Wave 4's GlassTopBar
        // sets the design's 16/700.
      ),

      // Row [286-298]
      listTileTheme: ListTileThemeData(
        titleTextStyle: textTheme.titleMedium,
        subtitleTextStyle: textTheme.bodySmall,
        minVerticalPadding: state.density.rowPad,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        iconColor: glass.inkSoft,
      ),

      // Toast [455-458]
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: stadium,
        backgroundColor: dark
            ? HoomiColors.oklch(0.95, 0.01, 0)
            : HoomiColors.oklch(0.22, 0.02, 0),
        contentTextStyle: TextStyle(
          fontFamily: textTheme.bodyMedium?.fontFamily,
          fontSize: f(14.5),
          fontWeight: FontWeight.w700,
          color: dark ? const Color(0xFF111111) : Colors.white,
        ),
        actionTextColor: dark ? glass.accentDeep : glass.accentSoft,
      ),

      dividerTheme: DividerThemeData(color: glass.hair, thickness: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: glass.accent),
      sliderTheme: SliderThemeData(
        activeTrackColor: glass.accent,
        thumbColor: glass.accent,
        inactiveTrackColor: glass.hair,
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: glass.danger.fg,
        textColor: HoomiColors.readableOn(glass.danger.fg),
      ),
      tabBarTheme: TabBarThemeData(
        indicator: BoxDecoration(
          color: glass.accentSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: glass.accentText,
        unselectedLabelColor: glass.inkSoft,
        dividerColor: Colors.transparent,
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        indicatorColor: glass.accentSoft,
        selectedIconTheme: IconThemeData(color: glass.accentText),
        unselectedIconTheme: IconThemeData(color: glass.inkSoft),
        selectedLabelTextStyle: textTheme.labelMedium?.copyWith(
          color: glass.accentText,
          fontWeight: FontWeight.w800,
        ),
        unselectedLabelTextStyle: textTheme.labelMedium?.copyWith(
          color: glass.inkSoft,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: sheetColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: sheetColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(r + 6),
        ),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: sheetColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(r + 6),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: glass.ink,
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: TextStyle(color: colors.bg, fontSize: f(13)),
      ),
      cardTheme: CardThemeData(
        color: cardFill,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(r),
          side: cardBorder,
        ),
      ),
    );
  }
}

/// Page transitions for transparent scaffolds.
///
/// Every page is see-through (the glass background is painted once behind
/// the navigator), so during a push the covered page showed through the
/// incoming one (W2). Each platform keeps its usual transition (and iOS its
/// swipe back):
/// - iOS / macOS: the covered page is clipped to the strip the sliding top
///   page has not covered yet, so a swipe back still peeks at it.
/// - Android / desktop: the covered page fades out over the first 40 % of a
///   push (back in over the last 40 % of a pop), and the Zoom /
///   FadeForwards builders get a transparent background instead of painting
///   the opaque surface colour over the glass while they run.
// ponytail: Android drops the predictive-back preview builder. The app
// targets SDK 36, so Android 16+ uses predictive back by default, but that
// preview shrinks the top page and would expose the page below through the
// transparent scaffold; back gestures still pop, with FadeForwards.
const glassPageTransitions = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: CoveredPageFadeTransitionsBuilder(
      FadeForwardsPageTransitionsBuilder(backgroundColor: Colors.transparent),
    ),
    TargetPlatform.iOS: CupertinoUncoveredClipTransitionsBuilder(),
    TargetPlatform.macOS: CupertinoUncoveredClipTransitionsBuilder(),
    TargetPlatform.windows: CoveredPageFadeTransitionsBuilder(
      ZoomPageTransitionsBuilder(backgroundColor: Colors.transparent),
    ),
    TargetPlatform.linux: CoveredPageFadeTransitionsBuilder(
      ZoomPageTransitionsBuilder(backgroundColor: Colors.transparent),
    ),
    TargetPlatform.fuchsia: CoveredPageFadeTransitionsBuilder(
      ZoomPageTransitionsBuilder(backgroundColor: Colors.transparent),
    ),
  },
);

/// [inner]'s transition, plus a fade-out of the page while another page
/// covers it (driven by the secondary animation).
class CoveredPageFadeTransitionsBuilder extends PageTransitionsBuilder {
  const CoveredPageFadeTransitionsBuilder(this.inner);

  final PageTransitionsBuilder inner;

  static final Animatable<double> _coveredOpacity = Tween<double>(
    begin: 1,
    end: 0,
  ).chain(CurveTween(curve: const Interval(0, 0.4, curve: Curves.easeOut)));

  @override
  Duration get transitionDuration => inner.transitionDuration;

  @override
  Duration get reverseTransitionDuration => inner.reverseTransitionDuration;

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      inner.delegatedTransition;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(
    opacity: _coveredOpacity.animate(secondaryAnimation),
    child: inner.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    ),
  );
}

/// [CupertinoPageTransitionsBuilder], with the covered page clipped to the
/// strip the incoming page has not slid over yet (W2 without losing the
/// swipe-back peek).
class CupertinoUncoveredClipTransitionsBuilder extends PageTransitionsBuilder {
  const CupertinoUncoveredClipTransitionsBuilder();

  static const _inner = CupertinoPageTransitionsBuilder();

  @override
  Duration get transitionDuration => _inner.transitionDuration;

  @override
  Duration get reverseTransitionDuration => _inner.reverseTransitionDuration;

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      _inner.delegatedTransition;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => _UncoveredClip(
    secondary: secondaryAnimation,
    child: _inner.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    ),
  );
}

class _UncoveredClip extends StatefulWidget {
  const _UncoveredClip({required this.secondary, required this.child});

  final Animation<double> secondary;
  final Widget child;

  @override
  State<_UncoveredClip> createState() => _UncoveredClipState();
}

class _UncoveredClipState extends State<_UncoveredClip> {
  // The top page's slide curve (`CupertinoPageTransition`); it runs linear
  // while a back swipe is in progress.
  late CurvedAnimation _curved = _curve();

  CurvedAnimation _curve() => CurvedAnimation(
    parent: widget.secondary,
    curve: Curves.fastEaseInToSlowEaseOut,
    reverseCurve: Curves.fastEaseInToSlowEaseOut.flipped,
  );

  @override
  void didUpdateWidget(_UncoveredClip old) {
    super.didUpdateWidget(old);
    if (old.secondary != widget.secondary) {
      _curved.dispose();
      _curved = _curve();
    }
  }

  @override
  void dispose() {
    _curved.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gesture = Navigator.maybeOf(context)?.userGestureInProgressNotifier;
    return ClipRect(
      clipper: CupertinoUncoveredClipper(
        linear: widget.secondary,
        curved: _curved,
        gesture: gesture,
        textDirection: Directionality.of(context),
      ),
      child: widget.child,
    );
  }
}

/// The part of a covered page still visible beside the top page sliding in
/// from the end edge: `[0, W·(1 − t)]` in LTR, mirrored in RTL. `t` is the
/// top page's slide progress ([linear] during a back swipe, else [curved]).
class CupertinoUncoveredClipper extends CustomClipper<Rect> {
  CupertinoUncoveredClipper({
    required this.linear,
    required this.curved,
    required this.textDirection,
    this.gesture,
  }) : super(reclip: Listenable.merge([linear, curved, ?gesture]));

  final Animation<double> linear;
  final Animation<double> curved;
  final ValueListenable<bool>? gesture;
  final TextDirection textDirection;

  @override
  Rect getClip(Size size) {
    final t = (gesture?.value ?? false) ? linear.value : curved.value;
    final visible = size.width * (1 - t.clamp(0.0, 1.0));
    return textDirection == TextDirection.ltr
        ? Rect.fromLTWH(0, 0, visible, size.height)
        : Rect.fromLTRB(size.width - visible, 0, size.width, size.height);
  }

  @override
  bool shouldReclip(CupertinoUncoveredClipper old) =>
      old.linear != linear ||
      old.curved != curved ||
      old.gesture != gesture ||
      old.textDirection != textDirection;
}
