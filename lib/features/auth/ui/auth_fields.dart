import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';

/// Matches the backend's `validatePassword` (minimum rune count).
const int authMinPasswordLength = 8;

final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

bool isPlausibleEmail(String value) => _emailPattern.hasMatch(value.trim());

/// The filled, rounded input style shared by every auth form.
InputDecoration authInputDecoration(
  HoomiColors colors, {
  Widget? suffixIcon,
  String? hintText,
}) {
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecoration(
    filled: true,
    fillColor: colors.surfaceAlt,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    hintText: hintText,
    hintStyle: TextStyle(color: colors.inkMuted),
    helperMaxLines: 3,
    errorMaxLines: 3,
    contentPadding: const EdgeInsetsDirectional.symmetric(
      horizontal: HoomiSpacing.md,
      vertical: 12,
    ),
    border: border(colors.hairlineSoft),
    enabledBorder: border(colors.hairlineSoft),
    disabledBorder: border(colors.hairlineSoft.withValues(alpha: 0.5)),
    focusedBorder: border(colors.accent, 1.5),
    errorBorder: border(colors.danger),
    focusedErrorBorder: border(colors.danger, 1.5),
    suffixIcon: suffixIcon,
  );
}

/// A small uppercase caption above an auth field.
///
/// The field itself carries no visible label, so screen readers get the
/// caption from here; it is read immediately before the field.
class AuthFieldLabel extends StatelessWidget {
  const AuthFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.xs + 2),
      child: Text(
        // Uppercase only scripts that have case; Arabic is unaffected.
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: colors.inkMuted,
        ),
      ),
    );
  }
}

/// Eye toggle for password fields, with a tooltip and a 48dp target.
class PasswordVisibilityButton extends StatelessWidget {
  const PasswordVisibilityButton({
    super.key,
    required this.obscured,
    required this.onPressed,
    required this.showTooltip,
    required this.hideTooltip,
  });

  final bool obscured;
  final VoidCallback? onPressed;
  final String showTooltip;
  final String hideTooltip;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return IconButton(
      tooltip: obscured ? showTooltip : hideTooltip,
      onPressed: onPressed,
      icon: Icon(
        obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        color: colors.inkMuted,
      ),
    );
  }
}
