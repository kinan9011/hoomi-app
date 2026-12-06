import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../notifications_screen.dart';

/// Centres settings content at the inbox's reading width.
Widget notificationColumn(Widget child) => Align(
  alignment: Alignment.topCenter,
  child: ConstrainedBox(
    constraints: const BoxConstraints(
      maxWidth: NotificationsScreen.maxContentWidth,
    ),
    child: child,
  ),
);

/// Back from a settings page: pop, or [fallback] when the page was opened
/// directly (deep link) and there is nothing underneath.
void notificationBack(BuildContext context, String fallback) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(fallback);
  }
}

/// The hub pattern's leading tile: 40 px accent-soft square, radius 12.
class NotificationIconSquare extends StatelessWidget {
  const NotificationIconSquare({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return ExcludeSemantics(
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: g.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 22, color: g.accentText),
      ),
    );
  }
}

/// Trailing chevron that mirrors in right-to-left locales.
class NotificationChevron extends StatelessWidget {
  const NotificationChevron({super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Icon(Icons.chevron_right_rounded, color: context.glass.inkMuted),
  );
}
