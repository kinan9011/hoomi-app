// Wardrobe resale section widget (Phase 5).
//
// Embedded into WardrobeItemDetailScreen to manage resale listings,
// price reductions, marketplace formatted descriptions, and mark sold with
// below-floor confirmation handling.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../core/api/app_exception.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_resale_controller.dart';
import '../../../models/wardrobe_core_models.dart';
import '../../../models/wardrobe_secondary_models.dart';

/// Resale export "shapes" the backend supports — also the export ZIP's
/// filename shape segment (`GET .../resale/export?shape=...`).
const List<String> kWardrobeResaleShapes = ['kleinanzeigen', 'vinted', 'ebay'];

class WardrobeResaleSection extends ConsumerWidget {
  const WardrobeResaleSection({
    required this.itemId,
    required this.isOwner,
    required this.photos,
    super.key,
  });

  final String itemId;
  final bool isOwner;
  final List<WardrobePhoto> photos;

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
                  onPressed: () =>
                      _showCreateListingDialog(context, controller),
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
                  photos: photos,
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
                  minPriceMinor: minVal != null ? (minVal * 100).round() : null,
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
    final askingStr = (listing.currentAskingPriceMinor / 100).toStringAsFixed(
      2,
    );
    final minStr = listing.minPriceMinor != null
        ? (listing.minPriceMinor! / 100).toStringAsFixed(2)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (listing.title != null && listing.title!.isNotEmpty)
          Text(
            listing.title!,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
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

class _ResaleActions extends StatefulWidget {
  const _ResaleActions({
    required this.itemId,
    required this.listing,
    required this.state,
    required this.controller,
    required this.photos,
  });

  final String itemId;
  final WardrobeResaleListing listing;
  final WardrobeResaleState state;
  final WardrobeResaleController controller;
  final List<WardrobePhoto> photos;

  @override
  State<_ResaleActions> createState() => _ResaleActionsState();
}

class _ResaleActionsState extends State<_ResaleActions> {
  String _shape = kWardrobeResaleShapes.first;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final listing = widget.listing;
    final controller = widget.controller;
    final isSold = listing.status == WardrobeResaleStatus.sold;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<String>(
          segments: [
            for (final shape in kWardrobeResaleShapes)
              ButtonSegment(value: shape, label: Text(shape)),
          ],
          selected: {_shape},
          onSelectionChanged: (selection) =>
              setState(() => _shape = selection.first),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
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
            OutlinedButton.icon(
              icon: const Icon(Icons.ios_share, size: 16),
              label: Text(l10n.wardrobeResaleExportAction),
              onPressed: () => _showExportSheet(context),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _copyDescription(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final text = await widget.controller.fetchDescription(_shape);
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.wardrobeResaleCopiedSnackbar)),
      );
    }
  }

  void _showExportSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ExportSheet(
        controller: widget.controller,
        photos: widget.photos,
        initialShape: _shape,
      ),
    );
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
                widget.controller.reducePrice(minor, reasonCtrl.text.trim());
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

              final success = await widget.controller.markSold(req);
              if (!ctx.mounted) return;
              Navigator.of(ctx).pop();

              if (!success && widget.state.pendingWarning != null) {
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
              widget.controller.markSold(originalReq.copyWith(forceSell: true));
              Navigator.of(ctx).pop();
            },
            child: Text(l10n.wardrobeResaleForceSellAction),
          ),
        ],
      ),
    );
  }
}

/// Export-package sheet: pick a shape + which of the item's photos to
/// include, then share the resulting ZIP. The listing GET doesn't say
/// which photos are already linked, and `addPhoto` has no unique index (see
/// the Wave 5 plan doc), so this always reconciles from scratch — remove
/// every currently-eligible photo, then re-add only the selected ones. Only
/// non-private, exportable photos are offered (private/imported photos are
/// rejected server-side anyway).
class _ExportSheet extends StatefulWidget {
  const _ExportSheet({
    required this.controller,
    required this.photos,
    required this.initialShape,
  });

  final WardrobeResaleController controller;
  final List<WardrobePhoto> photos;
  final String initialShape;

  @override
  State<_ExportSheet> createState() => _ExportSheetState();
}

class _ExportSheetState extends State<_ExportSheet> {
  late String _shape = widget.initialShape;
  late final Set<String> _selected = {
    for (final photo in _eligiblePhotos) photo.id,
  };
  bool _busy = false;

  List<WardrobePhoto> get _eligiblePhotos =>
      widget.photos.where((p) => !p.private && p.exportable).toList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final eligible = _eligiblePhotos;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.wardrobeResaleExportAction,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.md),
            SegmentedButton<String>(
              segments: [
                for (final shape in kWardrobeResaleShapes)
                  ButtonSegment(value: shape, label: Text(shape)),
              ],
              selected: {_shape},
              onSelectionChanged: (selection) =>
                  setState(() => _shape = selection.first),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (eligible.isEmpty)
              Text(
                l10n.wardrobeResaleExportNoPhotos,
                style: Theme.of(context).textTheme.bodySmall,
              )
            else
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (final photo in eligible)
                    FilterChip(
                      label: Text(photo.photoType),
                      selected: _selected.contains(photo.id),
                      onSelected: _busy
                          ? null
                          : (value) => setState(() {
                              if (value) {
                                _selected.add(photo.id);
                              } else {
                                _selected.remove(photo.id);
                              }
                            }),
                    ),
                ],
              ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              onPressed: (_busy || _selected.isEmpty) ? null : _export,
              child: _busy
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(l10n.wardrobeResaleExportAction),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    File? exportFile;
    try {
      final eligibleIds = _eligiblePhotos.map((p) => p.id).toSet();
      for (final id in eligibleIds) {
        if (_selected.contains(id)) {
          await widget.controller.addPhoto(id);
        } else {
          await widget.controller.removePhoto(id);
        }
      }
      final bytes = await widget.controller.exportPackage(
        shape: _shape,
        photoIds: _selected.toList(),
      );
      if (!mounted) return;
      final dir = await getTemporaryDirectory();
      exportFile = File('${dir.path}/wardrobe-resale-$_shape.zip');
      await exportFile.writeAsBytes(bytes, flush: true);
      if (!mounted) return;
      await Share.shareXFiles([XFile(exportFile.path)]);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            userErrorMessage(error, l10n.wardrobeResaleExportError),
          ),
        ),
      );
      setState(() => _busy = false);
    }
  }
}
