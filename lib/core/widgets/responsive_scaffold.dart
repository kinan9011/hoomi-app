import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'fold_aware_pane.dart';
import 'one_ui.dart';

/// A standard scaffold for settings, account, and form screens.
///
/// Transparent over the app's glass background, with the design's screen
/// gutters (`Screen`, `hoomi-core.jsx:342`): 16 on phones, 32 from 900 px,
/// content centred at max 1120 (a larger [maxContentWidth] is capped there).
/// The public API remains compatible with the original wrapper, including
/// hinge avoidance.
class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.maxContentWidth = HoomiOneUi.formMaxContentWidth,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final double maxContentWidth;

  static const double _designMaxWidth = 1120;

  @override
  Widget build(BuildContext context) {
    final maxWidth = math.min(maxContentWidth, _designMaxWidth);
    return Scaffold(
      appBar: appBar,
      backgroundColor: backgroundColor ?? Colors.transparent,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final available = constraints.maxWidth;
              final side = available >= 900 ? 32.0 : 16.0;
              // Padding (not Center) keeps the body's tight height.
              final extra = math.max(
                0.0,
                (available - 2 * side - maxWidth) / 2,
              );
              return Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: side + extra,
                ),
                child: body,
              );
            },
          ),
        ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
