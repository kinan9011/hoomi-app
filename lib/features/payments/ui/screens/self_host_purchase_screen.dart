import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/payment_repository.dart';
import '../../data/self_host_purchase_controller.dart';
import '../widgets/health_check_result_view.dart';
import '../widgets/purchase_loading_button.dart';
import '../widgets/wizard_step_indicator.dart';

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

  bool _urlValid = false;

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
      appBar: AppBar(title: Text(l10n.payWizardTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            children: [
              const SizedBox(height: HoomiSpacing.md),
              WizardStepIndicator(currentStep: state.step, totalSteps: 3),
              const SizedBox(height: HoomiSpacing.xl),
              Expanded(
                child: IndexedStack(
                  index: state.step,
                  children: [
                    _buildStep0(context, state),
                    _buildStep1(context),
                    _buildStep2(context, state),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep0(BuildContext context, SelfHostWizardState state) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.payWizardStep1Label,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: HoomiSpacing.md),
        PurchaseLoadingButton(
          label: Platform.isAndroid || Platform.isIOS
              ? l10n.payWizardStep1CtaMobile
              : l10n.payWizardStep1CtaDesktop,
          isLoading: state.isLoading,
          onPressed: state.isLoading ? null : _initiatePurchase,
        ),
        if (state.error != null) ...[
          const SizedBox(height: HoomiSpacing.md),
          Text(
            state.error == 'purchase' ? l10n.payWizardStep1Error : state.error!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStep1(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.payWizardStep2Label,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _urlController,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: l10n.payWizardStep2FieldLabel,
              helperText: l10n.payWizardStep2FieldHelper,
            ),
            validator: _validateUrl,
            onChanged: (_) {
              setState(() {
                _urlValid = _formKey.currentState?.validate() ?? false;
              });
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          PurchaseLoadingButton(
            label: l10n.payWizardStep2Cta,
            isLoading: false,
            onPressed: _urlValid ? _advanceToHealthCheck : null,
          ),
        ],
      ),
    );
  }

  Widget _buildStep2(BuildContext context, SelfHostWizardState state) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.payWizardStep3Label,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: HoomiSpacing.md),
        HealthCheckResultView(
          isChecking: state.isLoading,
          success: state.healthCheckPassed,
          errorMessage: state.error == 'unreachable'
              ? l10n.payWizardStep3FailureMsg
              : state.error,
          onRetry: () => ref
              .read(selfHostPurchaseControllerProvider.notifier)
              .checkHealth(_urlController.text.trim()),
          onGoBack: () => ref
              .read(selfHostPurchaseControllerProvider.notifier)
              .returnToUrlStep(),
          onFinish: _finishWizard,
        ),
      ],
    );
  }

  Future<void> _initiatePurchase() async {
    final controller = ref.read(selfHostPurchaseControllerProvider.notifier);
    controller.setError(null);

    try {
      final repository = ref.read(paymentRepositoryProvider);
      if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
        await repository.openStripeCheckout('selfhost');
      } else {
        final response = await repository.loadProducts({kSelfHostProductId});
        final product = _firstProduct(response, kSelfHostProductId);
        await repository.purchaseSelfHost(product);
      }
      await controller.advanceToPurchaseComplete();
    } catch (e) {
      printLog('[SelfHostPurchaseScreen] _initiatePurchase failed: $e');
      controller.setError('purchase');
    }
  }

  String? _validateUrl(String? value) {
    final l10n = AppLocalizations.of(context)!;
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return l10n.payWizardStep2ErrorEmpty;
    }
    if (!trimmed.startsWith('http://') && !trimmed.startsWith('https://')) {
      return l10n.payWizardStep2ErrorFormat;
    }
    return null;
  }

  void _advanceToHealthCheck() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    ref
        .read(selfHostPurchaseControllerProvider.notifier)
        .checkHealth(_urlController.text.trim());
  }

  Future<void> _finishWizard() async {
    final l10n = AppLocalizations.of(context)!;
    final store = ref.read(serverPreferencesStoreProvider);

    await ref
        .read(selfHostPurchaseControllerProvider.notifier)
        .finishAndSave(store);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.payWizardFinishSuccessNote)));
    context.pop();
  }

  ProductDetails _firstProduct(
    ProductDetailsResponse response,
    String expectedId,
  ) {
    if (response.notFoundIDs.contains(expectedId) ||
        response.productDetails.isEmpty) {
      throw StateError('Product unavailable.');
    }
    return response.productDetails.first;
  }
}
