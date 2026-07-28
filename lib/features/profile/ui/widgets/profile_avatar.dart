import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../auth/models/auth_models.dart';

/// Renders user initials in a colored circle.
/// No avatar URL exists in AuthUser (confirmed in RESEARCH.md) — always initials.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.user, this.size = 80.0});

  final AuthUser user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final initials = _extractInitials(user);

    return Semantics(
      label: user.name.isNotEmpty ? user.name : user.email,
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: colors.accentSoft,
        child: Text(
          initials,
          style: theme.textTheme.titleLarge?.copyWith(
            color: colors.accent,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  static String _extractInitials(AuthUser user) {
    final name = user.name.trim();
    if (name.isEmpty) {
      final emailInitial = user.email.isNotEmpty
          ? user.email[0].toUpperCase()
          : '?';
      return emailInitial;
    }

    final parts = name.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }

    final first = parts.first[0].toUpperCase();
    final last = parts.last[0].toUpperCase();
    return '$first$last';
  }
}
