import 'package:flutter/material.dart';
import '../theme/hoomi_spacing.dart';

/// A minimalist empty state component.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    this.icon,
    required this.heading,
    this.body,
    this.ctaText,
    this.onCtaPressed,
  });

  /// Optional icon displayed above the heading.
  final IconData? icon;

  /// Main heading text.
  final String heading;

  /// Optional body text for more details.
  final String? body;

  /// Optional text for the Call To Action button.
  final String? ctaText;

  /// Optional callback for the CTA button.
  final VoidCallback? onCtaPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.xl,
          vertical: HoomiSpacing.xl3,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 80,
                // ignore: deprecated_member_use
                color: colorScheme.onSurfaceVariant.withOpacity(0.3),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
            Text(
              heading,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            if (body != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                body!,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (ctaText != null && onCtaPressed != null) ...[
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: onCtaPressed,
                child: Text(ctaText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
