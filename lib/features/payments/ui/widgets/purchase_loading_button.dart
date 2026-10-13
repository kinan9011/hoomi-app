import 'package:flutter/material.dart';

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
  Widget build(BuildContext context) {
    // Min (not fixed) height: long German labels and large text wrap instead
    // of clipping.
    const minimumSize = Size(double.infinity, 48);
    final child = isLoading
        ? SizedBox(
            width: 16,
            height: 16,
            // Default (primary) colour: onPrimary vanished on the grey
            // disabled background. Label keeps the busy button named.
            child: CircularProgressIndicator(
              strokeWidth: 2,
              semanticsLabel: label,
            ),
          )
        : Text(label, textAlign: TextAlign.center);
    final pressed = isLoading ? null : onPressed;
    return outlined
        ? OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: minimumSize),
            onPressed: pressed,
            child: child,
          )
        : FilledButton(
            style: FilledButton.styleFrom(minimumSize: minimumSize),
            onPressed: pressed,
            child: child,
          );
  }
}
