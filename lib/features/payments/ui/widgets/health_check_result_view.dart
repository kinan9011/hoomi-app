import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    if (isChecking) {
      return LoadingView(message: l10n.payWizardStep3Checking);
    }

    final ok = success == true;
    final tone = g.tone(ok ? HTone.ok : HTone.danger);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(g.radius),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Icon(
              ok ? Icons.check_circle_rounded : Icons.error_rounded,
              size: 36,
              color: tone.fg,
            ),
          ),
          const SizedBox(height: 10),
          // The message (not the icon) is the live region, so screen readers
          // announce the result itself.
          Semantics(
            liveRegion: true,
            child: Text(
              ok
                  ? l10n.payWizardStep3SuccessMsg
                  : errorMessage ?? l10n.payWizardStep3FailureMsg,
              style: hText(
                context,
                15,
                weight: FontWeight.w700,
                color: tone.fg,
                height: 1.35,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          if (ok)
            PurchaseLoadingButton(
              label: l10n.payWizardStep3Finish,
              onPressed: onFinish,
              isLoading: false,
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                HButton(label: l10n.payWizardStep3Retry, onPressed: onRetry),
                HButton.ghost(
                  label: l10n.payWizardStep3Back,
                  onPressed: onGoBack,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
