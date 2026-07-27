import 'package:flutter/material.dart';

import 'one_ui.dart';

/// A non-blocking, accessible error state for content that is still usable.
///
/// Use this when stale or partial content remains on screen. For an empty
/// failed screen, use the full-screen error view instead.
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
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(
            HoomiOneUi.compactThumbnailRadius,
          ),
          border: Border.all(color: colorScheme.error.withValues(alpha: 0.35)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final stackContent =
                  constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context);
              final messageContent = Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: colorScheme.onErrorContainer),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      message,
                      style: HoomiOneUi.body(
                        context,
                      )?.copyWith(color: colorScheme.onErrorContainer),
                    ),
                  ),
                ],
              );
              final retryButton = FilledButton.tonal(
                onPressed: onRetry,
                style: FilledButton.styleFrom(
                  foregroundColor: colorScheme.onErrorContainer,
                  minimumSize: const Size(
                    HoomiOneUi.minimumTouchTarget,
                    HoomiOneUi.minimumTouchTarget,
                  ),
                ),
                child: Text(retryLabel),
              );

              if (stackContent) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    messageContent,
                    const SizedBox(height: 8),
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
                  const SizedBox(width: HoomiOneUi.internalPadding),
                  retryButton,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
