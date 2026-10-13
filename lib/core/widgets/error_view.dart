import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel,
  });

  final String message;
  final VoidCallback? onRetry;

  /// Label for the retry button. Defaults to the localized "Retry" so a
  /// caller that passes only [onRetry] still gets a visible retry action.
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>();
    final effectiveRetryLabel =
        retryLabel ?? AppLocalizations.of(context)?.commonRetry ?? 'Retry';

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: colors?.danger ?? theme.colorScheme.error,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              message,
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(effectiveRetryLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
