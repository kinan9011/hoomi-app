import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/api/server_url.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../data/payment_repository.dart';
import '../../data/self_host_purchase_controller.dart';
import '../widgets/health_check_result_view.dart';
import '../widgets/purchase_loading_button.dart';
import '../widgets/wizard_step_indicator.dart';
import '../widgets/store_error_text.dart';

class SelfHostPurchaseScreen extends ConsumerStatefulWidget {
  const SelfHostPurchaseScreen({super.key});

  @override
  ConsumerState<SelfHostPurchaseScreen> createState() =>
      _SelfHostPurchaseScreenState();
}

class _SelfHostPurchaseScreenState
    extends ConsumerState<SelfHostPurchaseScreen> {
  final _urlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(selfHostPurchaseControllerProvider);

    return Scaffold(
      // A purchase flow: no shell search / bell / Add.
      appBar: shellTopBar(
        context,
        title: l10n.payWizardTitle,
        actions: const [],
        showShellActions: false,
      ),
      body: SafeArea(
        // Scrolls so the keyboard / large text never overflows a step; the
        // capped width keeps the form readable on tablet and desktop.
        child: GlassScreen(
          bottomBar: false,
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    WizardStepIndicator(currentStep: state.step, totalSteps: 3),
                    const SizedBox(height: HoomiSpacing.lg),
                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: switch (state.step) {
                        0 => _buildPurchaseStep(context, state),
                        1 => _buildUrlStep(context),
                        _ => _buildVerifyStep(context, state),
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _heading(BuildContext context) =>
      hText(context, 22, weight: FontWeight.w800, height: 1.2);

  Widget _buildPurchaseStep(BuildContext context, SelfHostWizardState state) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.payWizardStep1Label, style: _heading(context)),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          l10n.payWizardStep1Body,
          style: hText(context, 15, color: g.inkSoft, height: 1.4),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        PurchaseLoadingButton(
          label: usesStorePurchases
              ? l10n.payWizardStep1CtaMobile
              : l10n.payWizardStep1CtaDesktop,
          isLoading: state.isLoading,
          onPressed: ref
              .read(selfHostPurchaseControllerProvider.notifier)
              .purchase,
        ),
        if (state.error != null) ...[
          Semantics(
            liveRegion: true,
            child: HBanner(
              tone: HTone.danger,
              icon: Icons.error_outline,
              title:
                  payStoreErrorText(l10n, state.error) ??
                  l10n.payWizardStep1Error,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildUrlStep(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.payWizardStep2Label, style: _heading(context)),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _urlController,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.go,
            autocorrect: false,
            // URLs are LTR even in Arabic.
            textDirection: TextDirection.ltr,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              labelText: l10n.payWizardStep2FieldLabel,
              helperText: l10n.payWizardStep2FieldHelper,
              helperMaxLines: 3,
              errorMaxLines: 3,
              hintText: 'https://hoomi.example.com',
            ),
            validator: _validateUrl,
            onFieldSubmitted: (_) => _advanceToHealthCheck(),
          ),
          const SizedBox(height: HoomiSpacing.md),
          PurchaseLoadingButton(
            label: l10n.payWizardStep2Cta,
            isLoading: false,
            onPressed: _advanceToHealthCheck,
          ),
        ],
      ),
    );
  }

  Widget _buildVerifyStep(BuildContext context, SelfHostWizardState state) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(selfHostPurchaseControllerProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.payWizardStep3Label, style: _heading(context)),
        if (state.serverUrl != null) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            state.serverUrl!,
            textDirection: TextDirection.ltr,
            style: hText(context, 15, color: context.glass.inkSoft),
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        HealthCheckResultView(
          isChecking: state.isLoading,
          success: state.healthCheckPassed,
          errorMessage: l10n.payWizardStep3FailureMsg,
          onRetry: () => controller.checkHealth(state.serverUrl ?? ''),
          onGoBack: controller.returnToUrlStep,
          onFinish: _finishWizard,
        ),
      ],
    );
  }

  String? _validateUrl(String? value) {
    final l10n = AppLocalizations.of(context)!;
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return l10n.payWizardStep2ErrorEmpty;
    }
    // Same rules as the server-URL setting: http(s), a host, no query.
    if (!validateServerUrl(trimmed).isValid) {
      return l10n.payWizardStep2ErrorFormat;
    }
    return null;
  }

  void _advanceToHealthCheck() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    FocusScope.of(context).unfocus();
    ref
        .read(selfHostPurchaseControllerProvider.notifier)
        .checkHealth(_urlController.text.trim());
  }

  Future<void> _finishWizard() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    await ref
        .read(selfHostPurchaseControllerProvider.notifier)
        .finishAndSave(ref.read(serverConfigControllerProvider.notifier));

    if (!mounted) {
      return;
    }

    messenger.showSnackBar(
      SnackBar(content: Text(l10n.payWizardFinishSuccessNote)),
    );
    if (context.canPop()) context.pop();
  }
}
