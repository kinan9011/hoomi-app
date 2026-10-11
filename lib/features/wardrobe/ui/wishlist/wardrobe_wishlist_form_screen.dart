// Wardrobe wishlist form screen (Phase 5) — `/wardrobe/wishlist/new`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_wishlist_controller.dart';
import '../../models/wardrobe_secondary_models.dart';

class WardrobeWishlistFormScreen extends ConsumerStatefulWidget {
  const WardrobeWishlistFormScreen({super.key, this.wishlistItemId});

  final String? wishlistItemId;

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
  late final TextEditingController _reasonController;

  String _priority = WardrobeWishlistPriority.medium;
  String _availability = WardrobeWishlistAvailability.inStock;
  String _currency = 'EUR';
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _productController = TextEditingController();
    _urlController = TextEditingController();
    _sizeController = TextEditingController();
    _colourController = TextEditingController();
    _fabricController = TextEditingController();
    _priceController = TextEditingController();
    _reasonController = TextEditingController();
  }

  @override
  void dispose() {
    _productController.dispose();
    _urlController.dispose();
    _sizeController.dispose();
    _colourController.dispose();
    _fabricController.dispose();
    _priceController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEdit = widget.wishlistItemId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? l10n.wardrobeWishlistEditTitle
              : l10n.wardrobeWishlistNewTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _productController,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistProductLabel,
                    hintText: 'e.g. Classic Trench Coat',
                    prefixIcon: const Icon(Icons.shopping_bag_outlined),
                  ),
                  validator: (val) => val == null || val.trim().isEmpty
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _urlController,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistUrlLabel,
                    hintText: 'https://...',
                    prefixIcon: const Icon(Icons.link_outlined),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _sizeController,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistSizeLabel,
                          hintText: 'M / 40',
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: TextFormField(
                        controller: _colourController,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistColourLabel,
                          hintText: 'Navy, Beige',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _priceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistTargetPriceLabel,
                          hintText: '120.00',
                          prefixIcon: const Icon(Icons.euro_symbol),
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _currency,
                        decoration: InputDecoration(
                          labelText: l10n.wardrobeWishlistCurrencyLabel,
                        ),
                        items: const [
                          DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                          DropdownMenuItem(value: 'USD', child: Text('USD')),
                          DropdownMenuItem(value: 'GBP', child: Text('GBP')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => _currency = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _priority,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistPriorityLabel,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: WardrobeWishlistPriority.low,
                      child: Text(l10n.wardrobeWishlistPriorityLow),
                    ),
                    DropdownMenuItem(
                      value: WardrobeWishlistPriority.medium,
                      child: Text(l10n.wardrobeWishlistPriorityMedium),
                    ),
                    DropdownMenuItem(
                      value: WardrobeWishlistPriority.high,
                      child: Text(l10n.wardrobeWishlistPriorityHigh),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _priority = val);
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _availability,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistAvailabilityLabel,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: WardrobeWishlistAvailability.inStock,
                      child: Text(l10n.wardrobeWishlistInStock),
                    ),
                    DropdownMenuItem(
                      value: WardrobeWishlistAvailability.backorder,
                      child: Text(l10n.wardrobeWishlistBackorder),
                    ),
                    DropdownMenuItem(
                      value: WardrobeWishlistAvailability.discontinued,
                      child: Text(l10n.wardrobeWishlistDiscontinued),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _availability = val);
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _fabricController,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistFabricLabel,
                    hintText: '100% Wool, Cotton blend',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _reasonController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeWishlistReasonLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                FilledButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.save),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeWishlistControllerProvider.notifier);

    final rawPrice = double.tryParse(_priceController.text.trim()) ?? 0.0;
    final targetPriceMinor = (rawPrice * 100).round();

    final req = WardrobeWishlistWriteRequest(
      product: _productController.text.trim(),
      url: _urlController.text.trim().isEmpty
          ? null
          : _urlController.text.trim(),
      desiredSize: _sizeController.text.trim().isEmpty
          ? null
          : _sizeController.text.trim(),
      desiredColour: _colourController.text.trim().isEmpty
          ? null
          : _colourController.text.trim(),
      fabricNote: _fabricController.text.trim().isEmpty
          ? null
          : _fabricController.text.trim(),
      targetPriceMinor: targetPriceMinor,
      currency: _currency,
      priority: _priority,
      availability: _availability,
      reason: _reasonController.text.trim().isEmpty
          ? null
          : _reasonController.text.trim(),
    );

    final createdId = await controller.createWishlistItem(req);
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (createdId != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.wardrobeWishlistSaveSuccess)));
      context.pop();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.wardrobeWishlistSaveError)));
    }
  }
}
