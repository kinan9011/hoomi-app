// Wardrobe wishlist detail screen (Phase 5) — `/wardrobe/wishlist/:id`.
//
// Product details, purchase advice, price history (chart + log) and the
// "Mark as bought" flow, which links the wishlist entry to the wardrobe item
// that fulfilled it. Edit and delete live in the app bar.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_wishlist_detail_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import '../widgets/wardrobe_picker_sheet.dart';
import 'wardrobe_wishlist_form_screen.dart';
import 'wardrobe_wishlist_format.dart';
import 'wardrobe_wishlist_screen.dart' show confirmWishlistDelete;
import 'widgets/wardrobe_wishlist_price_chart.dart';

const double _kMaxContentWidth = 720;

enum _WishlistMenuAction { delete }

class WardrobeWishlistDetailScreen extends ConsumerWidget {
  const WardrobeWishlistDetailScreen({super.key, required this.wishlistItemId});

  final String wishlistItemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeWishlistDetailControllerProvider(wishlistItemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;
    final item = state.item;
    final isFulfilled = item?.fulfilledAt != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          item?.product ?? l10n.wardrobeWishlistTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (canManage && item != null) ...[
            // A fulfilled item cannot be edited (the backend answers 409).
            if (!isFulfilled)
              IconButton(
                tooltip: l10n.wardrobeWishlistEditTitle,
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) =>
                        WardrobeWishlistFormScreen(initialItem: item),
                  ),
                ),
              ),
            PopupMenuButton<_WishlistMenuAction>(
              tooltip: l10n.wardrobeWishlistMoreActions,
              onSelected: (_) => _delete(context, controller),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _WishlistMenuAction.delete,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.delete_outline,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(l10n.wardrobeWishlistDeleteAction),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
      body: SafeArea(
        child: switch (state.status) {
          WardrobeWishlistDetailStatus.initial ||
          WardrobeWishlistDetailStatus.loading => Center(
            child: LoadingView(semanticsLabel: l10n.wardrobeWishlistTitle),
          ),
          WardrobeWishlistDetailStatus.notFound => Center(
            child: EmptyStateView(
              icon: Icons.favorite_border_rounded,
              title: l10n.wardrobeWishlistNotFoundTitle,
              subtitle: l10n.wardrobeWishlistNotFoundBody,
              action: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: Text(l10n.wardrobeWishlistBackToList),
                onPressed: () => _leave(context),
              ),
            ),
          ),
          WardrobeWishlistDetailStatus.failure => Center(
            child: ErrorView(
              message: l10n.wardrobeWishlistItemLoadError,
              retryLabel: l10n.retry,
              onRetry: controller.retry,
            ),
          ),
          WardrobeWishlistDetailStatus.loaded =>
            item == null
                ? Center(
                    child: ErrorView(
                      message: l10n.wardrobeWishlistItemLoadError,
                      retryLabel: l10n.retry,
                      onRetry: controller.retry,
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      await controller.refresh();
                      if (ref.read(provider).error != null && context.mounted) {
                        _snack(context, l10n.wardrobeWishlistItemLoadError);
                      }
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      children: [
                        _constrained(
                          _WishlistHeaderCard(
                            item: item,
                            isOwner: canManage,
                            isFulfilling:
                                state.fulfillStatus ==
                                WardrobeMutationStatus.submitting,
                            onFulfill: () => _fulfill(context, ref, item),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        _constrained(_AdviceSection(advice: state.advice)),
                        const SizedBox(height: HoomiSpacing.md),
                        _constrained(
                          _PriceHistorySection(
                            item: item,
                            priceLog: state.priceEvents,
                            canLog: canManage && !isFulfilled,
                            onAddPriceEvent: controller.addPriceEvent,
                          ),
                        ),
                      ],
                    ),
                  ),
        },
      ),
    );
  }

  static Widget _constrained(Widget child) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
      child: child,
    ),
  );

  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.wardrobeWishlist_);
    }
  }

  Future<void> _delete(
    BuildContext context,
    WardrobeWishlistDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    if (!await confirmWishlistDelete(context) || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await controller.deleteItem();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.wardrobeWishlistDeleteSuccess
              : l10n.wardrobeWishlistDeleteError,
        ),
      ),
    );
    if (ok && context.mounted) _leave(context);
  }

  Future<void> _fulfill(
    BuildContext context,
    WidgetRef ref,
    WardrobeWishlistItem item,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeWishlistDetailControllerProvider(wishlistItemId);
    final controller = ref.read(provider.notifier);
    final picked = await showWardrobeItemPicker(
      context,
      title: l10n.wardrobeWishlistFulfillPickerTitle,
    );
    if (picked == null || picked.isEmpty || !context.mounted) return;
    final ok = await controller.fulfillItem(picked.first);
    if (!context.mounted) return;
    final error = ref.read(provider).fulfillError;
    _snack(
      context,
      ok
          ? l10n.wardrobeWishlistFulfillSuccess
          : wardrobeWishlistFulfillErrorText(l10n, error),
    );
    // Deleted (404) or already bought (409) elsewhere: show the real state.
    if (error is NotFoundException || error is ConflictException) {
      await controller.refresh();
    }
  }
}

/// User-facing text for a failed "Mark as bought" (WR35): the server
/// answers 404 for an entry that is gone, 409 for one already fulfilled and
/// 422 for an item outside this collection.
String wardrobeWishlistFulfillErrorText(AppLocalizations l10n, Object? error) {
  return switch (error) {
    NotFoundException() => l10n.wardrobeWishlistFulfillNotFound,
    ConflictException() => l10n.wardrobeWishlistFulfillAlreadyDone,
    ValidationException() => l10n.wardrobeWishlistFulfillInvalidItem,
    _ => l10n.wardrobeWishlistFulfillError,
  };
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

class _WishlistHeaderCard extends StatelessWidget {
  const _WishlistHeaderCard({
    required this.item,
    required this.isOwner,
    required this.isFulfilling,
    required this.onFulfill,
  });

  final WardrobeWishlistItem item;
  final bool isOwner;
  final bool isFulfilling;
  final VoidCallback onFulfill;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final isFulfilled = item.fulfilledAt != null;
    final url = item.url?.trim() ?? '';

    final details = <(String, String)>[
      if (item.desiredSize?.trim().isNotEmpty ?? false)
        (l10n.wardrobeWishlistSizeLabel, item.desiredSize!.trim()),
      if (item.desiredColour?.trim().isNotEmpty ?? false)
        (l10n.wardrobeWishlistColourLabel, item.desiredColour!.trim()),
      if (item.fabricNote?.trim().isNotEmpty ?? false)
        (l10n.wardrobeWishlistFabricLabel, item.fabricNote!.trim()),
      (
        l10n.wardrobeWishlistAvailabilityLabel,
        wardrobeWishlistAvailabilityLabel(l10n, item.availability),
      ),
      if (item.purchaseDeadline != null)
        (
          l10n.wardrobeWishlistDeadlineLabel,
          formatWardrobeWishlistDate(item.purchaseDeadline!, locale),
        ),
      if (item.expectedOutfitCount > 0)
        (
          l10n.wardrobeWishlistExpectedOutfitsLabel,
          '${item.expectedOutfitCount}',
        ),
      if (item.reason?.trim().isNotEmpty ?? false)
        (l10n.wardrobeWishlistReasonLabel, item.reason!.trim()),
    ];

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 4),
                child: Icon(
                  isFulfilled
                      ? Icons.check_circle_rounded
                      : Icons.favorite_border_rounded,
                  color: isFulfilled ? colors.success : colors.accent,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  item.product,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              if (item.targetPriceMinor > 0)
                Chip(
                  avatar: const Icon(Icons.sell_outlined, size: 16),
                  label: Text(
                    l10n.wardrobeWishlistTargetPriceChip(
                      formatWardrobeWishlistMoney(
                        item.targetPriceMinor,
                        item.currency,
                        locale,
                      ),
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              Chip(
                avatar: const Icon(Icons.flag_outlined, size: 16),
                label: Text(
                  l10n.wardrobeWishlistPriorityChip(
                    wardrobeWishlistPriorityLabel(l10n, item.priority),
                  ),
                ),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          for (final (label, value) in details) _DetailRow(label, value),
          if (url.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(l10n.wardrobeWishlistOpenLink),
                onPressed: () => _openUrl(context, url),
              ),
            ),
          ],
          if (isFulfilled) ...[
            const Divider(height: HoomiSpacing.lg),
            Row(
              children: [
                Icon(Icons.check, color: colors.success, size: 18),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.wardrobeWishlistFulfilledOn(
                      formatWardrobeWishlistDate(item.fulfilledAt!, locale),
                    ),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            if (item.sourceFulfillmentItemId != null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  icon: const Icon(Icons.checkroom_outlined, size: 18),
                  label: Text(l10n.wardrobeWishlistViewBoughtItem),
                  onPressed: () => context.push(
                    Routes.wardrobeItemDetail_(
                      id: item.sourceFulfillmentItemId!,
                    ),
                  ),
                ),
              ),
          ] else if (isOwner) ...[
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.icon(
              icon: isFulfilling
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.shopping_bag_outlined),
              label: Text(l10n.wardrobeWishlistFulfillAction),
              onPressed: isFulfilling ? null : onFulfill,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.wardrobeWishlistFulfillBody,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _openUrl(BuildContext context, String url) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.tryParse(url);
    var ok = false;
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      try {
        ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        ok = false;
      }
    }
    if (!ok && context.mounted) {
      _snack(context, l10n.wardrobeWishlistOpenLinkError);
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(value, style: theme.textTheme.bodyMedium),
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: colors.warning),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  l10n.wardrobeWishlistAdviceHeading,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (advice.isEmpty)
            Text(
              l10n.wardrobeWishlistNoAdvice,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else
            for (final finding in advice) _AdviceRow(finding: finding),
        ],
      ),
    );
  }
}

class _AdviceRow extends StatelessWidget {
  const _AdviceRow({required this.finding});

  final WardrobeRuleFinding finding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final text = wardrobeWishlistAdviceText(l10n, finding);
    final isBlock = finding.severity == 'block';
    final icon = isBlock
        ? Icons.error_outline
        : (text.positive ? Icons.thumb_up_alt_outlined : Icons.info_outline);
    final color = isBlock
        ? colors.danger
        : (text.positive ? colors.success : colors.warning);

    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (text.body != null)
                    Text(
                      text.body!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceHistorySection extends StatelessWidget {
  const _PriceHistorySection({
    required this.item,
    required this.priceLog,
    required this.canLog,
    required this.onAddPriceEvent,
  });

  final WardrobeWishlistItem item;

  /// Oldest first, as the backend sends it.
  final List<WardrobePriceEvent> priceLog;
  final bool canLog;
  final Future<bool> Function(WardrobeAddPriceEventRequest request)
  onAddPriceEvent;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final newestFirst = priceLog.reversed.toList(growable: false);
    final latest = newestFirst.isEmpty ? null : newestFirst.first;
    final atOrBelowTarget =
        latest != null &&
        item.targetPriceMinor > 0 &&
        latest.currency.toUpperCase() == item.currency.toUpperCase() &&
        latest.priceMinor <= item.targetPriceMinor;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.wardrobeWishlistPriceHistoryHeading,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (canLog) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.add, size: 18),
                label: Text(l10n.wardrobeWishlistAddPriceEventAction),
                onPressed: () => _logPrice(context),
              ),
            ),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          if (atOrBelowTarget)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              child: Row(
                children: [
                  Icon(Icons.trending_down, color: colors.success, size: 18),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.wardrobeWishlistAtTargetPrice,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.success,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (priceLog.length >= 2)
            WardrobeWishlistPriceChart(
              priceLog: priceLog,
              targetPriceMinor: item.targetPriceMinor,
            ),
          if (priceLog.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: Text(
                l10n.wardrobeWishlistPriceHistoryEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            for (final (index, event) in newestFirst.indexed) ...[
              if (index > 0) const Divider(height: 1),
              MergeSemantics(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    formatWardrobeWishlistMoney(
                      event.priceMinor,
                      event.currency,
                      locale,
                    ),
                  ),
                  subtitle: Text(
                    '${formatWardrobeWishlistDate(event.observedAt, locale)}'
                    ' · ${wardrobePriceSourceLabel(l10n, event.source)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
        ],
      ),
    );
  }

  Future<void> _logPrice(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeAddPriceEventRequest>(
      context: context,
      builder: (_) => _LogPriceDialog(currency: item.currency),
    );
    if (request == null || !context.mounted) return;
    final ok = await onAddPriceEvent(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok
          ? l10n.wardrobeWishlistPriceEventAdded
          : l10n.wardrobeWishlistPriceEventError,
    );
  }
}

class _LogPriceDialog extends StatefulWidget {
  const _LogPriceDialog({required this.currency});

  final String currency;

  @override
  State<_LogPriceDialog> createState() => _LogPriceDialogState();
}

class _LogPriceDialogState extends State<_LogPriceDialog> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _sourceController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final minor = parseWardrobeWishlistMoney(_priceController.text)!;
    final source = _sourceController.text.trim();
    Navigator.of(context).pop(
      WardrobeAddPriceEventRequest(
        priceMinor: minor,
        currency: widget.currency.trim().isEmpty
            ? kWardrobeFallbackCurrency
            : widget.currency.trim().toUpperCase(),
        source: source.isEmpty ? kWardrobeManualPriceSource : source,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return AlertDialog(
      title: Text(l10n.wardrobeWishlistAddPriceEventAction),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _priceController,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wardrobeWishlistPriceEventPriceLabel,
                  hintText: formatWardrobeMoneyInput(11999, locale),
                  suffixText: widget.currency.toUpperCase(),
                ),
                validator: (val) {
                  final minor = parseWardrobeWishlistMoney(val ?? '');
                  if (minor == null || minor <= 0) {
                    return l10n.wardrobeWishlistPriceInvalid;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _sourceController,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeWishlistPriceEventSourceLabel,
                  hintText: l10n.wardrobeWishlistPriceEventSourceHint,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.save)),
      ],
    );
  }
}
