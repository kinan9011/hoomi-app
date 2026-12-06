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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_wishlist_detail_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import '../widgets/wardrobe_picker_sheet.dart';
import 'wardrobe_wishlist_form_screen.dart';
import 'wardrobe_wishlist_format.dart';
import 'wardrobe_wishlist_screen.dart' show confirmWishlistDelete;
import 'widgets/wardrobe_wishlist_price_chart.dart';

enum _WishlistMenuAction { delete }

class WardrobeWishlistDetailScreen extends ConsumerWidget {
  const WardrobeWishlistDetailScreen({super.key, required this.wishlistItemId});

  final String wishlistItemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final provider = wardrobeWishlistDetailControllerProvider(wishlistItemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;
    final item = state.item;
    final isFulfilled = item?.fulfilledAt != null;

    final actions = <Widget>[
      if (canManage && item != null) ...[
        // A fulfilled item cannot be edited (the backend answers 409).
        if (!isFulfilled)
          HIconButton(
            icon: Icons.edit_outlined,
            label: l10n.wardrobeWishlistEditTitle,
            onPressed: () => Navigator.of(context).push<bool>(
              MaterialPageRoute(
                builder: (_) => WardrobeWishlistFormScreen(initialItem: item),
              ),
            ),
          ),
        PopupMenuButton<_WishlistMenuAction>(
          tooltip: l10n.wardrobeWishlistMoreActions,
          icon: Icon(Icons.more_horiz_rounded, color: g.ink),
          onSelected: (_) => _delete(context, controller),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: _WishlistMenuAction.delete,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.delete_outline, color: g.danger.fg),
                title: Text(l10n.wardrobeWishlistDeleteAction),
              ),
            ),
          ],
        ),
      ],
    ];

    final List<Widget> content = switch (state.status) {
      WardrobeWishlistDetailStatus.initial ||
      WardrobeWishlistDetailStatus.loading => [
        SizedBox(
          height: 320,
          child: LoadingView(semanticsLabel: l10n.wardrobeWishlistTitle),
        ),
      ],
      WardrobeWishlistDetailStatus.notFound => [
        EmptyStateView(
          icon: Icons.favorite_border_rounded,
          title: l10n.wardrobeWishlistNotFoundTitle,
          subtitle: l10n.wardrobeWishlistNotFoundBody,
          action: HButton.glass(
            icon: Icons.arrow_back_rounded,
            label: l10n.wardrobeWishlistBackToList,
            onPressed: () => _leave(context),
          ),
        ),
      ],
      WardrobeWishlistDetailStatus.failure => [_loadError(l10n, controller)],
      WardrobeWishlistDetailStatus.loaded =>
        item == null
            ? [_loadError(l10n, controller)]
            : [
                DetailLayout(
                  hero: _WishlistHero(
                    item: item,
                    isOwner: canManage,
                    isFulfilling:
                        state.fulfillStatus ==
                        WardrobeMutationStatus.submitting,
                    onFulfill: () => _fulfill(context, ref, item),
                  ),
                  body: [
                    SecTitle(title: l10n.wardrobeWishlistAdviceHeading),
                    _AdviceSection(advice: state.advice),
                    SecTitle(title: l10n.wardrobeWishlistPriceHistoryHeading),
                    _PriceHistorySection(
                      item: item,
                      priceLog: state.priceEvents,
                      canLog: canManage && !isFulfilled,
                      onAddPriceEvent: controller.addPriceEvent,
                    ),
                  ],
                ),
              ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: shellTopBar(
          context,
          title: item?.product ?? l10n.wardrobeWishlistTitle,
          actions: actions,
        ),
        onRefresh: state.status == WardrobeWishlistDetailStatus.loaded
            ? () async {
                await controller.refresh();
                if (ref.read(provider).error != null && context.mounted) {
                  _snack(context, l10n.wardrobeWishlistItemLoadError);
                }
              }
            : null,
        children: content,
      ),
    );
  }

  Widget _loadError(
    AppLocalizations l10n,
    WardrobeWishlistDetailController controller,
  ) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 320),
    child: ErrorView(
      message: l10n.wardrobeWishlistItemLoadError,
      retryLabel: l10n.retry,
      onRetry: controller.retry,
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

/// Hero column: tinted box, product, price / priority chips, detail rows and
/// the "Mark Fulfilled" action (or the bought-on line).
class _WishlistHero extends StatelessWidget {
  const _WishlistHero({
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final isFulfilled = item.fulfilledAt != null;
    final url = item.url?.trim() ?? '';

    final details = <(String, String, IconData)>[
      if (item.desiredSize?.trim().isNotEmpty ?? false)
        (
          l10n.wardrobeWishlistSizeLabel,
          item.desiredSize!.trim(),
          Icons.straighten_rounded,
        ),
      if (item.desiredColour?.trim().isNotEmpty ?? false)
        (
          l10n.wardrobeWishlistColourLabel,
          item.desiredColour!.trim(),
          Icons.palette_outlined,
        ),
      if (item.fabricNote?.trim().isNotEmpty ?? false)
        (
          l10n.wardrobeWishlistFabricLabel,
          item.fabricNote!.trim(),
          Icons.texture_rounded,
        ),
      (
        l10n.wardrobeWishlistAvailabilityLabel,
        wardrobeWishlistAvailabilityLabel(l10n, item.availability),
        Icons.inventory_2_outlined,
      ),
      if (item.purchaseDeadline != null)
        (
          l10n.wardrobeWishlistDeadlineLabel,
          formatWardrobeWishlistDate(item.purchaseDeadline!, locale),
          Icons.event_outlined,
        ),
      if (item.expectedOutfitCount > 0)
        (
          l10n.wardrobeWishlistExpectedOutfitsLabel,
          '${item.expectedOutfitCount}',
          Icons.checkroom_outlined,
        ),
      if (item.reason?.trim().isNotEmpty ?? false)
        (
          l10n.wardrobeWishlistReasonLabel,
          item.reason!.trim(),
          Icons.lightbulb_outline_rounded,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroBox(
          hue: isFulfilled ? 150 : HoomiModule.wardrobe.hue,
          icon: isFulfilled
              ? Icons.check_circle_rounded
              : Icons.favorite_rounded,
          height: 140,
        ),
        HeroTitle(
          title: item.product,
          chips: [
            if (item.targetPriceMinor > 0)
              HPill(
                icon: Icons.sell_outlined,
                label: l10n.wardrobeWishlistTargetPriceChip(
                  formatWardrobeWishlistMoney(
                    item.targetPriceMinor,
                    item.currency,
                    locale,
                  ),
                ),
              ),
            HPill(
              icon: Icons.flag_outlined,
              tone: item.priority == WardrobeWishlistPriority.high
                  ? HTone.danger
                  : HTone.info,
              label: l10n.wardrobeWishlistPriorityChip(
                wardrobeWishlistPriorityLabel(l10n, item.priority),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GlassList(
          children: [
            for (final (label, value, icon) in details)
              MergeSemantics(
                child: HRow(
                  leading: SizedBox(
                    width: 28,
                    child: Icon(icon, color: g.inkSoft),
                  ),
                  title: Text(value, maxLines: 8),
                  subtitle: Text(label),
                ),
              ),
          ],
        ),
        if (url.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.glass(
                icon: Icons.open_in_new_rounded,
                label: l10n.wardrobeWishlistOpenLink,
                onPressed: () => _openUrl(context, url),
              ),
            ),
          ),
        if (isFulfilled) ...[
          HBanner(
            tone: HTone.ok,
            icon: Icons.check_rounded,
            title: l10n.wardrobeWishlistFulfilledOn(
              formatWardrobeWishlistDate(item.fulfilledAt!, locale),
            ),
          ),
          if (item.sourceFulfillmentItemId != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: HButton.glass(
                  icon: Icons.checkroom_outlined,
                  label: l10n.wardrobeWishlistViewBoughtItem,
                  onPressed: () => context.push(
                    Routes.wardrobeItemDetail_(
                      id: item.sourceFulfillmentItemId!,
                    ),
                  ),
                ),
              ),
            ),
        ] else if (isOwner) ...[
          const SizedBox(height: 16),
          HButton(
            full: true,
            icon: Icons.shopping_bag_outlined,
            label: l10n.wardrobeWishlistFulfillAction,
            loading: isFulfilling,
            onPressed: onFulfill,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4, right: 4),
            child: Text(
              l10n.wardrobeWishlistFulfillBody,
              style: hText(context, 13, color: g.inkSoft),
            ),
          ),
        ],
      ],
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

class _AdviceSection extends StatelessWidget {
  const _AdviceSection({required this.advice});

  final List<WardrobeRuleFinding> advice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return GlassCard(
      child: advice.isEmpty
          ? Text(
              l10n.wardrobeWishlistNoAdvice,
              style: hText(context, 14.5, color: g.inkSoft),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
    final g = context.glass;
    final text = wardrobeWishlistAdviceText(l10n, finding);
    final isBlock = finding.severity == 'block';
    final icon = isBlock
        ? Icons.error_outline
        : (text.positive ? Icons.thumb_up_alt_outlined : Icons.info_outline);
    final color = isBlock ? g.danger.fg : (text.positive ? g.ok.fg : g.warn.fg);

    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text.title,
                    style: hText(context, 15, weight: FontWeight.w700),
                  ),
                  if (text.body != null)
                    Text(
                      text.body!,
                      style: hText(context, 13.5, color: g.inkSoft),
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final newestFirst = priceLog.reversed.toList(growable: false);
    final latest = newestFirst.isEmpty ? null : newestFirst.first;
    final atOrBelowTarget =
        latest != null &&
        item.targetPriceMinor > 0 &&
        latest.currency.toUpperCase() == item.currency.toUpperCase() &&
        latest.priceMinor <= item.targetPriceMinor;

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (canLog)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: HButton.tonal(
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeWishlistAddPriceEventAction,
                  onPressed: () => _logPrice(context),
                ),
              ),
            ),
          if (atOrBelowTarget)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(Icons.trending_down, color: g.ok.fg, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.wardrobeWishlistAtTargetPrice,
                      style: hText(context, 14.5, color: g.ok.fg),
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
            Text(
              l10n.wardrobeWishlistPriceHistoryEmpty,
              style: hText(context, 14.5, color: g.inkSoft),
            )
          else
            for (final (index, event) in newestFirst.indexed)
              MergeSemantics(
                child: HRow(
                  divider: index > 0,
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
      ),
    );
  }

  Future<void> _logPrice(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showGlassSheet<WardrobeAddPriceEventRequest>(
      context,
      title: l10n.wardrobeWishlistAddPriceEventAction,
      builder: (_) => _LogPriceForm(currency: item.currency),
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

class _LogPriceForm extends StatefulWidget {
  const _LogPriceForm({required this.currency});

  final String currency;

  @override
  State<_LogPriceForm> createState() => _LogPriceFormState();
}

class _LogPriceFormState extends State<_LogPriceForm> {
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
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _priceController,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
          const SizedBox(height: 12),
          TextFormField(
            controller: _sourceController,
            decoration: InputDecoration(
              labelText: l10n.wardrobeWishlistPriceEventSourceLabel,
              hintText: l10n.wardrobeWishlistPriceEventSourceHint,
            ),
          ),
          const SizedBox(height: 18),
          HButton(full: true, label: l10n.save, onPressed: _submit),
        ],
      ),
    );
  }
}
