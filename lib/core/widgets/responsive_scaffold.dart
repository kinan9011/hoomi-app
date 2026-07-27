import 'package:flutter/material.dart';

import 'fold_aware_pane.dart';
import 'one_ui.dart';

/// A standard One UI scaffold for settings, account, and form screens.
///
/// The public API remains compatible with the original wrapper while adding the
/// project-wide safe margins, readable width constraint, and hinge avoidance.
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: HoomiOneUiResponsiveContent(
            maxWidth: maxContentWidth,
            child: body,
          ),
        ),
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
