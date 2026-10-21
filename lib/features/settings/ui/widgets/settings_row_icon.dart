import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';

/// Leading icon of a settings list row (Hub pattern): a 40 px accent-soft
/// square with 12 px corners, or a danger tone for an expired / failed row.
class SettingsRowIcon extends StatelessWidget {
  const SettingsRowIcon(this.icon, {super.key, this.danger = false});

  final IconData icon;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: danger ? g.danger.bg : g.accentSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 22, color: danger ? g.danger.fg : g.accentText),
    );
  }
}
