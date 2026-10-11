// Wardrobe wishlist detail screen (Phase 5) — `/wardrobe/wishlist/:id`.
//
// Shows product details, purchase advice findings, price observation history,
// and fulfill action to link to a newly acquired wardrobe item.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_wishlist_detail_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'widgets/wardrobe_wishlist_price_chart.dart';

class WardrobeWishlistDetailScreen extends ConsumerWidget {
  const WardrobeWishlistDetailScreen({super.key, required this.wishlistItemId});

  final String wishlistItemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(
      wardrobeWishlistDetailControllerProvider(wishlistItemId),
    );
    final controller = ref.read(
      wardrobeWishlistDetailControllerProvider(wishlistItemId).notifier,
    );
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final canManage = capabilities.canManageItems;

    return Scaffold(
      appBar: AppBar(
        title: Text(state.item?.product ?? l10n.wardrobeWishlistTitle),
      ),
      body: SafeArea(
        child: switch (state.status) {
          WardrobeWishlistDetailStatus.initial ||
          WardrobeWishlistDetailStatus.loading => Center(
            child: LoadingView(message: l10n.wardrobeWishlistLoadError),
          ),
          WardrobeWishlistDetailStatus.notFound => Center(
            child: EmptyStateView(
              icon: Icons.favorite_border_rounded,
              title: l10n.wardrobeWishlistEmptyTitle,
              subtitle: l10n.wardrobeWishlistEmptyBody,
            ),
          ),
          WardrobeWishlistDetailStatus.failure => Center(
            child: ErrorView(
              message: l10n.wardrobeWishlistLoadError,
              retryLabel: l10n.retry,
              onRetry: controller.refresh,
            ),
          ),
          WardrobeWishlistDetailStatus.loaded =>
            state.item == null
                ? Center(
                    child: EmptyStateView(
                      icon: Icons.favorite_border_rounded,
                      title: l10n.wardrobeWishlistEmptyTitle,
                      subtitle: l10n.wardrobeWishlistEmptyBody,
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: controller.refresh,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _WishlistHeaderCard(
                            item: state.item!,
                            isOwner: canManage,
                            onFulfill: () => _showFulfillDialog(
                              context,
                              ref,
                              controller,
                              state.item!,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          if (state.advice.isNotEmpty) ...[
                            _AdviceSection(advice: state.advice),
                            const SizedBox(height: HoomiSpacing.md),
                          ],
                          _PriceHistorySection(
                            priceLog: state.priceEvents,
                            targetPriceMinor: state.item!.targetPriceMinor,
                            isOwner: canManage,
                            onAddPriceEvent: (priceMinor, currency, source) =>
                                controller.addPriceEvent(
                                  WardrobeAddPriceEventRequest(
                                    priceMinor: priceMinor,
                                    currency: currency,
                                    source: source,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
        },
      ),
    );
  }

  Future<void> _showFulfillDialog(
    BuildContext context,
    WidgetRef ref,
    WardrobeWishlistDetailController controller,
    WardrobeWishlistItem item,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final itemsState = ref.read(wardrobeItemsControllerProvider);

    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => ListView.builder(
        itemCount: itemsState.items.length,
        itemBuilder: (context, index) {
          final it = itemsState.items[index];
          return ListTile(
            title: Text(it.name),
            subtitle: Text(it.attributes.category ?? ''),
            onTap: () => Navigator.of(ctx).pop(it.id),
          );
        },
      ),
    );

    if (selected != null && selected.isNotEmpty) {
      final ok = await controller.fulfillItem(selected);
      if (context.mounted && ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.wardrobeWishlistFulfilledBadge)),
        );
      }
    }
  }
}

class _WishlistHeaderCard extends StatelessWidget {
  const _WishlistHeaderCard({
    required this.item,
    required this.isOwner,
    required this.onFulfill,
  });

  final WardrobeWishlistItem item;
  final bool isOwner;
  final VoidCallback onFulfill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isFulfilled = item.fulfilledAt != null;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isFulfilled
                      ? Icons.check_circle_rounded
                      : Icons.favorite_border_rounded,
                  color: isFulfilled ? colors.success : colors.accent,
                  size: 24,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    item.product,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration: isFulfilled
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
                if (isOwner && !isFulfilled)
                  FilledButton.tonalIcon(
                    icon: const Icon(Icons.check, size: 16),
                    label: Text(l10n.wardrobeWishlistFulfillAction),
                    onPressed: onFulfill,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                Chip(
                  label: Text('${item.priority} priority'),
                  visualDensity: VisualDensity.compact,
                ),
                if (item.targetPriceMinor > 0)
                  Chip(
                    label: Text(
                      '${(item.targetPriceMinor / 100).toStringAsFixed(2)} ${item.currency}',
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                Chip(
                  label: Text(item.availability),
                  visualDensity: VisualDensity.compact,
                ),
                if (item.desiredSize != null)
                  Chip(
                    label: Text('Size: ${item.desiredSize}'),
                    visualDensity: VisualDensity.compact,
                  ),
                if (item.desiredColour != null)
                  Chip(
                    label: Text('Color: ${item.desiredColour}'),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            if (item.fabricNote != null && item.fabricNote!.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                'Fabric: ${item.fabricNote}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (item.reason != null && item.reason!.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                'Reason: ${item.reason}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AdviceSection extends StatelessWidget {
  const _AdviceSection({required this.advice});

  final List<WardrobeRuleFinding> advice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_outline, color: colors.warning),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  l10n.wardrobeWishlistAdviceHeading,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            for (final finding in advice)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: Icon(
                  finding.severity == 'block'
                      ? Icons.error_outline
                      : Icons.info_outline,
                  color: finding.severity == 'block'
                      ? colors.danger
                      : colors.warning,
                ),
                title: Text(finding.subjectSummary ?? ''),
                subtitle: finding.explanation != null
                    ? Text(finding.explanation!)
                    : null,
              ),
          ],
        ),
      ),
    );
  }
}

class _PriceHistorySection extends StatefulWidget {
  const _PriceHistorySection({
    required this.priceLog,
    required this.targetPriceMinor,
    required this.isOwner,
    required this.onAddPriceEvent,
  });

  final List<WardrobePriceEvent> priceLog;
  final int targetPriceMinor;
  final bool isOwner;
  final Future<bool> Function(int priceMinor, String currency, String source)
  onAddPriceEvent;

  @override
  State<_PriceHistorySection> createState() => _PriceHistorySectionState();
}

class _PriceHistorySectionState extends State<_PriceHistorySection> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.wardrobeWishlistPriceHistoryHeading,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (widget.isOwner)
                  TextButton.icon(
                    icon: const Icon(Icons.add, size: 16),
                    label: Text(l10n.wardrobeWishlistAddPriceEventAction),
                    onPressed: _logPriceDialog,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (widget.priceLog.length >= 2)
              WardrobeWishlistPriceChart(
                priceLog: widget.priceLog,
                targetPriceMinor: widget.targetPriceMinor,
              ),
            if (widget.priceLog.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Text(
                  'No price observations recorded yet.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.priceLog.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final event = widget.priceLog[index];
                  final formattedPrice = (event.priceMinor / 100)
                      .toStringAsFixed(2);
                  final dateStr = event.observedAt
                      .toIso8601String()
                      .split('T')
                      .first;

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text('$formattedPrice ${event.currency}'),
                    subtitle: Text('Source: ${event.source}'),
                    trailing: Text(
                      dateStr,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _logPriceDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final priceController = TextEditingController();
    final sourceController = TextEditingController(text: 'manual_log');

    final logged = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.wardrobeWishlistAddPriceEventAction),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.wardrobeWishlistPriceEventPriceLabel,
                hintText: '119.99',
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: sourceController,
              decoration: InputDecoration(
                labelText: l10n.wardrobeWishlistPriceEventSourceLabel,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (logged == true) {
      final raw = double.tryParse(priceController.text.trim()) ?? 0.0;
      final minor = (raw * 100).round();
      if (minor > 0) {
        await widget.onAddPriceEvent(
          minor,
          'EUR',
          sourceController.text.trim(),
        );
      }
    }
  }
}
