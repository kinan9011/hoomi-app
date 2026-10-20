import 'package:flutter/material.dart';

import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_text.dart';

/// Short confirmation pill (`Toast`, `hoomi-core.jsx:455`): centred, 2.2 s,
/// above the phone bottom bar (110) or 32 from the bottom on desktop.
/// Replaces any toast already showing.
void showHToast(
  BuildContext context,
  String message, {
  IconData icon = Icons.check_circle_rounded,
}) {
  final g = context.glass;
  final desk = MediaQuery.sizeOf(context).width >= 900;
  final bg = g.dark
      ? HoomiColors.oklch(0.95, 0.01, 0)
      : HoomiColors.oklch(0.22, 0.02, 0);
  final fg = g.dark ? const Color(0xFF111111) : Colors.white;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 2200),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: EdgeInsets.fromLTRB(16, 0, 16, desk ? 32 : 110),
        content: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999),
              boxShadow: const [
                BoxShadow(
                  offset: Offset(0, 10),
                  blurRadius: 30,
                  color: Color(0x40000000),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 20, color: fg),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    message,
                    style: hText(
                      context,
                      14.5,
                      weight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
}
