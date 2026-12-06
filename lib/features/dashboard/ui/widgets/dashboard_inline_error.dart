import 'package:flutter/material.dart';

import '../../../../core/widgets/inline_error_banner.dart';

/// Inline, retryable error for one dashboard section.
///
/// Thin alias of the shared [HoomiInlineErrorBanner] so every dashboard
/// section (stats, expenses, analytics…) reports failures the same way: a
/// live-region announcement, theme-driven colors, a 48dp retry button, and a
/// layout that stacks at narrow widths or large text scales.
class DashboardInlineError extends StatelessWidget {
  const DashboardInlineError({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return HoomiInlineErrorBanner(
      message: message,
      retryLabel: retryLabel,
      onRetry: onRetry,
    );
  }
}
