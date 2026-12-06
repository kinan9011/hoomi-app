import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Settings row (`MoreScreen` rows, `hoomi-screens2.jsx:319`): a 40 px
/// accent-soft icon square, title + subtitle and a chevron when tappable.
/// [isDestructive] switches icon and title to the danger tone.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.title,
    required this.icon,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.isDestructive = false,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final iconColor = isDestructive ? g.danger.fg : g.accentText;
    final iconBgColor = isDestructive ? g.danger.bg : g.accentSoft;

    return Semantics(
      button: onTap != null,
      child: HRow(
        onTap: onTap,
        leading: ExcludeSemantics(
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
        ),
        title: Text(
          title,
          style: isDestructive ? TextStyle(color: g.danger.fg) : null,
        ),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing:
            trailing ??
            (onTap != null
                // chevron_right_rounded has matchTextDirection, so it
                // points left in RTL.
                ? Icon(Icons.chevron_right_rounded, color: g.inkMuted, size: 24)
                : null),
      ),
    );
  }
}
