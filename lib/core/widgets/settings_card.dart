import 'package:flutter/material.dart';

import 'glass/glass.dart';

/// A glass group of settings rows with hair dividers between them (design
/// `MoreScreen` rows, `hoomi-screens2.jsx:319`).
class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key, required this.children, this.margin});

  final List<Widget> children;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final card = GlassList(
      children: [
        // Rows that bring their own ink (SwitchListTile, ListTile) paint
        // it above the card fill.
        for (final child in children)
          Material(type: MaterialType.transparency, child: child),
      ],
    );
    if (margin == null) return card;
    return Padding(padding: margin!, child: card);
  }
}
