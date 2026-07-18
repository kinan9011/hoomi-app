import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_mark.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/payment_repository.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';
import '../widgets/tier_card.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  final Map<SubscriptionTier, bool> _isLoading = <SubscriptionTier, bool>{};
  bool _isRestoring = false;
  bool _isPurchasing = false;
  String? _purchaseError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statusAsync = ref.watch(subscriptionStatusNotifierProvider);

    ref.listen(subscriptionStatusNotifierProvider, (prev, next) {
      next.whenData((status) {
        if (status.tier == SubscriptionTier.premium && _isPurchasing) {
          if (mounted) setState(() => _isPurchasing = false);
        }
      });
    });

    return statusAsync.when(
      loading: () => Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.payPaywallLoading,
            semanticsLabel: l10n.payPaywallLoading,
          ),
        ),
      ),
      error: (error, stackTrace) => Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.payPaywallError,
            retryLabel: l10n.payPaywallRetry,
            onRetry: () =>
                ref.read(subscriptionStatusNotifierProvider.notifier).refresh(),
          ),
        ),
      ),
      data: (status) => Scaffold(
        appBar: AppBar(title: const SizedBox.shrink()),
        body: SafeArea(
          child: Column(
            children: [
              if (_isPurchasing) ...[
                LinearProgressIndicator(
                  backgroundColor: colors.accentSoft,
                  valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Text(
                    l10n.payActivating,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: colors.inkSoft,
                    ),
                  ),
                ),
              ],
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const HoomiMark(size: 40),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.payChoosePlan,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.5,
                                    color: colors.ink,
                                  ),
                                ),
                                Text(
                                  l10n.payPaywallSubheading,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: colors.inkSoft,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cards = _buildCards(context, status);
                          switch (constraints.breakpoint) {
                            case LayoutBreakpoint.compact:
                              return Column(
                                children: cards
                                    .map(
                                      (card) => Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: HoomiSpacing.md,
                                        ),
                                        child: card,
                                      ),
                                    )
                                    .toList(),
                              );
                            case LayoutBreakpoint.medium:
                              return Wrap(
                                spacing: HoomiSpacing.md,
                                runSpacing: HoomiSpacing.md,
                                children: cards
                                    .map(
                                      (card) => SizedBox(
                                        width:
                                            (constraints.maxWidth -
                                                HoomiSpacing.md) /
                                            2,
                                        child: card,
                                      ),
                                    )
                                    .toList(),
                              );
                            case LayoutBreakpoint.expanded:
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (var i = 0; i < cards.length; i++) ...[
                                    Expanded(child: cards[i]),
                                    if (i != cards.length - 1)
                                      const SizedBox(width: HoomiSpacing.md),
                                  ],
                                ],
                              );
                          }
                        },
                      ),
                      const SizedBox(height: HoomiSpacing.xl),
                      Center(
                        child: TextButton(
                          onPressed: _isRestoring ? null : _restorePurchases,
                          child: Text(
                            _isRestoring
                                ? l10n.payRestoreLoading
                                : l10n.payRestoreAction,
                          ),
                        ),
                      ),
                      if (_purchaseError != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          _purchaseError!,
                          style: TextStyle(color: colors.danger),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCards(BuildContext context, SubscriptionStatus status) {
    final l10n = AppLocalizations.of(context)!;

    return [
      TierCard(
        tier: SubscriptionTier.free,
        isCurrent: status.tier == SubscriptionTier.free,
        isLoading: false,
        onTap: null,
        price: l10n.payTierPriceFree,
        ctaLabel: status.tier == SubscriptionTier.free
            ? l10n.payTierCtaCurrentPlan
            : l10n.payTierCtaFreeGetStarted,
        features: [
          (label: l10n.payFeatureInventory, included: true),
          (label: l10n.payFeatureDashboard, included: true),
          (label: l10n.payFeaturePremiumModules, included: false),
          (label: l10n.payFeatureCustomServer, included: false),
        ],
      ),
      TierCard(
        tier: SubscriptionTier.premium,
        isCurrent: status.tier == SubscriptionTier.premium,
        isLoading: _isLoading[SubscriptionTier.premium] ?? false,
        onTap: status.tier == SubscriptionTier.premium
            ? null
            : _purchasePremium,
        price: l10n.payTierPricePremium,
        ctaLabel: status.tier == SubscriptionTier.premium
            ? l10n.payTierCtaCurrentPlan
            : l10n.payTierCtaPremiumGet,
        recommendedLabel: l10n.payTierRecommended,
        features: [
          (label: l10n.payFeatureInventory, included: true),
          (label: l10n.payFeatureDashboard, included: true),
          (label: l10n.payFeaturePremiumModules, included: true),
          (label: l10n.payFeatureRestorePurchases, included: true),
        ],
      ),
      TierCard(
        tier: SubscriptionTier.selfHost,
        isCurrent: status.tier == SubscriptionTier.selfHost,
        isLoading: _isLoading[SubscriptionTier.selfHost] ?? false,
        onTap: status.tier == SubscriptionTier.selfHost
            ? null
            : () => context.push(Routes.billingSelfHostPurchase_),
        price: l10n.payTierPriceSelfHostOnetime,
        ctaLabel: status.tier == SubscriptionTier.selfHost
            ? l10n.payTierCtaCurrentPlan
            : l10n.payTierCtaSelfHostGet,
        features: [
          (label: l10n.payFeatureInventory, included: true),
          (label: l10n.payFeatureDashboard, included: true),
          (label: l10n.payFeaturePremiumModules, included: true),
          (label: l10n.payFeatureCustomServer, included: true),
        ],
      ),
    ];
  }

  Future<void> _purchasePremium() async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _purchaseError = null;
      _isLoading[SubscriptionTier.premium] = true;
    });

    try {
      final repository = ref.read(paymentRepositoryProvider);
      if (Platform.isLinux || Platform.isMacOS || Platform.isWindows) {
        await repository.openStripeCheckout('premium');
      } else {
        final response = await repository.loadProducts({kPremiumProductId});
        final product = _firstProduct(response, kPremiumProductId);
        await repository.purchasePremium(product);
      }
      if (mounted) setState(() => _isPurchasing = true);
    } catch (e) {
      printLog('[PaywallScreen] _purchasePremium failed: $e');
      if (mounted) {
        setState(() => _purchaseError = l10n.payPurchaseError);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading[SubscriptionTier.premium] = false);
      }
    }
  }

  Future<void> _restorePurchases() async {
    final l10n = AppLocalizations.of(context)!;

    setState(() => _isRestoring = true);
    try {
      await ref.read(paymentRepositoryProvider).restorePurchases();
      await ref.read(subscriptionStatusNotifierProvider.notifier).refresh();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.payRestoreSuccess)));
      }
    } catch (e) {
      printLog('[PaywallScreen] _restorePurchases failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.payRestoreError)));
      }
    } finally {
      if (mounted) {
        setState(() => _isRestoring = false);
      }
    }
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
