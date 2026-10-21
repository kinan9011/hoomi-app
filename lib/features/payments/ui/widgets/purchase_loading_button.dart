import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';

/// Full-width glass pill for a purchase step. Primary by default; [outlined]
/// is the quieter glass pill for plans that aren't the recommended one.
class PurchaseLoadingButton extends StatelessWidget {
  const PurchaseLoadingButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
    this.outlined = false,
  });

  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;
  final bool outlined;

  @override
  Widget build(BuildContext context) => HButton(
    kind: outlined ? HButtonKind.glass : HButtonKind.primary,
    label: label,
    full: true,
    loading: isLoading,
    onPressed: onPressed,
  );
}
