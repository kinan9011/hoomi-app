import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';
import 'one_ui.dart';

/// A non-blocking, accessible error state for content that is still usable.
///
/// Use this when stale or partial content remains on screen. For an empty
/// failed screen, use the full-screen error view instead.
///
/// Danger-toned `HBanner` (`hoomi-details1.jsx:61`); Retry is the banner
/// action. On narrow windows or at large text the action moves under the
/// message so neither is squeezed to a letter per line.
class HoomiInlineErrorBanner extends StatelessWidget {
  const HoomiInlineErrorBanner({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
    this.icon = Icons.error_outline_rounded,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: true,
      child: Builder(
        builder: (context) {
          final g = context.glass;
          final t = g.tone(HTone.danger);
          return DecoratedBox(
            decoration: BoxDecoration(
              color: t.bg,
              borderRadius: BorderRadius.circular(g.radius),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final stackContent =
                      constraints.maxWidth < 520 ||
                      HoomiOneUi.isLargeText(context);
                  final messageContent = Row(
                    crossAxisAlignment: stackContent
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.center,
                    children: [
                      Icon(icon, size: 28, color: t.fg),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          message,
                          style: hText(context, 15.5, weight: FontWeight.w700),
                        ),
                      ),
                    ],
                  );
                  // HBanner's small action is 40 high; keep the 44 dp
                  // minimum tap target.
                  final retryButton = ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: HButton.glass(
                      small: true,
                      label: retryLabel,
                      onPressed: onRetry,
                    ),
                  );

                  if (stackContent) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        messageContent,
                        const SizedBox(height: 10),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: retryButton,
                        ),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: messageContent),
                      const SizedBox(width: 12),
                      retryButton,
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
