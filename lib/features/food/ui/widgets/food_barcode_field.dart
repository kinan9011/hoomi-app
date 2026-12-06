import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class FoodBarcodeField extends StatefulWidget {
  const FoodBarcodeField({
    super.key,
    required this.controller,
    required this.onScanned,
    this.onChanged,
    this.enabled = true,
  });

  final TextEditingController controller;
  final ValueChanged<String> onScanned;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  State<FoodBarcodeField> createState() => _FoodBarcodeFieldState();
}

class _FoodBarcodeFieldState extends State<FoodBarcodeField> {
  Future<void> _scanBarcode() async {
    final result = await context.push<String>(Routes.foodBarcodeScan_);
    if (result != null && mounted) widget.onScanned(result);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      enableSuggestions: false,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: l10n.itemFormBarcodeLabel,
        hintText: l10n.foodBarcodeHint,
        hintStyle: TextStyle(color: colors.inkMuted),
        prefixIcon: const Icon(Icons.qr_code_outlined),
        filled: true,
        fillColor: colors.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.accent, width: 1.5),
        ),
        suffixIcon: IconButton(
          icon: const Icon(Icons.camera_alt_outlined),
          tooltip: l10n.scanBarcode,
          onPressed: widget.enabled ? _scanBarcode : null,
        ),
      ),
    );
  }
}
