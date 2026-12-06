import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_mark.dart';
import '../../../../core/widgets/legal_links.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../data/payment_repository.dart';
import '../../data/subscription_status_notifier.dart';
import '../../models/subscription_models.dart';
import '../widgets/tier_card.dart';
import '../widgets/store_error_text.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _isStarting = false;
  bool _isRestoring = false;
  bool _isPurchasing = false;
  String? _purchaseError;
  StreamSubscription<PurchaseDetails>? _purchaseSub;

  @override
  void initState() {
    super.initState();
    // The store sheet's verdict ends the "Activating…" banner — including a
    // cancel or failure, which previously left it spinning forever.
    _purchaseSub = ref
        .read(paymentRepositoryProvider)
        .purchaseUpdates
        .where((p) => p.productID == kPremiumProductId)
        .listen(_onPurchaseUpdate);
  }

  @override
  void dispose() {
    _purchaseSub?.cancel();
    super.dispose();
  }

  void _onPurchaseUpdate(PurchaseDetails purchase) {
    if (!mounted) return;
    setState(() {
      _isPurchasing = false;
      if (purchase.status == PurchaseStatus.error) {
        final l10n = AppLocalizations.of(context)!;
        _purchaseError =
            payStoreErrorText(l10n, purchase.error?.code) ??
            l10n.payPurchaseError;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final statusAsync = ref.watch(subscriptionStatusNotifierProvider);
    // Store-localized price once the store answers; ARB text until then (and
    // on desktop, where Stripe sells it).
    final premiumPrice = _premiumPrice(
      l10n,
      ref.watch(premiumProductProvider).valueOrNull,
    );

    ref.listen(subscriptionStatusNotifierProvider, (prev, next) {
      final tier = next.valueOrNull?.tier;
      if (_isPurchasing && tier != null && tier != SubscriptionTier.free) {
        setState(() => _isPurchasing = false);
      }
    });

    // Every state keeps the glass top bar so Back is always reachable. A
    // purchase flow: no shell search / bell / Add.
    return Scaffold(
      appBar: shellTopBar(context, actions: const [], showShellActions: false),
      body: SafeArea(
        child: statusAsync.when(
          loading: () => LoadingView(
            message: l10n.payPaywallLoading,
            semanticsLabel: l10n.payPaywallLoading,
          ),
          error: (error, stackTrace) => ErrorView(
            message: l10n.payPaywallError,
            retryLabel: l10n.payPaywallRetry,
            onRetry: () =>
                ref.read(subscriptionStatusNotifierProvider.notifier).refresh(),
          ),
          data: (status) => Column(
            children: [
              if (_isPurchasing) const _ActivatingBanner(),
              // GlassScreen caps the width on desktop, so three cards don't
              // stretch edge to edge on a wide window.
              Expanded(
                child: GlassScreen(
                  bottomBar: false,
                  children: _buildContent(context, status, premiumPrice),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _premiumPrice(AppLocalizations l10n, ProductDetails? product) {
    final price = product?.price.trim() ?? '';
    return price.isEmpty
        ? l10n.payTierPricePremium
        : l10n.payTierPriceStore(price);
  }

  List<Widget> _buildContent(
    BuildContext context,
    SubscriptionStatus status,
    String premiumPrice,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return [
      BigTitle(
        title: l10n.payChoosePlan,
        subtitle: l10n.payPaywallSubheading,
        leading: const ExcludeSemantics(child: HoomiMark(size: 48)),
      ),
      LayoutBuilder(
        builder: (context, constraints) {
          final cards = _buildCards(context, status, premiumPrice);
          switch (constraints.breakpoint) {
            case LayoutBreakpoint.compact:
              return Column(
                children: [
                  for (final card in cards)
                    Padding(
                      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                      child: card,
                    ),
                ],
              );
            case LayoutBreakpoint.medium:
              return Wrap(
                spacing: HoomiSpacing.md,
                runSpacing: HoomiSpacing.md,
                children: [
                  for (final card in cards)
                    SizedBox(
                      width: (constraints.maxWidth - HoomiSpacing.md) / 2,
                      child: card,
                    ),
                ],
              );
            case LayoutBreakpoint.expanded:
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < cards.length; i++) ...[
                      Expanded(child: cards[i]),
                      if (i != cards.length - 1)
                        const SizedBox(width: HoomiSpacing.md),
                    ],
                  ],
                ),
              );
          }
        },
      ),
      if (_purchaseError != null)
        Semantics(
          liveRegion: true,
          child: HBanner(
            tone: HTone.danger,
            icon: Icons.error_outline,
            title: _purchaseError!,
          ),
        ),
      const SizedBox(height: HoomiSpacing.md),
      _SubscriptionDisclosure(price: premiumPrice),
      const SizedBox(height: HoomiSpacing.sm),
      Center(
        child: HButton.ghost(
          icon: Icons.restore,
          label: _isRestoring ? l10n.payRestoreLoading : l10n.payRestoreAction,
          loading: _isRestoring,
          onPressed: _restorePurchases,
        ),
      ),
    ];
  }

  List<Widget> _buildCards(
    BuildContext context,
    SubscriptionStatus status,
    String premiumPrice,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final tier = status.tier;
    final busy = _isStarting || _isPurchasing;

    return [
      TierCard(
        tier: SubscriptionTier.free,
        isCurrent: tier == SubscriptionTier.free,
        isLoading: false,
        onTap: null,
        price: l10n.payTierPriceFree,
        ctaLabel: l10n.payTierCtaCurrentPlan,
        features: [
          (label: l10n.payFeatureInventory, included: true),
          (label: l10n.payFeatureDashboard, included: true),
          (label: l10n.payFeaturePremiumModules, included: false),
          (label: l10n.payFeatureCustomServer, included: false),
        ],
      ),
      TierCard(
        tier: SubscriptionTier.premium,
        isCurrent: tier == SubscriptionTier.premium,
        isLoading: _isStarting,
        // Self-host already includes everything Premium has. Compared by
        // tier, not hasAccess(): that is always true while payments are off.
        onTap: tier != SubscriptionTier.free || busy ? null : _purchasePremium,
        price: premiumPrice,
        ctaLabel: tier == SubscriptionTier.premium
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
        isCurrent: tier == SubscriptionTier.selfHost,
        isLoading: false,
        onTap: tier == SubscriptionTier.selfHost || busy
            ? null
            : () => context.push(Routes.billingSelfHostPurchase_),
        price: l10n.payTierPriceSelfHostOnetime,
        ctaLabel: tier == SubscriptionTier.selfHost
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
    final messenger = ScaffoldMessenger.of(context);

    setState(() {
      _purchaseError = null;
      _isStarting = true;
    });

    try {
      await ref
          .read(paymentRepositoryProvider)
          .startPurchase(productId: kPremiumProductId, checkoutTier: 'premium');
      if (!mounted) return;
      if (usesStorePurchases) {
        setState(() => _isPurchasing = true);
      } else {
        // Stripe runs in the browser; the hoomi://subscription/confirm deep
        // link refreshes the plan when the user comes back.
        messenger.showSnackBar(SnackBar(content: Text(l10n.payCheckoutOpened)));
      }
    } catch (e) {
      printLog('[PaywallScreen] _purchasePremium failed: $e');
      if (mounted) {
        setState(() => _purchaseError = l10n.payPurchaseError);
      }
    } finally {
      if (mounted) {
        setState(() => _isStarting = false);
      }
    }
  }

  Future<void> _restorePurchases() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _isRestoring = true);
    try {
      await ref.read(paymentRepositoryProvider).restorePurchases();
      final notifier = ref.read(subscriptionStatusNotifierProvider.notifier);
      await notifier.refresh();
      if (!mounted) return;
      final failed = ref.read(subscriptionStatusNotifierProvider).hasError;
      messenger.showSnackBar(
        SnackBar(
          content: Text(failed ? l10n.payRestoreError : l10n.payRestoreSuccess),
        ),
      );
    } catch (e) {
      printLog('[PaywallScreen] _restorePurchases failed: $e');
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.payRestoreError)));
      }
    } finally {
      if (mounted) {
        setState(() => _isRestoring = false);
      }
    }
  }
}

/// Shown above the scrolling plans while the store sheet is open, so it stays
/// visible however far the plans are scrolled.
class _ActivatingBanner extends StatelessWidget {
  const _ActivatingBanner();

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              backgroundColor: g.accentSoft,
              valueColor: AlwaysStoppedAnimation<Color>(g.accent),
            ),
          ),
          Semantics(
            liveRegion: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Text(
                AppLocalizations.of(context)!.payActivating,
                textAlign: TextAlign.center,
                style: hText(context, 14, color: g.inkSoft),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// App Store 3.1.2 disclosures for the auto-renewing Premium subscription,
/// plus the Terms of Use and Privacy Policy links. Only Premium renews; the
/// one-time Self-Host plan carries no renewal text.
class _SubscriptionDisclosure extends StatelessWidget {
  const _SubscriptionDisclosure({required this.price});

  /// Premium's price with its period, e.g. "4,99 € / month".
  final String price;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xs),
      child: Column(
        children: [
          Text(
            l10n.paySubscriptionDisclosure(price),
            key: const Key('paywall.disclosure'),
            textAlign: TextAlign.center,
            style: hText(context, 12.5, color: g.inkMuted),
          ),
          const LegalFooterLinks(),
        ],
      ),
    );
  }
}
