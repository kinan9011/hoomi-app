import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../auth/models/auth_models.dart';

/// Renders user initials in an accent-filled circle (`MoreScreen` profile
/// card, `hoomi-screens2.jsx:322`).
/// No avatar URL exists in AuthUser (confirmed in RESEARCH.md) — always initials.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.user, this.size = 80.0});

  final AuthUser user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final g = context.glass;
    final initials = extractInitials(user);

    return Semantics(
      label: user.name.isNotEmpty ? user.name : user.email,
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: g.accent,
        child: Text(
          initials,
          // Scales with the avatar, not the user's text size, so two letters
          // always fit inside the circle.
          textScaler: TextScaler.noScaling,
          style: theme.textTheme.titleLarge?.copyWith(
            color: g.accentInk,
            fontWeight: FontWeight.w800,
            fontSize: size * 0.36,
          ),
        ),
      ),
    );
  }

  /// First letter of the first and last name, or of the email when the name
  /// is blank. Uses grapheme clusters so emoji/combined letters stay intact.
  @visibleForTesting
  static String extractInitials(AuthUser user) {
    final parts = user.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    String first(String value) => value.characters.first.toUpperCase();

    if (parts.isEmpty) {
      final email = user.email.trim();
      return email.isEmpty ? '?' : first(email);
    }
    if (parts.length == 1) return first(parts.single);
    return '${first(parts.first)}${first(parts.last)}';
  }
}
