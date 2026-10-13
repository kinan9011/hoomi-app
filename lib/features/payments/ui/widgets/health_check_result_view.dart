import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import 'purchase_loading_button.dart';

class HealthCheckResultView extends StatelessWidget {
  const HealthCheckResultView({
    super.key,
    required this.isChecking,
    required this.success,
    this.errorMessage,
    required this.onRetry,
    required this.onGoBack,
    required this.onFinish,
  });

  final bool isChecking;
  final bool? success;
  final String? errorMessage;
  final VoidCallback onRetry;
  final VoidCallback onGoBack;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>();

    if (isChecking) {
      return LoadingView(message: l10n.payWizardStep3Checking);
    }

    if (success == true) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color:
              colors?.successContainer ?? theme.colorScheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.check_circle_outline,
                size: 32,
                color: colors?.success ?? theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            // The message (not the icon) is the live region, so screen
            // readers announce the result itself.
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.payWizardStep3SuccessMsg,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors?.success ?? theme.colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            PurchaseLoadingButton(
              label: l10n.payWizardStep3Finish,
              onPressed: onFinish,
              isLoading: false,
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors?.dangerContainer ?? theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Icon(
              Icons.error_outline,
              size: 32,
              color: colors?.danger ?? theme.colorScheme.error,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Semantics(
            liveRegion: true,
            child: Text(
              errorMessage ?? l10n.payWizardStep3FailureMsg,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors?.danger ?? theme.colorScheme.error,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            alignment: WrapAlignment.center,
            children: [
              FilledButton(
                onPressed: onRetry,
                child: Text(l10n.payWizardStep3Retry),
              ),
              TextButton(
                onPressed: onGoBack,
                child: Text(l10n.payWizardStep3Back),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
