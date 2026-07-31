import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

import '../../../core/routing/bottom_nav_destinations.dart';
import '../../../core/routing/app_router.dart' show Routes;
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// User-selectable bottom navigation bar for the compact breakpoint.
///
/// Dispatches rendering to one of three styles via [style]:
/// - [HoomiBottomBarStyle.notched]: hand-painted arch + scanner FAB.
/// - [HoomiBottomBarStyle.flat]: flat-topped bar + inline scanner FAB.
/// - [HoomiBottomBarStyle.liquidGlass]: notched shape wrapped in a glass lens.
class HoomiBottomBar extends StatelessWidget {
  const HoomiBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onBranchSelected,
    required this.hoomiColors,
    required this.l10n,
    required this.style,
    this.wrapActiveTabInGlass = false,
  });

  final int selectedIndex;
  final ValueChanged<int> onBranchSelected;
  final HoomiColors hoomiColors;
  final AppLocalizations l10n;
  final HoomiBottomBarStyle style;

  /// Internal: when true, the active tab item is wrapped in a per-item
  /// glass lens. Used only by the `liquidGlass` style; defaults to false.
  final bool wrapActiveTabInGlass;

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case HoomiBottomBarStyle.notched:
        return _buildNotched(context);
      case HoomiBottomBarStyle.flat:
        return _buildFlat(context);
      case HoomiBottomBarStyle.liquidGlass:
        return _buildLiquidGlass(context);
    }
  }

  Widget _buildNotched(BuildContext context) => _NotchedShell(
        selectedIndex: selectedIndex,
        onBranchSelected: onBranchSelected,
        hoomiColors: hoomiColors,
        l10n: l10n,
      );

  Widget _buildFlat(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: _NotchedShell._barHeight + bottomPadding,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: Container(color: hoomiColors.bgRaised)),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: bottomPadding,
            child: Material(
              type: MaterialType.transparency,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int i = 0; i < bottomNavDestinations.length; i++)
                    _buildTab(context, i, colorScheme),
                ],
              ),
            ),
          ),
          Positioned(
            top: -2,
            left: 0,
            right: 0,
            child: Center(
              child: Semantics(
                button: true,
                label: 'Scan QR Code',
                child: GestureDetector(
                  onTap: () => context.push(Routes.scan_),
                  child: Container(
                    width: _NotchedShell._buttonSize,
                    height: _NotchedShell._buttonSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [hoomiColors.accent, hoomiColors.accentDeep],
                      ),
                      border: Border.all(color: hoomiColors.bg, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: hoomiColors.accent.withValues(alpha: 0.5),
                          blurRadius: 18,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.qr_code_scanner_outlined,
                      color: hoomiColors.accentInk,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index, ColorScheme colorScheme) {
    final dest = bottomNavDestinations[index];
    final isSelected = selectedIndex == index;
    final color = isSelected
        ? hoomiColors.accent
        : colorScheme.onSurfaceVariant;

    final content = Semantics(
      selected: isSelected,
      label: dest.label(l10n),
      child: InkWell(
        onTap: () => onBranchSelected(index),
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Icon(dest.icon, color: color, size: 24),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(
                context,
              ).textTheme.labelSmall!.copyWith(color: color),
              child: Text(dest.label(l10n), overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      ),
    );

    final tab = wrapActiveTabInGlass && isSelected
        ? LiquidGlassLens(
            style: LiquidGlassStyle(
              shape: LiquidGlassShape.continuousRoundedRectangle(
                cornerRadius: 50.0,
                clipQuality: LiquidGlassClipQuality.roundedRectangle,
                borderColor: null,
                borderType: const OpticalBorder(),
                borderWidth: 1.0,
                lightColor: const Color(0xB2FFFFFF),
                lightDirection: 0.0,
                lightIntensity: 1.0,
                lightMode: LiquidGlassLightMode.edge,
              ),
              appearance: const LiquidGlassAppearance(
                color: Colors.transparent,
                blur: LiquidGlassBlur(),
                enableInnerRadiusTransparent: false,
                saturation: 1.0,
              ),
              refraction: const LiquidGlassRefraction(
                distortion: 0.25,
                chromaticAberration: 0.003,
                diagonalFlip: 0,
                distortionWidth: 30,
                magnification: 1,
                refractionMode: LiquidGlassRefractionMode.shapeRefraction,
                refractionType: null,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: content,
            ),
          )
        : content;

    return Expanded(child: tab);
  }

  Widget _buildLiquidGlass(BuildContext context) {
    return _wrapBarInGlass(
      child: _NotchedShell(
        selectedIndex: selectedIndex,
        onBranchSelected: onBranchSelected,
        hoomiColors: hoomiColors,
        l10n: l10n,
        wrapActiveTabInGlass: true,
      ),
    );
  }

  Widget _wrapBarInGlass({required Widget child}) {
    return LiquidGlassLens(
      style: LiquidGlassStyle(
        shape: LiquidGlassShape.continuousRoundedRectangle(
          cornerRadius: 50.0,
          clipQuality: LiquidGlassClipQuality.roundedRectangle,
          borderColor: null,
          borderType: const ClassicBorder(),
          borderWidth: 1.0,
          lightColor: const Color(0xB2FFFFFF),
          lightDirection: 0.0,
          lightIntensity: 1.0,
          lightMode: LiquidGlassLightMode.edge,
        ),
        appearance: const LiquidGlassAppearance(
          color: Colors.transparent,
          blur: LiquidGlassBlur(sigmaX: 4, sigmaY: 4),
          enableInnerRadiusTransparent: false,
          saturation: 1.0,
        ),
        refraction: const LiquidGlassRefraction(
          distortion: 0.25,
          chromaticAberration: 0.003,
          diagonalFlip: 0,
          distortionWidth: 30,
          magnification: 1,
          refractionMode: LiquidGlassRefractionMode.shapeRefraction,
          refractionType: null,
        ),
      ),
      child: child,
    );
  }
}

/// Internal shell that paints the notched bar, destinations, and scanner FAB.
/// Shared by [HoomiBottomBarStyle.notched] and (with a lens wrap)
/// [HoomiBottomBarStyle.liquidGlass]. Extends [HoomiBottomBar] to inherit
/// `_buildTab` and the destination-related fields; only the notched layout,
/// painter, and arch spacer live here.
class _NotchedShell extends HoomiBottomBar {
  const _NotchedShell({
    required super.selectedIndex,
    required super.onBranchSelected,
    required super.hoomiColors,
    required super.l10n,
    super.wrapActiveTabInGlass,
  }) : super(style: HoomiBottomBarStyle.notched);

  static const double _barHeight = 68.0;
  static const double _buttonSize = 50.0;
  static const double _archWidth = 80.0;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final colorScheme = Theme.of(context).colorScheme;

    // Dynamically split tabs to prevent RangeErrors if bottomNavDestinations changes
    final half = bottomNavDestinations.length ~/ 2;
    final leftTabs = <Widget>[];
    final rightTabs = <Widget>[];

    for (int i = 0; i < bottomNavDestinations.length; i++) {
      final tabWidget = _buildTab(context, i, colorScheme);
      if (i < half) {
        leftTabs.add(tabWidget);
      } else {
        rightTabs.add(tabWidget);
      }
    }

    return SizedBox(
      height: _barHeight + bottomPadding,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _HoomiBarPainter(
                barColor: hoomiColors.bgRaised,
                borderColor: hoomiColors.hairlineSoft,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: bottomPadding,
            child: Material(
              type: MaterialType.transparency,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...leftTabs,
                  _buildArchSpacer(context),
                  ...rightTabs,
                ],
              ),
            ),
          ),
          Positioned(
            top: -2,
            left: 0,
            right: 0,
            child: Center(
              child: Semantics(
                button: true,
                label: 'Scan QR Code', // You can localize this string if needed
                child: GestureDetector(
                  onTap: () => context.push(Routes.scan_),
                  child: Container(
                    width: _buttonSize,
                    height: _buttonSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [hoomiColors.accent, hoomiColors.accentDeep],
                      ),
                      border: Border.all(color: hoomiColors.bg, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: hoomiColors.accent.withValues(alpha: 0.5),
                          blurRadius: 18,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.qr_code_scanner_outlined,
                      color: hoomiColors.accentInk,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArchSpacer(BuildContext context) {
    return SizedBox(
      width: _archWidth,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Scan', // You can localize this string if needed
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: hoomiColors.accent),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _HoomiBarPainter extends CustomPainter {
  _HoomiBarPainter({required this.barColor, required this.borderColor})
    : _fillPaint = Paint()..color = barColor,
      _borderPaint = Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5;

  final Color barColor;
  final Color borderColor;

  // Cache Paint objects to avoid garbage collection overhead in the paint cycle
  final Paint _fillPaint;
  final Paint _borderPaint;

  static const double _archHalfWidth = 40.0;
  static const double _archDepth = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    const hw = _archHalfWidth;
    const depth = _archDepth;

    final fillPath = Path()
      ..moveTo(0, 0)
      ..lineTo(cx - hw, 0)
      ..cubicTo(cx - hw + 16, 0, cx - 4, depth, cx, depth)
      ..cubicTo(cx + 4, depth, cx + hw - 16, 0, cx + hw, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(fillPath, _fillPaint);

    final borderPath = Path()
      ..moveTo(0, 0)
      ..lineTo(cx - hw, 0)
      ..cubicTo(cx - hw + 16, 0, cx - 4, depth, cx, depth)
      ..cubicTo(cx + 4, depth, cx + hw - 16, 0, cx + hw, 0)
      ..lineTo(size.width, 0);

    canvas.drawPath(borderPath, _borderPaint);
  }

  @override
  bool shouldRepaint(_HoomiBarPainter old) =>
      old.barColor != barColor || old.borderColor != borderColor;
}