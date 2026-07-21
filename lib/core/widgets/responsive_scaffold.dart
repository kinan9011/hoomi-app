import 'package:flutter/material.dart';
import 'responsive_center.dart';

/// A Scaffold that automatically wraps its body in a SafeArea and ResponsiveCenter.
/// Use this for standard settings/form screens to ensure mobile-first responsiveness
/// and consistent max-width on large screens.
class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.backgroundColor,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: ResponsiveCenter(
          child: body,
        ),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
