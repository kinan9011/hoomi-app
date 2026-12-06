import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';

/// Matches the backend's `validatePassword` (minimum rune count).
const int authMinPasswordLength = 8;

final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

bool isPlausibleEmail(String value) => _emailPattern.hasMatch(value.trim());

/// The pre-redesign filled input style. Kept for API compatibility; auth
/// screens use [authFieldDecoration].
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

/// Pill decoration in the [HField] look (glass field fill, hair outline,
/// accent focus ring) for auth `TextFormField`s, which need validators,
/// autofill and obscuring that [HField] doesn't take. Multi-line fields
/// ([pill] false) get the theme radius instead of a capsule.
InputDecoration authFieldDecoration(
  BuildContext context, {
  Widget? suffixIcon,
  String? hintText,
  String? helperText,
  bool pill = true,
}) {
  final g = context.glass;
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(pill ? 999 : g.radius),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecoration(
    filled: true,
    fillColor: g.field,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    hintText: hintText,
    hintStyle: hText(context, 16, color: g.ink.withValues(alpha: 0.55)),
    helperText: helperText,
    helperStyle: hText(context, 13, color: g.inkSoft),
    helperMaxLines: 3,
    errorMaxLines: 3,
    errorStyle: hText(context, 13, weight: FontWeight.w700, color: g.danger.fg),
    constraints: const BoxConstraints(minHeight: 52),
    contentPadding: const EdgeInsetsDirectional.fromSTEB(18, 15, 18, 15),
    border: border(g.hair),
    enabledBorder: border(g.hair),
    disabledBorder: border(g.hair.withValues(alpha: 0.5)),
    focusedBorder: border(g.accent, 1.5),
    errorBorder: border(g.danger.fg),
    focusedErrorBorder: border(g.danger.fg, 1.5),
    suffixIcon: suffixIcon,
  );
}

/// Text style inside an auth field (design `Field`: 16).
TextStyle authFieldStyle(BuildContext context, {bool enabled = true}) {
  final g = context.glass;
  return hText(context, 16, color: enabled ? g.ink : g.inkMuted);
}

/// Sentence-case question label above an auth field (design form labels,
/// 14.5/800, `hoomi-screens1.jsx:132`).
///
/// The field itself carries no visible label, so screen readers get the
/// caption from here; it is read immediately before the field.
class AuthFieldLabel extends StatelessWidget {
  const AuthFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
      child: Text(text, style: hText(context, 14.5, weight: FontWeight.w800)),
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
    return IconButton(
      tooltip: obscured ? showTooltip : hideTooltip,
      onPressed: onPressed,
      icon: Icon(
        obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        color: context.glass.inkMuted,
      ),
    );
  }
}
