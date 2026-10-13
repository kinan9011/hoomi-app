import 'package:flutter/material.dart';

/// "Add" FAB for the detail tabs. Collapses to an icon-only FAB (label kept
/// as tooltip/semantics) when the label would crowd a narrow or large-text
/// layout, instead of running off-screen.
class ItemTabFab extends StatelessWidget {
  const ItemTabFab({
    super.key,
    required this.heroTag,
    required this.label,
    required this.onPressed,
    this.icon = Icons.add,
  });

  final Object heroTag;
  final String label;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final extended = width * (1 / scale) >= 300 && scale <= 1.5;
    return FloatingActionButton.extended(
      heroTag: heroTag,
      tooltip: label,
      isExtended: extended,
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}
