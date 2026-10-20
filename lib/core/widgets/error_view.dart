import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_glass.dart';
import '../theme/hoomi_spacing.dart';
import 'glass/glass.dart';

/// Full-area error state: a centred glass card with a danger icon, the
/// message and a full-width Retry [HButton].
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
    final effectiveRetryLabel =
        retryLabel ?? AppLocalizations.of(context)?.commonRetry ?? 'Retry';

    final g = context.glass;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SizedBox(
            width: double.infinity,
            child: GlassCard(
              padding: _cardPadding(context),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Icon(
                      Icons.error_rounded,
                      size: 40,
                      color: g.danger.fg,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    message,
                    style: hText(context, 15, height: 1.4),
                    textAlign: TextAlign.center,
                  ),
                  if (onRetry != null) ...[
                    const SizedBox(height: 20),
                    HButton(
                      icon: Icons.refresh,
                      label: effectiveRetryLabel,
                      onPressed: onRetry,
                      full: true,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Design padding 28; narrow phones (< 400) keep 16 at the sides so a
/// full-width action label is not squeezed onto two lines.
EdgeInsets _cardPadding(BuildContext context) => EdgeInsets.symmetric(
  vertical: 28,
  horizontal: MediaQuery.sizeOf(context).width < 400 ? 16 : 28,
);
