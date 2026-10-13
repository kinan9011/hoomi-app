import 'package:flutter/material.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final iconColor = isDestructive ? colors.danger : colors.accent;
    final iconBgColor = isDestructive
        // 0.5 made the danger icon sit on a half-danger fill (~1.5:1).
        ? colors.danger.withValues(alpha: 0.12)
        : colors.accentSoft;
    final textColor = isDestructive ? colors.danger : colors.ink;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      leading: ExcludeSemantics(
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
            )
          : null,
      trailing:
          trailing ??
          (onTap != null
              ? Icon(Icons.chevron_right, color: colors.inkSoft, size: 20)
              : null),
      onTap: onTap,
    );
  }
}
