// Resale section on the item detail screen (resale.md, verified against
// resalesvc): create a listing, reduce the price, mark sold (with the
// below-floor confirmation), reverse a sale, delist, copy a marketplace
// description and export a listing package. All money is integer minor
// units on the wire and entered/displayed with the locale's number format
// and the listing's own currency.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../core/api/app_exception.dart';
import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/inline_error_banner.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_resale_controller.dart';
import '../../../models/wardrobe_core_models.dart';
import '../../../models/wardrobe_secondary_models.dart';
import '../../items/wardrobe_item_format.dart';
import '../../items/widgets/wardrobe_section_card.dart';

/// Resale export "shapes" / listing platforms the backend supports (the
/// listing `platform` enum and the export `shape` query share one set).
const List<String> kWardrobeResaleShapes = WardrobeResaleShape.values;

/// Marketplace names are brands — shown as-is in every language.
String wardrobeResalePlatformLabel(String value) => switch (value) {
  WardrobeResaleShape.kleinanzeigen => 'Kleinanzeigen',
  WardrobeResaleShape.vinted => 'Vinted',
  WardrobeResaleShape.ebay => 'eBay',
  _ => formatWardrobeEnumValue(value),
};

String wardrobeResaleStatusLabel(AppLocalizations l10n, String status) =>
    switch (status) {
      WardrobeResaleStatus.draft => l10n.wardrobeResaleStatusDraft,
      WardrobeResaleStatus.listed => l10n.wardrobeResaleStatusListed,
      WardrobeResaleStatus.sold => l10n.wardrobeResaleStatusSold,
      WardrobeResaleStatus.delisted => l10n.wardrobeResaleStatusDelisted,
      'offer_pending' => l10n.wardrobeResaleStatusOfferPending,
      'expired' => l10n.wardrobeResaleStatusExpired,
      _ => formatWardrobeEnumValue(status),
    };

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(message)));
}

String _localeOf(BuildContext context) =>
    Localizations.localeOf(context).toString();

String _money(BuildContext context, int minor, String currency) =>
    formatWardrobeMoney(minor, currency, _localeOf(context)) ??
    (minor / 100).toStringAsFixed(2);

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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(wardrobeResaleControllerProvider(itemId));
    final controller = ref.read(
      wardrobeResaleControllerProvider(itemId).notifier,
    );
    final listing = state.listing;

    final Widget body;
    if (listing == null &&
        (state.status == WardrobeResaleControllerStatus.loading ||
            state.status == WardrobeResaleControllerStatus.initial)) {
      body = const Padding(
        padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Center(
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    } else if (listing == null &&
        state.status == WardrobeResaleControllerStatus.failure) {
      body = HoomiInlineErrorBanner(
        message: l10n.wardrobeResaleLoadError,
        retryLabel: l10n.retry,
        onRetry: controller.retry,
      );
    } else if (listing == null) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.wardrobeResaleNotListed,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          if (isOwner) ...[
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.add, size: 18),
              label: Text(l10n.wardrobeResaleCreateAction),
              onPressed: () => _create(context, ref),
            ),
          ],
        ],
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ListingInfo(listing: listing),
          if (isOwner) ...[
            const SizedBox(height: HoomiSpacing.sm),
            _ResaleActions(itemId: itemId, listing: listing, photos: photos),
          ],
        ],
      );
    }

    return WardrobeSectionCard(
      title: l10n.wardrobeResaleHeading,
      icon: Icons.sell_outlined,
      trailing: listing == null
          ? null
          : Chip(
              label: Text(wardrobeResaleStatusLabel(l10n, listing.status)),
              visualDensity: VisualDensity.compact,
            ),
      child: body,
    );
  }

  Future<void> _create(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final created = await showDialog<bool>(
      context: context,
      builder: (_) => _CreateListingDialog(itemId: itemId),
    );
    if (created == true && context.mounted) {
      _snack(context, l10n.wardrobeResaleCreateSuccess);
    }
  }
}

class _ListingInfo extends StatelessWidget {
  const _ListingInfo({required this.listing});

  final WardrobeResaleListing listing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final currency = listing.currency;
    final locale = _localeOf(context);
    String money(int minor) => _money(context, minor, currency);

    final platform = listing.platform;
    final condition = listing.condition;
    final suggested = listing.suggestedPriceMinor;
    final isSold = listing.status == WardrobeResaleStatus.sold;
    final buyer = listing.buyer?.trim() ?? '';

    final rows = <(String, String)>[
      (
        l10n.wardrobeResaleAskingPriceLabel,
        money(listing.currentAskingPriceMinor),
      ),
      if (listing.minPriceMinor != null)
        (l10n.wardrobeResaleMinPriceLabel, money(listing.minPriceMinor!)),
      (
        l10n.wardrobeResalePlatformLabel,
        (platform == null || platform.isEmpty)
            ? l10n.wardrobeResaleNoPlatform
            : wardrobeResalePlatformLabel(platform),
      ),
      if (condition != null && condition.isNotEmpty)
        (
          l10n.wardrobeResaleConditionLabel,
          wardrobeConditionLabel(l10n, condition),
        ),
      if (isSold && listing.salePriceMinor != null)
        (l10n.wardrobeResaleSalePriceLabel, money(listing.salePriceMinor!)),
      if (isSold && listing.netProceedsMinor != null)
        (l10n.wardrobeResaleNetProceedsLabel, money(listing.netProceedsMinor!)),
      if (isSold && listing.profitLossMinor != null)
        (l10n.wardrobeResaleProfitLossLabel, money(listing.profitLossMinor!)),
      if (isSold && buyer.isNotEmpty) (l10n.wardrobeResaleBuyerLabel, buyer),
      if (isSold && listing.soldAt != null)
        (
          l10n.wardrobeResaleSoldOnLabel,
          DateFormat.yMMMd(locale).format(listing.soldAt!.toLocal()),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (listing.title != null && listing.title!.isNotEmpty) ...[
          Text(
            listing.title!,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
        ],
        WardrobeDetailRows(rows: rows),
        if (!isSold && suggested != null && suggested > 0) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.wardrobeResaleSuggestedPrice(
              _money(
                context,
                suggested,
                (listing.suggestedCurrency?.isNotEmpty ?? false)
                    ? listing.suggestedCurrency!
                    : currency,
              ),
            ),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _ResaleActions extends ConsumerStatefulWidget {
  const _ResaleActions({
    required this.itemId,
    required this.listing,
    required this.photos,
  });

  final String itemId;
  final WardrobeResaleListing listing;
  final List<WardrobePhoto> photos;

  @override
  ConsumerState<_ResaleActions> createState() => _ResaleActionsState();
}

class _ResaleActionsState extends ConsumerState<_ResaleActions> {
  late String _shape = kWardrobeResaleShapes.contains(widget.listing.platform)
      ? widget.listing.platform!
      : kWardrobeResaleShapes.first;
  bool _busy = false;

  WardrobeResaleController get _controller =>
      ref.read(wardrobeResaleControllerProvider(widget.itemId).notifier);

  WardrobeResaleState get _state =>
      ref.read(wardrobeResaleControllerProvider(widget.itemId));

  Future<void> _run(
    Future<bool> Function() action, {
    required String success,
    required Object? Function(WardrobeResaleState state) errorOf,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    final ok = await action();
    if (!mounted) return;
    setState(() => _busy = false);
    final error = errorOf(_state);
    _snack(
      context,
      ok
          ? success
          : (error == null
                ? l10n.wardrobeResaleActionError
                : userErrorMessage(error, l10n.wardrobeResaleActionError)),
    );
  }

  Future<bool> _confirm(String title, String body, String action) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  Future<void> _delist() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _confirm(
      l10n.wardrobeResaleDelistConfirmTitle,
      l10n.wardrobeResaleDelistConfirmBody,
      l10n.wardrobeResaleDelistAction,
    );
    if (!ok || !mounted) return;
    await _run(
      _controller.delist,
      success: l10n.wardrobeResaleDelistSuccess,
      errorOf: (s) => s.delistError,
    );
  }

  Future<void> _relist() => _run(
    _controller.relist,
    success: AppLocalizations.of(context)!.wardrobeResaleRelistSuccess,
    errorOf: (s) => s.updateError,
  );

  Future<void> _unmark() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _confirm(
      l10n.wardrobeResaleUnmarkConfirmTitle,
      l10n.wardrobeResaleUnmarkConfirmBody,
      l10n.wardrobeResaleUnmarkSoldAction,
    );
    if (!ok || !mounted) return;
    await _run(
      _controller.unmarkSold,
      success: l10n.wardrobeResaleUnmarkSuccess,
      errorOf: (s) => s.unmarkSoldError,
    );
  }

  Future<void> _reducePrice() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<(int, String)>(
      context: context,
      builder: (_) => _ReducePriceDialog(listing: widget.listing),
    );
    if (result == null || !mounted) return;
    await _run(
      () => _controller.reducePrice(result.$1, result.$2),
      success: l10n.wardrobeResaleReduceSuccess,
      errorOf: (s) => s.reducePriceError,
    );
  }

  Future<void> _markSold() async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeResaleMarkSoldRequest>(
      context: context,
      builder: (_) => _MarkSoldDialog(listing: widget.listing),
    );
    if (request == null || !mounted) return;
    setState(() => _busy = true);
    var ok = await _controller.markSold(request);
    if (!mounted) return;
    setState(() => _busy = false);
    // A below-floor sale comes back as a warning (HTTP 200), not an error:
    // read it from the controller's *current* state — the widget's own
    // snapshot is a frame behind.
    final warning = _state.pendingWarning;
    if (!ok && warning != null) {
      final currency = widget.listing.currency;
      final detail = (warning.netMinor != null && warning.minMinor != null)
          ? l10n.wardrobeResaleBelowFloorDetail(
              _money(context, warning.netMinor!, currency),
              _money(context, warning.minMinor!, currency),
            )
          : l10n.wardrobeResaleBelowFloorWarningBody;
      final force = await _confirm(
        l10n.wardrobeResaleBelowFloorWarningTitle,
        '$detail\n\n${l10n.wardrobeResaleBelowFloorWarningBody}',
        l10n.wardrobeResaleForceSellAction,
      );
      if (!mounted) return;
      if (!force) {
        _controller.clearMarkSoldFeedback();
        return;
      }
      await _run(
        () => _controller.markSold(request.copyWith(forceSell: true)),
        success: l10n.wardrobeResaleSoldSuccess,
        errorOf: (s) => s.markSoldError,
      );
      return;
    }
    final error = _state.markSoldError;
    _snack(
      context,
      ok
          ? l10n.wardrobeResaleSoldSuccess
          : (error == null
                ? l10n.wardrobeResaleActionError
                : userErrorMessage(error, l10n.wardrobeResaleActionError)),
    );
  }

  Future<void> _copyDescription() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final text = await _controller.fetchDescription(_shape);
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) _snack(context, l10n.wardrobeResaleCopiedSnackbar);
    } catch (error) {
      if (mounted) {
        _snack(
          context,
          userErrorMessage(error, l10n.wardrobeResaleActionError),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showExportSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _ExportSheet(
        controller: _controller,
        photos: widget.photos,
        initialShape: _shape,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final listing = widget.listing;
    final isSold = listing.status == WardrobeResaleStatus.sold;
    final isDelisted = listing.status == WardrobeResaleStatus.delisted;
    final isDraft = listing.status == WardrobeResaleStatus.draft;
    final enabled = !_busy;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            if (!isSold) ...[
              OutlinedButton.icon(
                icon: const Icon(Icons.trending_down, size: 18),
                label: Text(l10n.wardrobeResaleReducePriceAction),
                onPressed: enabled ? _reducePrice : null,
              ),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.check_circle_outline, size: 18),
                label: Text(l10n.wardrobeResaleMarkSoldAction),
                onPressed: enabled ? _markSold : null,
              ),
              if (isDelisted || isDraft)
                OutlinedButton.icon(
                  key: const ValueKey('wardrobeResaleRelist'),
                  icon: const Icon(Icons.storefront_outlined, size: 18),
                  label: Text(l10n.wardrobeResaleRelistAction),
                  onPressed: enabled ? _relist : null,
                ),
              if (!isDelisted)
                OutlinedButton.icon(
                  icon: const Icon(
                    Icons.remove_shopping_cart_outlined,
                    size: 18,
                  ),
                  label: Text(l10n.wardrobeResaleDelistAction),
                  onPressed: enabled ? _delist : null,
                ),
            ] else
              OutlinedButton.icon(
                icon: const Icon(Icons.undo, size: 18),
                label: Text(l10n.wardrobeResaleUnmarkSoldAction),
                onPressed: enabled ? _unmark : null,
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.wardrobeResaleMarketplaceLabel,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        _ShapeChips(
          value: _shape,
          onChanged: (shape) => setState(() => _shape = shape),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.copy, size: 18),
              label: Text(l10n.wardrobeResaleCopyDescriptionAction),
              onPressed: enabled ? _copyDescription : null,
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.ios_share, size: 18),
              label: Text(l10n.wardrobeResaleExportAction),
              onPressed: enabled ? _showExportSheet : null,
            ),
          ],
        ),
      ],
    );
  }
}

/// Marketplace picker as wrapping choice chips — a 3-way SegmentedButton
/// squeezes "Kleinanzeigen" into a sliver on phones.
class _ShapeChips extends StatelessWidget {
  const _ShapeChips({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final shape in kWardrobeResaleShapes)
          ChoiceChip(
            label: Text(wardrobeResalePlatformLabel(shape)),
            selected: value == shape,
            onSelected: (_) => onChanged(shape),
          ),
      ],
    );
  }
}

class _CreateListingDialog extends ConsumerStatefulWidget {
  const _CreateListingDialog({required this.itemId});

  final String itemId;

  @override
  ConsumerState<_CreateListingDialog> createState() =>
      _CreateListingDialogState();
}

class _CreateListingDialogState extends ConsumerState<_CreateListingDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _minPriceCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String? _platform;
  String? _condition;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _priceCtrl.dispose();
    _minPriceCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final locale = _localeOf(context);
    final asking = parseWardrobeMoneyMinor(_priceCtrl.text, locale)!;
    final min = parseWardrobeMoneyMinor(_minPriceCtrl.text, locale);
    setState(() {
      _submitting = true;
      _error = null;
    });
    final controller = ref.read(
      wardrobeResaleControllerProvider(widget.itemId).notifier,
    );
    final ok = await controller.createListing(
      WardrobeResaleCreateListingRequest(
        title: _titleCtrl.text.trim(),
        initialAskingPriceMinor: asking,
        minPriceMinor: min,
        platform: _platform ?? '',
        customDescription: _descCtrl.text.trim(),
        condition: _condition,
      ),
    );
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
      return;
    }
    final error = ref
        .read(wardrobeResaleControllerProvider(widget.itemId))
        .createError;
    setState(() {
      _submitting = false;
      _error = switch (error) {
        null => l10n.wardrobeResaleActionError,
        // 409: a listing already exists (WR18); the section reloads it.
        ConflictException() => l10n.wardrobeResaleAlreadyListed,
        _ => userErrorMessage(error, l10n.wardrobeResaleActionError),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = _localeOf(context);
    final moneyFormatters = [
      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
    ];

    return AlertDialog(
      title: Text(l10n.wardrobeResaleCreateAction),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              key: const ValueKey('wardrobeResaleTitle'),
              controller: _titleCtrl,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleTitleLabel,
                counterText: '',
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.wardrobeResaleTitleRequired
                  : null,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              key: const ValueKey('wardrobeResaleAskingPrice'),
              controller: _priceCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: moneyFormatters,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleAskingPriceLabel,
              ),
              validator: (v) {
                final minor = parseWardrobeMoneyMinor(v ?? '', locale);
                return (minor == null || minor <= 0)
                    ? l10n.wardrobeResalePricePositive
                    : null;
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              key: const ValueKey('wardrobeResaleMinPrice'),
              controller: _minPriceCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: moneyFormatters,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleMinPriceLabel,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                final minor = parseWardrobeMoneyMinor(v, locale);
                if (minor == null) return l10n.wardrobeFormPriceInvalid;
                final asking = parseWardrobeMoneyMinor(_priceCtrl.text, locale);
                if (asking != null && minor > asking) {
                  return l10n.wardrobeResaleFloorAboveAsking;
                }
                return null;
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _platform,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResalePlatformLabel,
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(
                    l10n.wardrobeResaleNoPlatform,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                for (final shape in kWardrobeResaleShapes)
                  DropdownMenuItem<String?>(
                    value: shape,
                    child: Text(wardrobeResalePlatformLabel(shape)),
                  ),
              ],
              onChanged: (v) => setState(() => _platform = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _condition,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleConditionLabel,
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(l10n.wardrobeResaleConditionNotStated),
                ),
                for (final condition in kWardrobeResaleConditions)
                  DropdownMenuItem<String?>(
                    value: condition,
                    child: Text(
                      wardrobeConditionLabel(l10n, condition),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (v) => setState(() => _condition = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _descCtrl,
              minLines: 2,
              maxLines: 4,
              maxLength: 4000,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleDescriptionLabel,
                counterText: '',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          // Disabled while submitting; a second create is a 409 (WR18).
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.save),
        ),
      ],
    );
  }
}

class _ReducePriceDialog extends StatefulWidget {
  const _ReducePriceDialog({required this.listing});

  final WardrobeResaleListing listing;

  @override
  State<_ReducePriceDialog> createState() => _ReducePriceDialogState();
}

class _ReducePriceDialogState extends State<_ReducePriceDialog> {
  final _formKey = GlobalKey<FormState>();
  final _priceCtrl = TextEditingController();
  TextEditingController? _reasonCtrl;

  @override
  void dispose() {
    _priceCtrl.dispose();
    _reasonCtrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = _localeOf(context);
    final reasonCtrl = _reasonCtrl ??= TextEditingController(
      text: l10n.wardrobeResaleReduceReasonDefault,
    );
    final current = widget.listing.currentAskingPriceMinor;

    return AlertDialog(
      title: Text(l10n.wardrobeResaleReducePriceAction),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              key: const ValueKey('wardrobeResaleNewPrice'),
              controller: _priceCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleNewPriceLabel,
                helperText: l10n.wardrobeResaleReduceTooHigh(
                  _money(context, current, widget.listing.currency),
                ),
              ),
              validator: (v) {
                final minor = parseWardrobeMoneyMinor(v ?? '', locale);
                if (minor == null || minor <= 0) {
                  return l10n.wardrobeResalePricePositive;
                }
                // The backend rejects a "reduction" above the current price.
                if (minor > current) {
                  return l10n.wardrobeResaleReduceTooHigh(
                    _money(context, current, widget.listing.currency),
                  );
                }
                return null;
              },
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            Navigator.of(context).pop((
              parseWardrobeMoneyMinor(_priceCtrl.text, locale)!,
              reasonCtrl.text.trim(),
            ));
          },
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _MarkSoldDialog extends StatefulWidget {
  const _MarkSoldDialog({required this.listing});

  final WardrobeResaleListing listing;

  @override
  State<_MarkSoldDialog> createState() => _MarkSoldDialogState();
}

class _MarkSoldDialogState extends State<_MarkSoldDialog> {
  final _formKey = GlobalKey<FormState>();
  final _salePriceCtrl = TextEditingController();
  final _feesCtrl = TextEditingController();
  final _shippingCtrl = TextEditingController();
  final _buyerCtrl = TextEditingController();
  final _trackingCtrl = TextEditingController();

  @override
  void dispose() {
    _salePriceCtrl.dispose();
    _feesCtrl.dispose();
    _shippingCtrl.dispose();
    _buyerCtrl.dispose();
    _trackingCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = _localeOf(context);
    final formatters = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    String? optionalMoney(String? v) {
      if (v == null || v.trim().isEmpty) return null;
      return parseWardrobeMoneyMinor(v, locale) == null
          ? l10n.wardrobeFormPriceInvalid
          : null;
    }

    return AlertDialog(
      title: Text(l10n.wardrobeResaleMarkSoldAction),
      scrollable: true,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              key: const ValueKey('wardrobeResaleSalePrice'),
              controller: _salePriceCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: formatters,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleSalePriceLabel,
              ),
              validator: (v) => parseWardrobeMoneyMinor(v ?? '', locale) == null
                  ? l10n.wardrobeFormPriceInvalid
                  : null,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _feesCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: formatters,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleFeesLabel,
              ),
              validator: optionalMoney,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _shippingCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: formatters,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleShippingLabel,
              ),
              validator: optionalMoney,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _buyerCtrl,
              maxLength: 200,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleBuyerLabel,
                counterText: '',
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _trackingCtrl,
              maxLength: 200,
              decoration: InputDecoration(
                labelText: l10n.wardrobeResaleTrackingLabel,
                counterText: '',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            Navigator.of(context).pop(
              WardrobeResaleMarkSoldRequest(
                salePriceMinor: parseWardrobeMoneyMinor(
                  _salePriceCtrl.text,
                  locale,
                )!,
                feesMinor: parseWardrobeMoneyMinor(_feesCtrl.text, locale) ?? 0,
                shippingMinor:
                    parseWardrobeMoneyMinor(_shippingCtrl.text, locale) ?? 0,
                buyer: _buyerCtrl.text.trim(),
                tracking: _trackingCtrl.text.trim(),
              ),
            );
          },
          child: Text(l10n.wardrobeResaleMarkSoldAction),
        ),
      ],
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
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.lg,
          end: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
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
              Text(
                l10n.wardrobeResaleMarketplaceLabel,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              _ShapeChips(
                value: _shape,
                onChanged: (shape) => setState(() => _shape = shape),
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
                        label: Text(
                          wardrobePhotoTypeLabel(l10n, photo.photoType),
                        ),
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
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.wardrobeResaleExportAction),
              ),
            ],
          ),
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
