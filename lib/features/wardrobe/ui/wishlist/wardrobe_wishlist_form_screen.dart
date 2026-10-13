// Wardrobe wishlist form screen (Phase 5) — `/wardrobe/wishlist/new`, and
// the edit form opened from the wishlist detail screen.
//
// Prices are typed in major units and sent as integer minor units (cents).
// The currency defaults to the item's own, else the collection's currency.
// `PUT /wishlist/{id}` replaces every field, so an edit sends the whole item.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/currencies/currency_picker_field.dart';
import '../../../settings/controllers/active_group_notifier.dart';
import '../../controllers/wardrobe_wishlist_controller.dart';
import '../../controllers/wardrobe_wishlist_detail_controller.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_wishlist_format.dart';

/// Matches the backend's URL guard (`^https?://[^\s]+$`).
final RegExp _urlPattern = RegExp(r'^https?://\S+$', caseSensitive: false);

class WardrobeWishlistFormScreen extends ConsumerStatefulWidget {
  const WardrobeWishlistFormScreen({super.key, this.initialItem});

  /// The item to edit; null creates a new wishlist item.
  final WardrobeWishlistItem? initialItem;

  @override
  ConsumerState<WardrobeWishlistFormScreen> createState() =>
      _WardrobeWishlistFormScreenState();
}

class _WardrobeWishlistFormScreenState
    extends ConsumerState<WardrobeWishlistFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _productController;
  late final TextEditingController _urlController;
  late final TextEditingController _sizeController;
  late final TextEditingController _colourController;
  late final TextEditingController _fabricController;
  late final TextEditingController _priceController;
  late final TextEditingController _outfitsController;
  late final TextEditingController _reasonController;

  late String _priority;
  late String _availability;
  late String _currency;
  DateTime? _deadline;
  bool _isSubmitting = false;
  String? _errorText;
  bool _didInitLocaleFields = false;

  bool get _isEdit => widget.initialItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _productController = TextEditingController(text: item?.product);
    _urlController = TextEditingController(text: item?.url);
    _sizeController = TextEditingController(text: item?.desiredSize);
    _colourController = TextEditingController(text: item?.desiredColour);
    _fabricController = TextEditingController(text: item?.fabricNote);
    _priceController = TextEditingController();
    _outfitsController = TextEditingController(
      text: (item?.expectedOutfitCount ?? 0) > 0
          ? '${item!.expectedOutfitCount}'
          : '',
    );
    _reasonController = TextEditingController(text: item?.reason);
    _priority = WardrobeWishlistPriority.values.contains(item?.priority)
        ? item!.priority
        : WardrobeWishlistPriority.medium;
    _availability =
        WardrobeWishlistAvailability.values.contains(item?.availability)
        ? item!.availability
        : WardrobeWishlistAvailability.inStock;
    _deadline = item?.purchaseDeadline == null
        ? null
        : calendarDate(item!.purchaseDeadline!);
    final groupCurrency = ref.read(activeGroupNotifierProvider)?.currency;
    _currency = (item?.currency.trim().isNotEmpty ?? false)
        ? item!.currency.trim().toUpperCase()
        : ((groupCurrency?.trim().isNotEmpty ?? false)
              ? groupCurrency!.trim().toUpperCase()
              : kWardrobeFallbackCurrency);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didInitLocaleFields) return;
    _didInitLocaleFields = true;
    final target = widget.initialItem?.targetPriceMinor ?? 0;
    if (target > 0) {
      _priceController.text = formatWardrobeMoneyInput(
        target,
        Localizations.localeOf(context).toString(),
      );
    }
  }

  @override
  void dispose() {
    _productController.dispose();
    _urlController.dispose();
    _sizeController.dispose();
    _colourController.dispose();
    _fabricController.dispose();
    _priceController.dispose();
    _outfitsController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  /// Two fields side by side on wide screens, stacked on phones (side by
  /// side they squeezed labels to a few characters at large text sizes).
  Widget _pair(Widget first, Widget second, {int firstFlex = 1}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        if (constraints.maxWidth < 420 * scale.clamp(1.0, 2.0)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              first,
              const SizedBox(height: HoomiSpacing.md),
              second,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: firstFlex, child: first),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: second),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit
              ? l10n.wardrobeWishlistEditTitle
              : l10n.wardrobeWishlistNewTitle,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _productController,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      maxLength: 200,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeWishlistProductLabel,
                        hintText: l10n.wardrobeWishlistProductHint,
                        prefixIcon: const Icon(Icons.shopping_bag_outlined),
                        counterText: '',
                      ),
                      validator: (val) => val == null || val.trim().isEmpty
                          ? l10n.requiredFieldError
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _urlController,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeWishlistUrlLabel,
                        hintText: 'https://',
                        prefixIcon: const Icon(Icons.link_outlined),
                      ),
                      validator: (val) {
                        final value = val?.trim() ?? '';
                        if (value.isEmpty || _urlPattern.hasMatch(value)) {
                          return null;
                        }
                        return l10n.wardrobeWishlistUrlInvalid;
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _pair(
                      TextFormField(
                        controller: _sizeController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistSizeLabel,
                          hintText: l10n.wardrobeWishlistSizeHint,
                        ),
                      ),
                      TextFormField(
                        controller: _colourController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistColourLabel,
                          hintText: l10n.wardrobeWishlistColourHint,
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _pair(
                      TextFormField(
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistTargetPriceLabel,
                          hintText: formatWardrobeMoneyInput(12000, locale),
                          prefixIcon: const Icon(Icons.sell_outlined),
                        ),
                        validator: (val) {
                          final value = val?.trim() ?? '';
                          if (value.isEmpty) return null;
                          final minor = parseWardrobeWishlistMoney(value);
                          return minor == null
                              ? l10n.wardrobeWishlistPriceInvalid
                              : null;
                        },
                      ),
                      CurrencyPickerField(
                        value: _currency,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistCurrencyLabel,
                        ),
                        onChanged: (code) {
                          if (code != null && code.isNotEmpty) {
                            setState(() => _currency = code.toUpperCase());
                          }
                        },
                      ),
                      firstFlex: 2,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    Text(
                      l10n.wardrobeWishlistPriorityLabel,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        for (final priority in WardrobeWishlistPriority.values)
                          ChoiceChip(
                            label: Text(
                              wardrobeWishlistPriorityLabel(l10n, priority),
                            ),
                            selected: _priority == priority,
                            onSelected: (_) =>
                                setState(() => _priority = priority),
                          ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    DropdownButtonFormField<String>(
                      initialValue: _availability,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeWishlistAvailabilityLabel,
                      ),
                      items: [
                        for (final value in WardrobeWishlistAvailability.values)
                          DropdownMenuItem(
                            value: value,
                            child: Text(
                              wardrobeWishlistAvailabilityLabel(l10n, value),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _availability = val);
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _pair(
                      _DeadlineField(
                        label: l10n.wardrobeWishlistDeadlineLabel,
                        value: _deadline == null
                            ? null
                            : formatWardrobeWishlistDate(_deadline!, locale),
                        emptyText: l10n.wardrobeWishlistDeadlineNone,
                        clearTooltip: l10n.wardrobeWishlistDeadlineClear,
                        // PUT sends `purchase_deadline: null`, which clears
                        // a saved deadline (WR40).
                        onClear: _deadline != null
                            ? () => setState(() => _deadline = null)
                            : null,
                        onTap: _pickDeadline,
                      ),
                      TextFormField(
                        controller: _outfitsController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistExpectedOutfitsLabel,
                          helperText: l10n.wardrobeWishlistExpectedOutfitsHelp,
                          helperMaxLines: 3,
                        ),
                        validator: (val) {
                          final value = val?.trim() ?? '';
                          if (value.isEmpty) return null;
                          final parsed = int.tryParse(value);
                          return parsed == null || parsed < 0
                              ? l10n.wardrobeWishlistCountInvalid
                              : null;
                        },
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _fabricController,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeWishlistFabricLabel,
                        hintText: l10n.wardrobeWishlistFabricHint,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _reasonController,
                      minLines: 2,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeWishlistReasonLabel,
                        alignLabelWithHint: true,
                      ),
                    ),
                    if (_errorText != null) ...[
                      const SizedBox(height: HoomiSpacing.md),
                      Text(
                        _errorText!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: HoomiSpacing.lg),
                    FilledButton.icon(
                      onPressed: _isSubmitting ? null : _submit,
                      icon: _isSubmitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check),
                      label: Text(l10n.save),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDeadline() async {
    final today = localToday(DateTime.now());
    final initial = _deadline ?? today.add(const Duration(days: 30));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(
      () => _deadline = DateTime.utc(picked.year, picked.month, picked.day),
    );
  }

  String? _text(TextEditingController controller) {
    final value = controller.text.trim();
    return value.isEmpty ? null : value;
  }

  WardrobeWishlistWriteRequest _buildRequest() {
    final price = _priceController.text.trim();
    return WardrobeWishlistWriteRequest(
      product: _productController.text.trim(),
      url: _text(_urlController),
      desiredSize: _text(_sizeController),
      desiredColour: _text(_colourController),
      fabricNote: _text(_fabricController),
      targetPriceMinor: price.isEmpty
          ? 0
          : (parseWardrobeWishlistMoney(price) ?? 0),
      currency: _currency,
      priority: _priority,
      reason: _text(_reasonController),
      expectedOutfitCount: int.tryParse(_outfitsController.text.trim()) ?? 0,
      availability: _availability,
      purchaseDeadline: _deadline,
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    final request = _buildRequest();
    final messenger = ScaffoldMessenger.of(context);

    final item = widget.initialItem;
    final bool ok;
    if (item != null) {
      ok = await ref
          .read(wardrobeWishlistDetailControllerProvider(item.id).notifier)
          .updateItem(request);
    } else {
      ok =
          await ref
              .read(wardrobeWishlistControllerProvider.notifier)
              .createWishlistItem(request) !=
          null;
    }
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (!ok) {
      setState(() => _errorText = l10n.wardrobeWishlistSaveError);
      return;
    }
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.wardrobeWishlistSaveSuccess)),
    );
    Navigator.of(context).pop(true);
  }
}

class _DeadlineField extends StatelessWidget {
  const _DeadlineField({
    required this.label,
    required this.value,
    required this.emptyText,
    required this.clearTooltip,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final String? value;
  final String emptyText;
  final String clearTooltip;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.event_outlined),
          suffixIcon: onClear == null
              ? null
              : IconButton(
                  tooltip: clearTooltip,
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                ),
        ),
        child: Text(
          value ?? emptyText,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: value == null
              ? TextStyle(color: theme.colorScheme.onSurfaceVariant)
              : null,
        ),
      ),
    );
  }
}
