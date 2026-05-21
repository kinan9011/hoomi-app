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
  });

  final TextEditingController controller;
  final ValueChanged<String> onScanned;

  @override
  State<FoodBarcodeField> createState() => _FoodBarcodeFieldState();
}

class _FoodBarcodeFieldState extends State<FoodBarcodeField> {
  Future<void> _scanBarcode() async {
    // Route literal — AppRoutes.foodBarcodeScan constant is added in plan 52-06.
    // Plan 52-06 registers this route and replaces this literal with the constant.
    final result = await context.push<String>(AppRoutes.foodBarcodeScan);
    if (result != null && mounted) widget.onScanned(result);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return TextField(
      controller: widget.controller,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        hintText: l10n.foodBarcodeHint,
        hintStyle: TextStyle(color: colors.inkMuted),
        prefixIcon: const Icon(Icons.qr_code_outlined),
        filled: true,
        fillColor: colors.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.accent, width: 1.5),
        ),
        suffixIcon: IconButton(
          icon: const Icon(Icons.camera_alt_outlined),
          tooltip: l10n.scanBarcode,
          onPressed: _scanBarcode,
        ),
      ),
    );
  }
}
