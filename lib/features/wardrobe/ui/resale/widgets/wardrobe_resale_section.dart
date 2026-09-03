// Wardrobe resale section widget (Phase 5).
//
// Embedded into WardrobeItemDetailScreen to manage resale listings,
// price reductions, marketplace formatted descriptions, and mark sold with
// below-floor confirmation handling.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_resale_controller.dart';
import '../../../models/wardrobe_secondary_models.dart';

class WardrobeResaleSection extends ConsumerWidget {
  const WardrobeResaleSection({
    required this.itemId,
    required this.isOwner,
    super.key,
  });

  final String itemId;
  final bool isOwner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeResaleControllerProvider(itemId));
    final controller = ref.read(
      wardrobeResaleControllerProvider(itemId).notifier,
    );

    final listing = state.listing;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.sell_outlined, size: 20),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  l10n.wardrobeResaleHeading,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (listing != null)
                  Chip(
                    label: Text(listing.status.toUpperCase()),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (listing == null) ...[
              Text(
                'Not listed for resale yet.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (isOwner) ...[
                const SizedBox(height: HoomiSpacing.sm),
                FilledButton.icon(
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(l10n.wardrobeResaleCreateAction),
                  onPressed: () => _showCreateListingDialog(context, controller),
                ),
              ],
            ] else ...[
              _ListingInfo(listing: listing),
              const SizedBox(height: HoomiSpacing.sm),
              if (isOwner)
                _ResaleActions(
                  itemId: itemId,
                  listing: listing,
                  state: state,
                  controller: controller,
                ),
            ],
          ],
        ),
      ),
    );
  }

  void _showCreateListingDialog(
    BuildContext context,
    WardrobeResaleController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final titleCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    final minPriceCtrl = TextEditingController();
    final platformCtrl = TextEditingController(text: 'kleinanzeigen');
    final descCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.wardrobeResaleCreateAction),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleTitleLabel,
                  hintText: 'e.g. Vintage Leather Jacket',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: priceCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleAskingPriceLabel,
                  hintText: '50.00',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: minPriceCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleMinPriceLabel,
                  hintText: '35.00',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: platformCtrl,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResalePlatformLabel,
                  hintText: 'kleinanzeigen, vinted, ebay...',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleDescriptionLabel,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final askingVal = double.tryParse(priceCtrl.text.trim()) ?? 0.0;
              final minVal = double.tryParse(minPriceCtrl.text.trim());
              controller.createListing(
                WardrobeResaleCreateListingRequest(
                  title: titleCtrl.text.trim().isEmpty
                      ? 'Listing'
                      : titleCtrl.text.trim(),
                  initialAskingPriceMinor: (askingVal * 100).round(),
                  minPriceMinor:
                      minVal != null ? (minVal * 100).round() : null,
                  platform: platformCtrl.text.trim(),
                  customDescription: descCtrl.text.trim(),
                ),
              );
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }
}

class _ListingInfo extends StatelessWidget {
  const _ListingInfo({required this.listing});

  final WardrobeResaleListing listing;

  @override
  Widget build(BuildContext context) {
    final askingStr =
        (listing.currentAskingPriceMinor / 100).toStringAsFixed(2);
    final minStr = listing.minPriceMinor != null
        ? (listing.minPriceMinor! / 100).toStringAsFixed(2)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (listing.title != null && listing.title!.isNotEmpty)
          Text(
            listing.title!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        const SizedBox(height: 2),
        Text(
          'Asking price: $askingStr ${listing.currency}${minStr != null ? " · Floor: $minStr ${listing.currency}" : ""}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        if (listing.platform != null && listing.platform!.isNotEmpty)
          Text(
            'Platform: ${listing.platform}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _ResaleActions extends StatelessWidget {
  const _ResaleActions({
    required this.itemId,
    required this.listing,
    required this.state,
    required this.controller,
  });

  final String itemId;
  final WardrobeResaleListing listing;
  final WardrobeResaleState state;
  final WardrobeResaleController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSold = listing.status == WardrobeResaleStatus.sold;

    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        if (!isSold) ...[
          OutlinedButton(
            onPressed: () => _showReducePriceDialog(context),
            child: Text(l10n.wardrobeResaleReducePriceAction),
          ),
          OutlinedButton(
            onPressed: () => _showMarkSoldDialog(context),
            child: Text(l10n.wardrobeResaleMarkSoldAction),
          ),
          OutlinedButton(
            onPressed: controller.delist,
            child: Text(l10n.wardrobeResaleDelistAction),
          ),
        ] else
          OutlinedButton(
            onPressed: controller.unmarkSold,
            child: Text(l10n.wardrobeResaleUnmarkSoldAction),
          ),
        OutlinedButton.icon(
          icon: const Icon(Icons.copy, size: 16),
          label: Text(l10n.wardrobeResaleCopyDescriptionAction),
          onPressed: () => _copyDescription(context),
        ),
      ],
    );
  }

  Future<void> _copyDescription(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final text = await controller.fetchDescription('kleinanzeigen');
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.wardrobeResaleCopiedSnackbar)),
      );
    }
  }

  void _showReducePriceDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final priceCtrl = TextEditingController();
    final reasonCtrl = TextEditingController(text: 'Price drop');

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.wardrobeResaleReducePriceAction),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: priceCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleNewPriceLabel,
                hintText: '40.00',
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: reasonCtrl,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleReduceReasonLabel,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final val = double.tryParse(priceCtrl.text.trim()) ?? 0.0;
              final minor = (val * 100).round();
              if (minor > 0) {
                controller.reducePrice(minor, reasonCtrl.text.trim());
                Navigator.of(ctx).pop();
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showMarkSoldDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final salePriceCtrl = TextEditingController();
    final feesCtrl = TextEditingController(text: '0');
    final shippingCtrl = TextEditingController(text: '0');
    final buyerCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.wardrobeResaleMarkSoldAction),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: salePriceCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleSalePriceLabel,
                  hintText: '45.00',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: feesCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleFeesLabel,
                  hintText: '2.50',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: shippingCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleShippingLabel,
                  hintText: '4.99',
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: buyerCtrl,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeResaleBuyerLabel,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              final saleVal = double.tryParse(salePriceCtrl.text.trim()) ?? 0.0;
              final feesVal = double.tryParse(feesCtrl.text.trim()) ?? 0.0;
              final shipVal = double.tryParse(shippingCtrl.text.trim()) ?? 0.0;

              final req = WardrobeResaleMarkSoldRequest(
                salePriceMinor: (saleVal * 100).round(),
                feesMinor: (feesVal * 100).round(),
                shippingMinor: (shipVal * 100).round(),
                buyer: buyerCtrl.text.trim(),
                forceSell: false,
              );

              final success = await controller.markSold(req);
              if (!ctx.mounted) return;
              Navigator.of(ctx).pop();

              if (!success && state.pendingWarning != null) {
                // Show below-floor confirmation dialog
                _showBelowFloorWarningDialog(context, req);
              }
            },
            child: Text(l10n.wardrobeResaleMarkSoldAction),
          ),
        ],
      ),
    );
  }

  void _showBelowFloorWarningDialog(
    BuildContext context,
    WardrobeResaleMarkSoldRequest originalReq,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.wardrobeResaleBelowFloorWarningTitle),
        content: Text(l10n.wardrobeResaleBelowFloorWarningBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              controller.markSold(originalReq.copyWith(forceSell: true));
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.wardrobeResaleForceSellAction),
          ),
        ],
      ),
    );
  }
}
